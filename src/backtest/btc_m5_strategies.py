"""Pure Rule-Based BTC M5 (H1-H4 Multi-Timeframe) Strategies & Real-Tick Resampler.

Zero-Lookahead, 100% MT5-parity indicator engine (`mt5_ema`, `mt5_atr`, `mt5_adx`, `mt5_rsi`)
using exact BID OHLC bars + real per-bar Exness Bid/Ask spread (`spread_open`, `spread_median`).

Execution model (identical to MetaTrader 5):
- Signal evaluated strictly on closed M5 bar `t`, using only closed H1 and H4 bars whose
  close time <= M5 bar `t` close time (`t_htf + htf_sec <= t_m5 + 300`).
- Entry executes at next M5 bar open `t + 1`:
    * BUY enters at `open_bid[t+1] + spread_open[t+1] + 0.5 * extra_slip_px`
      and exits at `bid_price - 0.5 * extra_slip_px`.
    * SELL enters at `open_bid[t+1] - 0.5 * extra_slip_px`
      and exits at `bid_price + spread_exit + 0.5 * extra_slip_px`.
- Conservative intrabar ordering: SL is always checked BEFORE TP on every bar.
- Strict non-overlapping (max 1 active position at a time), Hard SL, no Martingale.
"""

from __future__ import annotations

import csv
import io
import zipfile
from dataclasses import dataclass
from datetime import datetime, timezone
from pathlib import Path
from typing import Iterable

import numpy as np
import pandas as pd

from src.backtest.core_strategies import CoreStrategyStats, CoreTrade, summarize_core_trades
from src.ml.indicators import mt5_adx, mt5_atr, mt5_ema, mt5_rsi


@dataclass(frozen=True)
class BtcSpreadSummary:
    bars: int
    median_spread: float
    p75_spread: float
    p90_spread: float
    p95_spread: float
    max_spread: float


def _fast_parse_epoch_sec(ts_str: str) -> int:
    s = ts_str.strip()
    if s.endswith("Z"):
        s = s[:-1]
    if "T" in s:
        s = s.replace("T", " ")
    dot_pos = s.find(".")
    base = s[:dot_pos] if dot_pos != -1 else s
    dt = datetime(
        int(base[0:4]),
        int(base[5:7]),
        int(base[8:10]),
        int(base[11:13]),
        int(base[14:16]),
        int(base[17:19]),
        tzinfo=timezone.utc,
    )
    return int(dt.timestamp())


def resample_exness_ticks_to_m5(
    zip_paths: Iterable[Path],
    cache_csv: Path | None = None,
) -> pd.DataFrame:
    """Stream Exness monthly tick zips directly into M5 BID OHLC + real spread columns.

    Columns: `time` (UTC epoch sec, bar open), `open`, `high`, `low`, `close`,
    `tick_volume`, `spread_open`, `spread_close`, `spread_mean`, `spread_max`.
    """
    if cache_csv is not None and cache_csv.exists() and cache_csv.stat().st_size > 1024:
        df = pd.read_csv(cache_csv)
        if {"time", "open", "high", "low", "close", "spread_open", "spread_mean"}.issubset(df.columns):
            return df.sort_values("time").drop_duplicates("time").reset_index(drop=True)

    rows: list[tuple[int, float, float, float, float, int, float, float, float, float]] = []

    for zp in sorted(zip_paths):
        if not zp.exists():
            continue
        with zipfile.ZipFile(zp, "r") as zf:
            csv_names = [n for n in zf.namelist() if n.lower().endswith(".csv")]
            if not csv_names:
                continue
            with zf.open(csv_names[0], "r") as raw_f:
                text_f = io.TextIOWrapper(raw_f, encoding="utf-8", errors="ignore", newline="")
                reader = csv.reader(text_f)
                header = next(reader, None)
                ts_idx, bid_idx, ask_idx = 2, 3, 4
                first_data = None
                if header:
                    low = [c.strip().lower() for c in header]
                    for i, col in enumerate(low):
                        if "time" in col or "date" in col:
                            ts_idx = i
                        elif col == "bid":
                            bid_idx = i
                        elif col == "ask":
                            ask_idx = i
                    if low and len(low) > ask_idx and low[ts_idx][:4].isdigit():
                        first_data = header

                cur_bucket = -1
                o = h = l = c = 0.0
                vol = 0
                sp_open = sp_close = sp_sum = sp_max = 0.0

                def _ingest(row: list[str]) -> None:
                    nonlocal cur_bucket, o, h, l, c, vol, sp_open, sp_close, sp_sum, sp_max
                    if len(row) <= ask_idx:
                        return
                    try:
                        sec = _fast_parse_epoch_sec(row[ts_idx])
                        bid = float(row[bid_idx])
                        ask = float(row[ask_idx])
                    except Exception:
                        return
                    if bid <= 0.0 or ask <= 0.0:
                        return
                    sp = max(0.0, ask - bid)
                    bucket = (sec // 300) * 300
                    if bucket != cur_bucket:
                        if cur_bucket != -1 and vol > 0:
                            rows.append(
                                (cur_bucket, o, h, l, c, vol, sp_open, sp_close, sp_sum / vol, sp_max)
                            )
                        cur_bucket = bucket
                        o = h = l = c = bid
                        vol = 1
                        sp_open = sp_close = sp_sum = sp_max = sp
                    else:
                        if bid > h:
                            h = bid
                        if bid < l:
                            l = bid
                        c = bid
                        vol += 1
                        sp_close = sp
                        sp_sum += sp
                        if sp > sp_max:
                            sp_max = sp

                if first_data is not None:
                    _ingest(first_data)
                for row in reader:
                    _ingest(row)
                if cur_bucket != -1 and vol > 0:
                    rows.append((cur_bucket, o, h, l, c, vol, sp_open, sp_close, sp_sum / vol, sp_max))

    df = pd.DataFrame(
        rows,
        columns=[
            "time",
            "open",
            "high",
            "low",
            "close",
            "tick_volume",
            "spread_open",
            "spread_close",
            "spread_mean",
            "spread_max",
        ],
    )
    if df.empty:
        return df

    # Merge any bucket split across month boundaries safely
    df = (
        df.sort_values("time")
        .groupby("time", as_index=False)
        .agg(
            open=("open", "first"),
            high=("high", "max"),
            low=("low", "min"),
            close=("close", "last"),
            tick_volume=("tick_volume", "sum"),
            spread_open=("spread_open", "first"),
            spread_close=("spread_close", "last"),
            spread_mean=("spread_mean", "mean"),
            spread_max=("spread_max", "max"),
        )
        .sort_values("time")
        .reset_index(drop=True)
    )

    if cache_csv is not None:
        cache_csv.parent.mkdir(parents=True, exist_ok=True)
        df.to_csv(cache_csv, index=False)
    return df


def resample_m5_to_htf(m5_df: pd.DataFrame, bar_seconds: int) -> pd.DataFrame:
    """Strictly causal aggregation of M5 BID bars into H1 (3600) or H4 (14400) bars."""
    if m5_df.empty:
        return pd.DataFrame(columns=["time", "open", "high", "low", "close", "tick_volume"])
    tmp = m5_df[["time", "open", "high", "low", "close", "tick_volume"]].copy()
    tmp["bucket"] = (tmp["time"] // int(bar_seconds)) * int(bar_seconds)
    out = (
        tmp.groupby("bucket", as_index=False)
        .agg(
            open=("open", "first"),
            high=("high", "max"),
            low=("low", "min"),
            close=("close", "last"),
            tick_volume=("tick_volume", "sum"),
        )
        .rename(columns={"bucket": "time"})
        .sort_values("time")
        .reset_index(drop=True)
    )
    return out


def summarize_spreads(m5_df: pd.DataFrame) -> BtcSpreadSummary:
    sp = m5_df["spread_open"].to_numpy(dtype=np.float64)
    sp = sp[np.isfinite(sp) & (sp >= 0.0)]
    if len(sp) == 0:
        return BtcSpreadSummary(0, 0.0, 0.0, 0.0, 0.0, 0.0)
    return BtcSpreadSummary(
        bars=int(len(sp)),
        median_spread=round(float(np.median(sp)), 2),
        p75_spread=round(float(np.percentile(sp, 75)), 2),
        p90_spread=round(float(np.percentile(sp, 90)), 2),
        p95_spread=round(float(np.percentile(sp, 95)), 2),
        max_spread=round(float(np.max(sp)), 2),
    )


def compute_causal_htf_for_m5(
    m5_times: np.ndarray,
    htf_df: pd.DataFrame,
    htf_bar_seconds: int,
) -> dict[str, np.ndarray]:
    """Map each closed M5 bar to the latest STRICTLY CLOSED HTF bar (`t_htf + htf_sec <= t_m5 + 300`)."""
    n = len(m5_times)
    out = {
        "ema20": np.full(n, np.nan, dtype=np.float64),
        "ema50": np.full(n, np.nan, dtype=np.float64),
        "atr14": np.full(n, np.nan, dtype=np.float64),
        "adx14": np.full(n, np.nan, dtype=np.float64),
        "close": np.full(n, np.nan, dtype=np.float64),
        "high": np.full(n, np.nan, dtype=np.float64),
        "low": np.full(n, np.nan, dtype=np.float64),
    }
    if htf_df is None or len(htf_df) < 60:
        return out

    h_times = htf_df["time"].to_numpy(dtype=np.int64)
    h_close_times = h_times + int(htf_bar_seconds)
    h_highs = htf_df["high"].to_numpy(dtype=np.float64)
    h_lows = htf_df["low"].to_numpy(dtype=np.float64)
    h_closes = htf_df["close"].to_numpy(dtype=np.float64)

    e20 = mt5_ema(h_closes, 20)
    e50 = mt5_ema(h_closes, 50)
    e100 = mt5_ema(h_closes, 100)
    e200 = mt5_ema(h_closes, 200)
    atr = mt5_atr(h_highs, h_lows, h_closes, 14)
    adx, _, _ = mt5_adx(h_highs, h_lows, h_closes, 14)
    hh20 = pd.Series(h_highs).rolling(20).max().shift(1).to_numpy(dtype=np.float64)
    ll20 = pd.Series(h_lows).rolling(20).min().shift(1).to_numpy(dtype=np.float64)

    out["ema100"] = np.full(n, np.nan, dtype=np.float64)
    out["ema200"] = np.full(n, np.nan, dtype=np.float64)
    out["hh20_prev"] = np.full(n, np.nan, dtype=np.float64)
    out["ll20_prev"] = np.full(n, np.nan, dtype=np.float64)

    m5_close_times = m5_times + 300
    idxs = np.searchsorted(h_close_times, m5_close_times, side="right") - 1
    valid = idxs >= 0
    v_idx = idxs[valid]
    out["ema20"][valid] = e20[v_idx]
    out["ema50"][valid] = e50[v_idx]
    out["ema100"][valid] = e100[v_idx]
    out["ema200"][valid] = e200[v_idx]
    out["atr14"][valid] = atr[v_idx]
    out["adx14"][valid] = adx[v_idx]
    out["close"][valid] = h_closes[v_idx]
    out["high"][valid] = h_highs[v_idx]
    out["low"][valid] = h_lows[v_idx]
    out["hh20_prev"][valid] = hh20[v_idx]
    out["ll20_prev"][valid] = ll20[v_idx]
    return out


def prepare_btc_m5_arrays(
    m5_df: pd.DataFrame,
    h1_df: pd.DataFrame | None = None,
    h4_df: pd.DataFrame | None = None,
) -> dict[str, np.ndarray]:
    """Precompute exact MT5-parity M5 + strictly causal H1 & H4 arrays."""
    if h1_df is None:
        h1_df = resample_m5_to_htf(m5_df, 3600)
    if h4_df is None:
        h4_df = resample_m5_to_htf(m5_df, 14400)

    times = m5_df["time"].to_numpy(dtype=np.int64)
    opens = m5_df["open"].to_numpy(dtype=np.float64)
    highs = m5_df["high"].to_numpy(dtype=np.float64)
    lows = m5_df["low"].to_numpy(dtype=np.float64)
    closes = m5_df["close"].to_numpy(dtype=np.float64)
    sp_open = (
        m5_df["spread_open"].to_numpy(dtype=np.float64)
        if "spread_open" in m5_df.columns
        else np.full(len(times), 25.0, dtype=np.float64)
    )
    sp_close = (
        m5_df["spread_close"].to_numpy(dtype=np.float64)
        if "spread_close" in m5_df.columns
        else sp_open.copy()
    )
    sp_mean = (
        m5_df["spread_mean"].to_numpy(dtype=np.float64)
        if "spread_mean" in m5_df.columns
        else sp_open.copy()
    )

    ema20 = mt5_ema(closes, 20)
    ema50 = mt5_ema(closes, 50)
    atr14 = mt5_atr(highs, lows, closes, 14)
    atr50 = mt5_atr(highs, lows, closes, 50)
    rsi14 = mt5_rsi(closes, 14)
    adx14, _, _ = mt5_adx(highs, lows, closes, 14)

    h_s = pd.Series(highs)
    l_s = pd.Series(lows)
    c_s = pd.Series(closes)
    hh12_prev = h_s.rolling(12).max().shift(1).to_numpy(dtype=np.float64)
    ll12_prev = l_s.rolling(12).min().shift(1).to_numpy(dtype=np.float64)
    hh20_prev = h_s.rolling(20).max().shift(1).to_numpy(dtype=np.float64)
    ll20_prev = l_s.rolling(20).min().shift(1).to_numpy(dtype=np.float64)
    sma20 = c_s.rolling(20).mean().to_numpy(dtype=np.float64)
    std20 = c_s.rolling(20).std(ddof=0).to_numpy(dtype=np.float64)
    std20_ma50 = pd.Series(std20).rolling(50).mean().to_numpy(dtype=np.float64)

    h1 = compute_causal_htf_for_m5(times, h1_df, 3600)
    h4 = compute_causal_htf_for_m5(times, h4_df, 14400)

    dt_series = pd.to_datetime(times, unit="s", utc=True)
    hours = dt_series.hour.to_numpy(dtype=np.int32)
    minutes = dt_series.minute.to_numpy(dtype=np.int32)
    dow = dt_series.day_of_week.to_numpy(dtype=np.int32)  # 0=Mon..6=Sun
    days = (times // 86400).astype(np.int64)

    return {
        "time": times,
        "open": opens,
        "high": highs,
        "low": lows,
        "close": closes,
        "spread_open": sp_open,
        "spread_close": sp_close,
        "spread_mean": sp_mean,
        "ema20": ema20,
        "ema50": ema50,
        "atr14": atr14,
        "atr50": atr50,
        "rsi14": rsi14,
        "adx14": adx14,
        "hh12_prev": hh12_prev,
        "ll12_prev": ll12_prev,
        "hh20_prev": hh20_prev,
        "ll20_prev": ll20_prev,
        "sma20": sma20,
        "std20": std20,
        "std20_ma50": std20_ma50,
        "h1_ema20": h1["ema20"],
        "h1_ema50": h1["ema50"],
        "h1_atr14": h1["atr14"],
        "h1_adx14": h1["adx14"],
        "h1_close": h1["close"],
        "h1_hh20_prev": h1["hh20_prev"],
        "h1_ll20_prev": h1["ll20_prev"],
        "h4_ema20": h4["ema20"],
        "h4_ema50": h4["ema50"],
        "h4_ema100": h4["ema100"],
        "h4_ema200": h4["ema200"],
        "h4_atr14": h4["atr14"],
        "h4_adx14": h4["adx14"],
        "h4_close": h4["close"],
        "hour": hours,
        "minute": minutes,
        "dow": dow,
        "day": days,
    }


def _simulate_btc_position(
    *,
    arr: dict[str, np.ndarray],
    strategy: str,
    direction: int,
    entry_idx: int,
    sl_dist: float,
    tp_r: float | None,
    trail_atr_mult: float | None,
    trail_start_r: float,
    trail_use_h1_atr: bool = False,
    early_kill_bars: int | None,
    early_kill_min_r: float,
    max_hold_bars: int,
    extra_slip_px: float,
) -> CoreTrade:
    """Exact MT5 Bid/Ask M5 simulator using real bar spreads + extra slippage.

    - BUY enters at Ask (`bid_open + spread_open + half_slip`), stops/TPs checked on Bid (`low`/`high`),
      with conservative slippage deducted on exit.
    - SELL enters at Bid (`bid_open - half_slip`), stops/TPs checked on Ask (`high + sp_mean` / `low + sp_mean`),
      so SELL pays real Ask spread at exit just like MT5.
    """
    opens = arr["open"]
    highs = arr["high"]
    lows = arr["low"]
    closes = arr["close"]
    sp_open = arr["spread_open"]
    sp_close = arr["spread_close"]
    sp_mean = arr["spread_mean"]
    atr14 = arr["atr14"]
    h1_atr14 = arr["h1_atr14"]
    times = arr["time"]
    n = len(opens)

    raw_bid_open = float(opens[entry_idx])
    entry_sp = max(0.0, float(sp_open[entry_idx]))
    half_slip = 0.5 * extra_slip_px

    if direction > 0:
        fill_entry = raw_bid_open + entry_sp + half_slip
        cur_sl = fill_entry - sl_dist
        tp_px = (fill_entry + tp_r * sl_dist) if tp_r is not None else None
    else:
        fill_entry = raw_bid_open - half_slip
        cur_sl = fill_entry + sl_dist
        tp_px = (fill_entry - tp_r * sl_dist) if tp_r is not None else None

    peak_fav = 0.0
    end_idx = min(n - 1, entry_idx + max_hold_bars - 1)
    exit_idx = end_idx
    if direction > 0:
        exit_px = float(closes[end_idx]) - half_slip
    else:
        exit_px = float(closes[end_idx]) + max(0.0, float(sp_close[end_idx])) + half_slip
    exit_reason = "TIME"

    for j in range(entry_idx, end_idx + 1):
        h = float(highs[j])
        l = float(lows[j])
        c = float(closes[j])
        sp_j = max(0.0, float(sp_mean[j]))
        sp_c = max(0.0, float(sp_close[j]))
        a = max(float(atr14[j]), 1e-6)

        # 1. Conservative intrabar check: SL BEFORE TP
        if direction > 0:
            hit_sl = (l - half_slip) <= cur_sl
            hit_tp = (tp_px is not None) and ((h - half_slip) >= tp_px)
        else:
            hit_sl = (h + sp_j + half_slip) >= cur_sl
            hit_tp = (tp_px is not None) and ((l + sp_j + half_slip) <= tp_px)

        if hit_sl:
            exit_idx = j
            exit_px = cur_sl
            exit_reason = "SL"
            break
        if hit_tp and tp_px is not None:
            exit_idx = j
            exit_px = tp_px
            exit_reason = "TP"
            break

        # 2. Causal bar-close favorable excursion update
        fav = (h - fill_entry) if direction > 0 else (fill_entry - (l + sp_j))
        if fav > peak_fav:
            peak_fav = fav
        r_peak = peak_fav / sl_dist
        held = (j - entry_idx) + 1

        # 3. Optional Early Momentum Kill (if stalled after N bars without reaching min R)
        if early_kill_bars is not None and held >= early_kill_bars and r_peak < early_kill_min_r:
            exit_idx = j
            exit_px = (c - half_slip) if direction > 0 else (c + sp_c + half_slip)
            exit_reason = "STALL"
            break

        # 4. Causal bar-close Chandelier Trail (applied from bar j+1 onward)
        if trail_atr_mult is not None and r_peak >= trail_start_r - 1e-9:
            trail_a = max(float(h1_atr14[j]), 50.0) if (trail_use_h1_atr and np.isfinite(h1_atr14[j])) else a
            cand = (c - trail_atr_mult * trail_a) if direction > 0 else ((c + sp_c) + trail_atr_mult * trail_a)
            if direction > 0 and cand > cur_sl and cand < c:
                cur_sl = cand
            elif direction < 0 and cand < cur_sl and cand > (c + sp_c):
                cur_sl = cand

    r_mult = ((exit_px - fill_entry) if direction > 0 else (fill_entry - exit_px)) / sl_dist
    return CoreTrade(
        strategy=strategy,
        direction=direction,
        entry_idx=entry_idx,
        exit_idx=exit_idx,
        entry_time=int(times[entry_idx]),
        exit_time=int(times[exit_idx]),
        entry_price=round(fill_entry, 2),
        exit_price=round(exit_px, 2),
        sl_dist=round(sl_dist, 2),
        r_multiple=round(float(r_mult), 4),
        exit_reason=exit_reason,
    )


def _passes_cost_and_daily_guard(
    *,
    entry_idx: int,
    sl_dist: float,
    sp_open: np.ndarray,
    max_spread_sl_ratio: float,
    min_sl_usd: float,
) -> bool:
    if sl_dist < min_sl_usd:
        return False
    sp = max(0.0, float(sp_open[entry_idx]))
    if max_spread_sl_ratio > 0.0 and sp > max_spread_sl_ratio * sl_dist:
        return False
    return True


def run_b1_dual_htf_pullback(
    arr: dict[str, np.ndarray],
    *,
    extra_slip_px: float = 10.0,
    tp_r: float | None = None,
    trail_atr_mult: float | None = 2.5,
    require_h4: bool = True,
    adx_min: float = 18.0,
    min_sl_usd: float = 120.0,
    max_spread_sl_ratio: float = 0.20,
    daily_loss_cap_r: float = 2.0,
    early_kill_bars: int | None = None,
    name: str = "B1_DualHTF_Pullback",
) -> list[CoreTrade]:
    """H4+H1 (or H1-only) Trend Pullback into M5 EMA20-50 Value Zone + Resumption Close."""
    opens = arr["open"]
    highs = arr["high"]
    lows = arr["low"]
    closes = arr["close"]
    sp_open = arr["spread_open"]
    ema20 = arr["ema20"]
    ema50 = arr["ema50"]
    atr14 = arr["atr14"]
    atr50 = arr["atr50"]
    rsi14 = arr["rsi14"]
    h1_e20 = arr["h1_ema20"]
    h1_e50 = arr["h1_ema50"]
    h1_adx = arr["h1_adx14"]
    h4_e20 = arr["h4_ema20"]
    h4_e50 = arr["h4_ema50"]
    days = arr["day"]
    n = len(closes)

    trades: list[CoreTrade] = []
    day_r: dict[int, float] = {}
    next_free_idx = 300

    for t in range(300, n - 2):
        if t < next_free_idx:
            continue
        d = int(days[t])
        if daily_loss_cap_r > 0.0 and day_r.get(d, 0.0) <= -daily_loss_cap_r:
            continue

        a14 = float(atr14[t])
        a50 = float(atr50[t])
        if not (
            np.isfinite(a14) and np.isfinite(a50) and a14 > 0.0 and a50 > 0.0
            and np.isfinite(h1_e20[t]) and np.isfinite(h1_e50[t]) and np.isfinite(h1_adx[t])
            and np.isfinite(rsi14[t - 1])
        ):
            continue
        if require_h4 and not (np.isfinite(h4_e20[t]) and np.isfinite(h4_e50[t])):
            continue
        if float(h1_adx[t]) < adx_min:
            continue
        if (a14 / a50) < 0.80:
            continue

        o, h, l, c = float(opens[t]), float(highs[t]), float(lows[t]), float(closes[t])
        e20, e50 = float(ema20[t]), float(ema50[t])
        prev_rsi = float(rsi14[t - 1])

        h1_up = float(h1_e20[t]) > float(h1_e50[t])
        h1_dn = float(h1_e20[t]) < float(h1_e50[t])
        h4_up = (float(h4_e20[t]) > float(h4_e50[t])) if require_h4 else True
        h4_dn = (float(h4_e20[t]) < float(h4_e50[t])) if require_h4 else True

        direction = 0
        raw_sl = 0.0
        if (
            h1_up and h4_up
            and e20 > e50
            and min(l, float(lows[t - 1])) <= e20
            and l >= e50 - 0.5 * a14
            and prev_rsi <= 50.0
            and c > o
            and c > e20
            and c > float(highs[t - 1])
        ):
            direction = 1
            raw_sl = (c - min(l, float(lows[t - 1]))) + 0.30 * a14
        elif (
            h1_dn and h4_dn
            and e20 < e50
            and max(h, float(highs[t - 1])) >= e20
            and h <= e50 + 0.5 * a14
            and prev_rsi >= 50.0
            and c < o
            and c < e20
            and c < float(lows[t - 1])
        ):
            direction = -1
            raw_sl = (max(h, float(highs[t - 1])) - c) + 0.30 * a14

        if direction == 0:
            continue

        sl_dist = float(np.clip(raw_sl, 1.5 * a14, 2.5 * a14))
        if not _passes_cost_and_daily_guard(
            entry_idx=t + 1,
            sl_dist=sl_dist,
            sp_open=sp_open,
            max_spread_sl_ratio=max_spread_sl_ratio,
            min_sl_usd=min_sl_usd,
        ):
            continue

        tr = _simulate_btc_position(
            arr=arr,
            strategy=name,
            direction=direction,
            entry_idx=t + 1,
            sl_dist=sl_dist,
            tp_r=tp_r,
            trail_atr_mult=trail_atr_mult,
            trail_start_r=1.0,
            early_kill_bars=early_kill_bars,
            early_kill_min_r=0.5,
            max_hold_bars=96,  # 8h safety bound on M5
            extra_slip_px=extra_slip_px,
        )
        trades.append(tr)
        exit_d = int(days[tr.exit_idx])
        day_r[exit_d] = day_r.get(exit_d, 0.0) + tr.r_multiple
        next_free_idx = tr.exit_idx + 1

    return trades


def run_b2_htf_sweep_reclaim(
    arr: dict[str, np.ndarray],
    *,
    extra_slip_px: float = 10.0,
    tp_r: float | None = 2.0,
    trail_atr_mult: float | None = None,
    require_h4: bool = True,
    adx_min: float = 16.0,
    min_sl_usd: float = 120.0,
    max_spread_sl_ratio: float = 0.20,
    daily_loss_cap_r: float = 2.0,
    early_kill_bars: int | None = None,
    name: str = "B2_HTF_SweepReclaim",
) -> list[CoreTrade]:
    """H4+H1 Aligned M5 12-Bar Liquidity Sweep & Strong Reclaim Close."""
    opens = arr["open"]
    highs = arr["high"]
    lows = arr["low"]
    closes = arr["close"]
    sp_open = arr["spread_open"]
    atr14 = arr["atr14"]
    atr50 = arr["atr50"]
    hh12 = arr["hh12_prev"]
    ll12 = arr["ll12_prev"]
    h1_e20 = arr["h1_ema20"]
    h1_e50 = arr["h1_ema50"]
    h1_adx = arr["h1_adx14"]
    h1_atr = arr["h1_atr14"]
    h1_c = arr["h1_close"]
    h4_e20 = arr["h4_ema20"]
    h4_e50 = arr["h4_ema50"]
    days = arr["day"]
    n = len(closes)

    trades: list[CoreTrade] = []
    day_r: dict[int, float] = {}
    next_free_idx = 300

    for t in range(300, n - 2):
        if t < next_free_idx:
            continue
        d = int(days[t])
        if daily_loss_cap_r > 0.0 and day_r.get(d, 0.0) <= -daily_loss_cap_r:
            continue

        a14 = float(atr14[t])
        a50 = float(atr50[t])
        ha = float(h1_atr[t])
        if not (
            np.isfinite(a14) and np.isfinite(a50) and a14 > 0.0 and a50 > 0.0
            and np.isfinite(ha) and ha > 0.0
            and np.isfinite(hh12[t]) and np.isfinite(ll12[t])
            and np.isfinite(h1_e20[t]) and np.isfinite(h1_e50[t]) and np.isfinite(h1_adx[t])
        ):
            continue
        if require_h4 and not (np.isfinite(h4_e20[t]) and np.isfinite(h4_e50[t])):
            continue
        if float(h1_adx[t]) < adx_min:
            continue
        if (a14 / a50) < 0.85:
            continue

        o, h, l, c = float(opens[t]), float(highs[t]), float(lows[t]), float(closes[t])
        rng = h - l
        if rng <= 1e-6:
            continue
        h1_up = float(h1_e20[t]) > float(h1_e50[t])
        h1_dn = float(h1_e20[t]) < float(h1_e50[t])
        h4_up = (float(h4_e20[t]) > float(h4_e50[t])) if require_h4 else True
        h4_dn = (float(h4_e20[t]) < float(h4_e50[t])) if require_h4 else True
        not_overext_up = (float(h1_c[t]) - float(h1_e20[t])) <= 2.2 * ha
        not_overext_dn = (float(h1_e20[t]) - float(h1_c[t])) <= 2.2 * ha

        direction = 0
        raw_sl = 0.0
        if (
            h1_up and h4_up and not_overext_up
            and l < float(ll12[t])
            and c > float(ll12[t])
            and c > o
            and ((c - l) / rng) >= 0.65
        ):
            direction = 1
            raw_sl = (c - l) + 0.25 * a14
        elif (
            h1_dn and h4_dn and not_overext_dn
            and h > float(hh12[t])
            and c < float(hh12[t])
            and c < o
            and ((h - c) / rng) >= 0.65
        ):
            direction = -1
            raw_sl = (h - c) + 0.25 * a14

        if direction == 0:
            continue

        sl_dist = float(np.clip(raw_sl, 1.5 * a14, 2.5 * a14))
        if not _passes_cost_and_daily_guard(
            entry_idx=t + 1,
            sl_dist=sl_dist,
            sp_open=sp_open,
            max_spread_sl_ratio=max_spread_sl_ratio,
            min_sl_usd=min_sl_usd,
        ):
            continue

        tr = _simulate_btc_position(
            arr=arr,
            strategy=name,
            direction=direction,
            entry_idx=t + 1,
            sl_dist=sl_dist,
            tp_r=tp_r,
            trail_atr_mult=trail_atr_mult,
            trail_start_r=1.0,
            early_kill_bars=early_kill_bars,
            early_kill_min_r=0.5,
            max_hold_bars=96,
            extra_slip_px=extra_slip_px,
        )
        trades.append(tr)
        exit_d = int(days[tr.exit_idx])
        day_r[exit_d] = day_r.get(exit_d, 0.0) + tr.r_multiple
        next_free_idx = tr.exit_idx + 1

    return trades


def run_b3_htf_squeeze_breakout(
    arr: dict[str, np.ndarray],
    *,
    extra_slip_px: float = 10.0,
    tp_r: float | None = None,
    trail_atr_mult: float | None = 2.5,
    require_h4: bool = True,
    min_sl_usd: float = 120.0,
    max_spread_sl_ratio: float = 0.20,
    daily_loss_cap_r: float = 2.0,
    name: str = "B3_HTF_SqueezeBreakout",
) -> list[CoreTrade]:
    """H4+H1 Trend Volatility Compression (ATR+BB Squeeze) Breakout on M5."""
    closes = arr["close"]
    sp_open = arr["spread_open"]
    atr14 = arr["atr14"]
    atr50 = arr["atr50"]
    sma20 = arr["sma20"]
    std20 = arr["std20"]
    std20_ma50 = arr["std20_ma50"]
    h1_e20 = arr["h1_ema20"]
    h1_e50 = arr["h1_ema50"]
    h4_e20 = arr["h4_ema20"]
    h4_e50 = arr["h4_ema50"]
    days = arr["day"]
    n = len(closes)

    trades: list[CoreTrade] = []
    day_r: dict[int, float] = {}
    next_free_idx = 300

    for t in range(300, n - 2):
        if t < next_free_idx:
            continue
        d = int(days[t])
        if daily_loss_cap_r > 0.0 and day_r.get(d, 0.0) <= -daily_loss_cap_r:
            continue

        a14 = float(atr14[t])
        a14_p = float(atr14[t - 1])
        a50_p = float(atr50[t - 1])
        s20 = float(std20[t])
        s20_p = float(std20[t - 1])
        s20_ma_p = float(std20_ma50[t - 1])
        m20 = float(sma20[t])
        if not (
            np.isfinite(a14) and a14 > 0.0
            and np.isfinite(a14_p) and np.isfinite(a50_p) and a50_p > 0.0
            and np.isfinite(s20) and np.isfinite(s20_p) and np.isfinite(s20_ma_p) and np.isfinite(m20)
            and np.isfinite(h1_e20[t]) and np.isfinite(h1_e50[t])
        ):
            continue
        if require_h4 and not (np.isfinite(h4_e20[t]) and np.isfinite(h4_e50[t])):
            continue

        if (a14_p / a50_p) > 0.85 or s20_p >= s20_ma_p:
            continue

        h1_up = float(h1_e20[t]) > float(h1_e50[t])
        h1_dn = float(h1_e20[t]) < float(h1_e50[t])
        h4_up = (float(h4_e20[t]) > float(h4_e50[t])) if require_h4 else True
        h4_dn = (float(h4_e20[t]) < float(h4_e50[t])) if require_h4 else True

        c = float(closes[t])
        direction = 0
        if h1_up and h4_up and c > (m20 + 2.0 * s20):
            direction = 1
        elif h1_dn and h4_dn and c < (m20 - 2.0 * s20):
            direction = -1

        if direction == 0:
            continue

        sl_dist = 2.0 * a14
        if not _passes_cost_and_daily_guard(
            entry_idx=t + 1,
            sl_dist=sl_dist,
            sp_open=sp_open,
            max_spread_sl_ratio=max_spread_sl_ratio,
            min_sl_usd=min_sl_usd,
        ):
            continue

        tr = _simulate_btc_position(
            arr=arr,
            strategy=name,
            direction=direction,
            entry_idx=t + 1,
            sl_dist=sl_dist,
            tp_r=tp_r,
            trail_atr_mult=trail_atr_mult,
            trail_start_r=1.0,
            early_kill_bars=None,
            early_kill_min_r=0.5,
            max_hold_bars=144,  # 12h safety bound
            extra_slip_px=extra_slip_px,
        )
        trades.append(tr)
        exit_d = int(days[tr.exit_idx])
        day_r[exit_d] = day_r.get(exit_d, 0.0) + tr.r_multiple
        next_free_idx = tr.exit_idx + 1

    return trades


def run_b4_htf_donchian_momentum(
    arr: dict[str, np.ndarray],
    *,
    extra_slip_px: float = 10.0,
    tp_r: float | None = None,
    trail_atr_mult: float | None = 2.5,
    require_h4: bool = True,
    adx_min: float = 20.0,
    min_sl_usd: float = 150.0,
    max_spread_sl_ratio: float = 0.20,
    daily_loss_cap_r: float = 2.0,
    name: str = "B4_HTF_DonchianMomentum",
) -> list[CoreTrade]:
    """H4+H1 Aligned M5 Donchian-20 Fresh Momentum Breakout + Chandelier Trail."""
    closes = arr["close"]
    sp_open = arr["spread_open"]
    ema50 = arr["ema50"]
    atr14 = arr["atr14"]
    atr50 = arr["atr50"]
    hh20 = arr["hh20_prev"]
    ll20 = arr["ll20_prev"]
    h1_e20 = arr["h1_ema20"]
    h1_e50 = arr["h1_ema50"]
    h1_adx = arr["h1_adx14"]
    h4_e20 = arr["h4_ema20"]
    h4_e50 = arr["h4_ema50"]
    days = arr["day"]
    n = len(closes)

    trades: list[CoreTrade] = []
    day_r: dict[int, float] = {}
    next_free_idx = 300

    for t in range(300, n - 2):
        if t < next_free_idx:
            continue
        d = int(days[t])
        if daily_loss_cap_r > 0.0 and day_r.get(d, 0.0) <= -daily_loss_cap_r:
            continue

        a14 = float(atr14[t])
        a50 = float(atr50[t])
        if not (
            np.isfinite(a14) and np.isfinite(a50) and a14 > 0.0 and a50 > 0.0
            and np.isfinite(hh20[t]) and np.isfinite(ll20[t])
            and np.isfinite(hh20[t - 1]) and np.isfinite(ll20[t - 1])
            and np.isfinite(h1_e20[t]) and np.isfinite(h1_e50[t]) and np.isfinite(h1_adx[t])
        ):
            continue
        if require_h4 and not (np.isfinite(h4_e20[t]) and np.isfinite(h4_e50[t])):
            continue
        if (a14 / a50) < 0.90 or float(h1_adx[t]) < adx_min:
            continue

        h1_up = float(h1_e20[t]) > float(h1_e50[t])
        h1_dn = float(h1_e20[t]) < float(h1_e50[t])
        h4_up = (float(h4_e20[t]) > float(h4_e50[t])) if require_h4 else True
        h4_dn = (float(h4_e20[t]) < float(h4_e50[t])) if require_h4 else True

        c = float(closes[t])
        c_prev = float(closes[t - 1])
        direction = 0
        if h1_up and h4_up and c > float(ema50[t]) and c > float(hh20[t]) and c_prev <= float(hh20[t - 1]):
            direction = 1
        elif h1_dn and h4_dn and c < float(ema50[t]) and c < float(ll20[t]) and c_prev >= float(ll20[t - 1]):
            direction = -1

        if direction == 0:
            continue

        sl_dist = 2.0 * a14
        if not _passes_cost_and_daily_guard(
            entry_idx=t + 1,
            sl_dist=sl_dist,
            sp_open=sp_open,
            max_spread_sl_ratio=max_spread_sl_ratio,
            min_sl_usd=min_sl_usd,
        ):
            continue

        tr = _simulate_btc_position(
            arr=arr,
            strategy=name,
            direction=direction,
            entry_idx=t + 1,
            sl_dist=sl_dist,
            tp_r=tp_r,
            trail_atr_mult=trail_atr_mult,
            trail_start_r=1.0,
            early_kill_bars=None,
            early_kill_min_r=0.5,
            max_hold_bars=144,
            extra_slip_px=extra_slip_px,
        )
        trades.append(tr)
        exit_d = int(days[tr.exit_idx])
        day_r[exit_d] = day_r.get(exit_d, 0.0) + tr.r_multiple
        next_free_idx = tr.exit_idx + 1

    return trades


def run_btc_c4f_htf_pullback(
    arr: dict[str, np.ndarray],
    *,
    extra_slip_px: float = 10.0,
    sl_h1_atr_mult: float = 1.2,
    trail_h1_atr_mult: float = 2.0,
    trail_start_r: float = 1.0,
    adx_min: float = 20.0,
    rsi_pullback_pad: float = 0.0,
    min_conviction_tier: int = 1,
    max_h1_stretch_atr: float = 0.0,
    session_start_hour: int = 7,
    session_end_hour: int = 20,
    weekdays_only: bool = True,
    use_h4_ema200: bool = False,
    max_hold_bars: int = 288,
    max_spread_sl_ratio: float = 0.20,
    min_sl_usd: float = 150.0,
    name: str = "C4f_BTC_H4H1_Pullback_Trail",
) -> list[CoreTrade]:
    """Locked Winner C4f: H4 Macro Stack (EMA20/50/100) + H1 Trend (EMA20/50 & ADX>=20)
    -> Mon-Fri Active Session (07-20 UTC) M5 EMA20-50 Pullback & Resumption Close,
    Structural SL = 1.2x H1 ATR14, OnNewBar Chandelier Trail = 2.0x H1 ATR14 after +1.0R.
    """
    opens = arr["open"]
    highs = arr["high"]
    lows = arr["low"]
    closes = arr["close"]
    sp_open = arr["spread_open"]
    ema20 = arr["ema20"]
    ema50 = arr["ema50"]
    atr14 = arr["atr14"]
    rsi14 = arr["rsi14"]
    h1_e20 = arr["h1_ema20"]
    h1_e50 = arr["h1_ema50"]
    h1_atr = arr["h1_atr14"]
    h1_adx = arr["h1_adx14"]
    h1_c = arr["h1_close"]
    h4_e20 = arr["h4_ema20"]
    h4_e50 = arr["h4_ema50"]
    h4_slow = arr["h4_ema200"] if use_h4_ema200 else arr["h4_ema100"]
    hours = arr["hour"]
    dow = arr["dow"]
    n = len(closes)

    trades: list[CoreTrade] = []
    next_free_idx = 300

    for t in range(300, n - 2):
        if t < next_free_idx:
            continue
        if weekdays_only and int(dow[t]) >= 5:
            continue
        hr = int(hours[t])
        if hr < session_start_hour or hr > session_end_hour:
            continue

        ha = float(h1_atr[t])
        a14 = float(atr14[t])
        if not (
            np.isfinite(ha) and ha > 50.0
            and np.isfinite(a14) and a14 > 0.0
            and np.isfinite(h1_e20[t]) and np.isfinite(h1_e50[t]) and np.isfinite(h1_adx[t])
            and np.isfinite(h4_e20[t]) and np.isfinite(h4_e50[t]) and np.isfinite(h4_slow[t])
            and np.isfinite(rsi14[t - 1])
        ):
            continue
        if float(h1_adx[t]) < adx_min:
            continue

        o, h, l, c = float(opens[t]), float(highs[t]), float(lows[t]), float(closes[t])
        e20, e50 = float(ema20[t]), float(ema50[t])
        prev_rsi = float(rsi14[t - 1])

        h1_up = float(h1_e20[t]) > float(h1_e50[t])
        h4_up = (float(h4_e20[t]) > float(h4_e50[t])) and (float(h4_e50[t]) > float(h4_slow[t]))
        h1_dn = float(h1_e20[t]) < float(h1_e50[t])
        h4_dn = (float(h4_e20[t]) < float(h4_e50[t])) and (float(h4_e50[t]) < float(h4_slow[t]))

        direction = 0
        if (
            h1_up and h4_up
            and e20 > e50
            and min(l, float(lows[t - 1])) <= e20
            and l >= e50 - 0.5 * a14
            and prev_rsi <= (50.0 + rsi_pullback_pad)
            and c > o
            and c > e20
            and c > float(highs[t - 1])
            and (max_h1_stretch_atr <= 0.0 or (float(h1_c[t]) - float(h1_e20[t])) <= max_h1_stretch_atr * ha)
        ):
            direction = 1
        elif (
            h1_dn and h4_dn
            and e20 < e50
            and max(h, float(highs[t - 1])) >= e20
            and h <= e50 + 0.5 * a14
            and prev_rsi >= (50.0 - rsi_pullback_pad)
            and c < o
            and c < e20
            and c < float(lows[t - 1])
            and (max_h1_stretch_atr <= 0.0 or (float(h1_e20[t]) - float(h1_c[t])) <= max_h1_stretch_atr * ha)
        ):
            direction = -1

        if direction == 0:
            continue

        sl_dist = sl_h1_atr_mult * ha
        if not _passes_cost_and_daily_guard(
            entry_idx=t + 1,
            sl_dist=sl_dist,
            sp_open=sp_open,
            max_spread_sl_ratio=max_spread_sl_ratio,
            min_sl_usd=min_sl_usd,
        ):
            continue

        if min_conviction_tier > 1:
            rng = max(h - l, 1e-6)
            c_str = ((c - l) / rng) if direction > 0 else ((h - c) / rng)
            b_rat = abs(c - o) / rng
            sp_rat = max(0.0, float(sp_open[t + 1])) / max(sl_dist, 1.0)
            tier = 1 + (1 if float(h1_adx[t]) >= 25.0 else 0) + (1 if (c_str >= 0.70 and b_rat >= 0.45 and sp_rat <= 0.05) else 0)
            if tier < min_conviction_tier:
                continue

        tr = _simulate_btc_position(
            arr=arr,
            strategy=name,
            direction=direction,
            entry_idx=t + 1,
            sl_dist=sl_dist,
            tp_r=None,
            trail_atr_mult=trail_h1_atr_mult,
            trail_start_r=trail_start_r,
            trail_use_h1_atr=True,
            early_kill_bars=None,
            early_kill_min_r=0.5,
            max_hold_bars=max_hold_bars,
            extra_slip_px=extra_slip_px,
        )
        trades.append(tr)
        next_free_idx = tr.exit_idx + 1

    return trades


def run_btc_c3i_h1_donchian(
    arr: dict[str, np.ndarray],
    *,
    extra_slip_px: float = 10.0,
    sl_h1_atr_mult: float = 1.5,
    trail_h1_atr_mult: float = 2.0,
    adx_min: float = 18.0,
    max_hold_bars: int = 576,
    max_spread_sl_ratio: float = 0.20,
    min_sl_usd: float = 150.0,
    name: str = "C3i_BTC_H1Donch20_H4E200_Trail",
) -> list[CoreTrade]:
    """Secondary Benchmark C3i: H4 EMA20/50/200 + H1 EMA20/50 & ADX>=18 -> M5 breaks H1 20-bar Donchian."""
    closes = arr["close"]
    sp_open = arr["spread_open"]
    h1_e20 = arr["h1_ema20"]
    h1_e50 = arr["h1_ema50"]
    h1_atr = arr["h1_atr14"]
    h1_adx = arr["h1_adx14"]
    h1_hh20 = arr["h1_hh20_prev"]
    h1_ll20 = arr["h1_ll20_prev"]
    h4_e20 = arr["h4_ema20"]
    h4_e50 = arr["h4_ema50"]
    h4_e200 = arr["h4_ema200"]
    hours = arr["hour"]
    dow = arr["dow"]
    n = len(closes)

    trades: list[CoreTrade] = []
    next_free_idx = 300

    for t in range(300, n - 2):
        if t < next_free_idx or int(dow[t]) >= 5 or not (7 <= int(hours[t]) <= 20):
            continue
        ha = float(h1_atr[t])
        if not (
            np.isfinite(ha) and ha > 50.0
            and np.isfinite(h1_hh20[t]) and np.isfinite(h1_hh20[t - 1])
            and np.isfinite(h1_ll20[t]) and np.isfinite(h1_ll20[t - 1])
            and np.isfinite(h4_e200[t]) and np.isfinite(h1_adx[t])
        ):
            continue
        if float(h1_adx[t]) < adx_min:
            continue

        c, cp = float(closes[t]), float(closes[t - 1])
        h1_up = float(h1_e20[t]) > float(h1_e50[t])
        h4_up = (float(h4_e20[t]) > float(h4_e50[t])) and (float(h4_e50[t]) > float(h4_e200[t]))
        h1_dn = float(h1_e20[t]) < float(h1_e50[t])
        h4_dn = (float(h4_e20[t]) < float(h4_e50[t])) and (float(h4_e50[t]) < float(h4_e200[t]))

        direction = 0
        if h1_up and h4_up and c > float(h1_hh20[t]) and cp <= float(h1_hh20[t - 1]):
            direction = 1
        elif h1_dn and h4_dn and c < float(h1_ll20[t]) and cp >= float(h1_ll20[t - 1]):
            direction = -1
        if direction == 0:
            continue

        sl_dist = sl_h1_atr_mult * ha
        if not _passes_cost_and_daily_guard(
            entry_idx=t + 1,
            sl_dist=sl_dist,
            sp_open=sp_open,
            max_spread_sl_ratio=max_spread_sl_ratio,
            min_sl_usd=min_sl_usd,
        ):
            continue

        tr = _simulate_btc_position(
            arr=arr,
            strategy=name,
            direction=direction,
            entry_idx=t + 1,
            sl_dist=sl_dist,
            tp_r=None,
            trail_atr_mult=trail_h1_atr_mult,
            trail_start_r=1.0,
            trail_use_h1_atr=True,
            early_kill_bars=None,
            early_kill_min_r=0.5,
            max_hold_bars=max_hold_bars,
            extra_slip_px=extra_slip_px,
        )
        trades.append(tr)
        next_free_idx = tr.exit_idx + 1

    return trades


__all__ = [
    "BtcSpreadSummary",
    "CoreStrategyStats",
    "CoreTrade",
    "compute_causal_htf_for_m5",
    "prepare_btc_m5_arrays",
    "resample_exness_ticks_to_m5",
    "resample_m5_to_htf",
    "run_b1_dual_htf_pullback",
    "run_b2_htf_sweep_reclaim",
    "run_b3_htf_squeeze_breakout",
    "run_b4_htf_donchian_momentum",
    "run_btc_c3i_h1_donchian",
    "run_btc_c4f_htf_pullback",
    "summarize_core_trades",
    "summarize_spreads",
]
