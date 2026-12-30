"""Pure Rule-Based Core Strategies for XAUUSDc M15 (NO ML, NO LLM).

Every indicator uses exact MT5-parity formulas (`mt5_ema`, `mt5_atr`, `mt5_adx`, `mt5_rsi`),
causal closed-bar HTF lookups, and realistic next-bar-open execution (`opens[t+1]`) so the
exact same logic can be translated 1:1 to MQL5 with zero drift.
"""

from __future__ import annotations

from dataclasses import dataclass
from datetime import datetime, timezone
from typing import Any

import numpy as np
import pandas as pd

from src.ml.indicators import mt5_adx, mt5_atr, mt5_ema, mt5_rsi


@dataclass(frozen=True)
class CoreTrade:
    strategy: str
    direction: int  # +1 BUY, -1 SELL
    entry_idx: int
    exit_idx: int
    entry_time: int
    exit_time: int
    entry_price: float
    exit_price: float
    sl_dist: float
    r_multiple: float
    exit_reason: str


@dataclass(frozen=True)
class CoreStrategyStats:
    name: str
    trades: int
    wins: int
    losses: int
    win_rate_pct: float
    avg_win_r: float
    avg_loss_r: float
    expectancy_r: float
    profit_factor: float
    total_r: float
    max_dd_r: float
    buy_trades: int
    buy_pf: float
    sell_trades: int
    sell_pf: float


def compute_causal_htf_state(
    m15_times: np.ndarray,
    htf_df: pd.DataFrame,
    htf_bar_seconds: int,
) -> tuple[np.ndarray, np.ndarray, np.ndarray, np.ndarray]:
    """Map each M15 closed bar to the most recently CLOSED HTF bar (strictly causal).

    A closed M15 bar with open-time `t_m15` closes at `t_m15 + 900`.
    An HTF bar with open-time `t_htf` closes at `t_htf + htf_bar_seconds`.
    So it is strictly closed & known iff `t_htf + htf_bar_seconds <= t_m15 + 900`.
    """
    n = len(m15_times)
    ema20_out = np.full(n, np.nan, dtype=np.float64)
    ema50_out = np.full(n, np.nan, dtype=np.float64)
    atr14_out = np.full(n, np.nan, dtype=np.float64)
    adx14_out = np.full(n, np.nan, dtype=np.float64)
    if htf_df is None or len(htf_df) < 60:
        return ema20_out, ema50_out, atr14_out, adx14_out

    h_times = htf_df["time"].to_numpy(dtype=np.int64)
    h_close_times = h_times + int(htf_bar_seconds)
    h_highs = htf_df["high"].to_numpy(dtype=np.float64)
    h_lows = htf_df["low"].to_numpy(dtype=np.float64)
    h_closes = htf_df["close"].to_numpy(dtype=np.float64)

    e20 = mt5_ema(h_closes, 20)
    e50 = mt5_ema(h_closes, 50)
    atr = mt5_atr(h_highs, h_lows, h_closes, 14)
    adx, _, _ = mt5_adx(h_highs, h_lows, h_closes, 14)

    m15_close_times = m15_times + 900
    idxs = np.searchsorted(h_close_times, m15_close_times, side="right") - 1
    valid = idxs >= 0
    v_idx = idxs[valid]
    ema20_out[valid] = e20[v_idx]
    ema50_out[valid] = e50[v_idx]
    atr14_out[valid] = atr[v_idx]
    adx14_out[valid] = adx[v_idx]
    return ema20_out, ema50_out, atr14_out, adx14_out


def prepare_m15_market_arrays(
    m15_df: pd.DataFrame,
    h1_df: pd.DataFrame,
    h4_df: pd.DataFrame,
) -> dict[str, np.ndarray]:
    """Precompute exact MT5-parity indicator arrays once for fast, identical strategy evaluation."""
    times = m15_df["time"].to_numpy(dtype=np.int64)
    opens = m15_df["open"].to_numpy(dtype=np.float64)
    highs = m15_df["high"].to_numpy(dtype=np.float64)
    lows = m15_df["low"].to_numpy(dtype=np.float64)
    closes = m15_df["close"].to_numpy(dtype=np.float64)

    ema20 = mt5_ema(closes, 20)
    ema50 = mt5_ema(closes, 50)
    atr14 = mt5_atr(highs, lows, closes, 14)
    atr50 = mt5_atr(highs, lows, closes, 50)
    rsi14 = mt5_rsi(closes, 14)
    adx14, _, _ = mt5_adx(highs, lows, closes, 14)

    h_s = pd.Series(highs)
    l_s = pd.Series(lows)
    c_s = pd.Series(closes)
    hh20_prev = h_s.rolling(20).max().shift(1).to_numpy(dtype=np.float64)
    ll20_prev = l_s.rolling(20).min().shift(1).to_numpy(dtype=np.float64)
    sma20 = c_s.rolling(20).mean().to_numpy(dtype=np.float64)
    std20 = c_s.rolling(20).std(ddof=0).to_numpy(dtype=np.float64)
    std20_ma50 = pd.Series(std20).rolling(50).mean().to_numpy(dtype=np.float64)

    h1_e20, h1_e50, h1_atr14, h1_adx14 = compute_causal_htf_state(times, h1_df, 3600)
    h4_e20, h4_e50, h4_atr14, h4_adx14 = compute_causal_htf_state(times, h4_df, 14400)

    dt_series = pd.to_datetime(times, unit="s", utc=True)
    hours = dt_series.hour.to_numpy(dtype=np.int32)
    minutes = dt_series.minute.to_numpy(dtype=np.int32)
    days = (times // 86400).astype(np.int64)

    return {
        "time": times,
        "open": opens,
        "high": highs,
        "low": lows,
        "close": closes,
        "ema20": ema20,
        "ema50": ema50,
        "atr14": atr14,
        "atr50": atr50,
        "rsi14": rsi14,
        "adx14": adx14,
        "hh20_prev": hh20_prev,
        "ll20_prev": ll20_prev,
        "sma20": sma20,
        "std20": std20,
        "std20_ma50": std20_ma50,
        "h1_ema20": h1_e20,
        "h1_ema50": h1_e50,
        "h1_atr14": h1_atr14,
        "h1_adx14": h1_adx14,
        "h4_ema20": h4_e20,
        "h4_ema50": h4_e50,
        "h4_atr14": h4_atr14,
        "h4_adx14": h4_adx14,
        "hour": hours,
        "minute": minutes,
        "day": days,
    }


def _simulate_position(
    *,
    arr: dict[str, np.ndarray],
    strategy: str,
    direction: int,
    entry_idx: int,
    sl_dist: float,
    tp_r: float | None,
    trail_atr_mult: float | None,
    trail_start_r: float,
    be_trigger_r: float | None,
    eod_flat_hour_min: tuple[int, int] | None,
    max_hold_bars: int,
    total_cost_px: float,
) -> CoreTrade:
    """Realistic MQL5-identical bar-by-bar simulator entering at `opens[entry_idx]`."""
    opens = arr["open"]
    highs = arr["high"]
    lows = arr["low"]
    closes = arr["close"]
    atr14 = arr["atr14"]
    times = arr["time"]
    hours = arr["hour"]
    minutes = arr["minute"]
    n = len(opens)

    raw_open = float(opens[entry_idx])
    half_cost = 0.5 * total_cost_px
    fill_entry = raw_open + half_cost if direction > 0 else raw_open - half_cost

    cur_sl = (fill_entry - sl_dist) if direction > 0 else (fill_entry + sl_dist)
    tp_px = (
        ((fill_entry + tp_r * sl_dist) if direction > 0 else (fill_entry - tp_r * sl_dist))
        if tp_r is not None
        else None
    )

    peak_fav = 0.0
    end_idx = min(n - 1, entry_idx + max_hold_bars - 1)
    exit_idx = end_idx
    exit_px = float(closes[end_idx]) - half_cost if direction > 0 else float(closes[end_idx]) + half_cost
    exit_reason = "TIME"

    for j in range(entry_idx, end_idx + 1):
        h = float(highs[j])
        l = float(lows[j])
        c = float(closes[j])
        a = max(float(atr14[j]), 1e-6)

        # Conservative intrabar ordering: check SL BEFORE TP on every bar
        if direction > 0:
            hit_sl = (l - half_cost) <= cur_sl
            hit_tp = (tp_px is not None) and ((h - half_cost) >= tp_px)
        else:
            hit_sl = (h + half_cost) >= cur_sl
            hit_tp = (tp_px is not None) and ((l + half_cost) <= tp_px)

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

        # End-of-day flat exit (zero overnight swap / gap risk)
        if eod_flat_hour_min is not None:
            fh, fm = eod_flat_hour_min
            if int(hours[j]) > fh or (int(hours[j]) == fh and int(minutes[j]) >= fm):
                exit_idx = j
                exit_px = (c - half_cost) if direction > 0 else (c + half_cost)
                exit_reason = "EOD"
                break

        # Causal bar-close stop updates (applied from bar j+1 onward, identical to MQL5 new-bar check)
        fav = (h - fill_entry) if direction > 0 else (fill_entry - l)
        if fav > peak_fav:
            peak_fav = fav
        r_peak = peak_fav / sl_dist

        if be_trigger_r is not None and r_peak >= be_trigger_r - 1e-9:
            be_sl = fill_entry + 0.05 * sl_dist if direction > 0 else fill_entry - 0.05 * sl_dist
            if direction > 0 and be_sl > cur_sl and be_sl < c:
                cur_sl = be_sl
            elif direction < 0 and be_sl < cur_sl and be_sl > c:
                cur_sl = be_sl

        if trail_atr_mult is not None and r_peak >= trail_start_r - 1e-9:
            cand = (c - trail_atr_mult * a) if direction > 0 else (c + trail_atr_mult * a)
            if direction > 0 and cand > cur_sl and cand < c:
                cur_sl = cand
            elif direction < 0 and cand < cur_sl and cand > c:
                cur_sl = cand

    r_mult = ((exit_px - fill_entry) if direction > 0 else (fill_entry - exit_px)) / sl_dist
    return CoreTrade(
        strategy=strategy,
        direction=direction,
        entry_idx=entry_idx,
        exit_idx=exit_idx,
        entry_time=int(times[entry_idx]),
        exit_time=int(times[exit_idx]),
        entry_price=round(fill_entry, 4),
        exit_price=round(exit_px, 4),
        sl_dist=round(sl_dist, 4),
        r_multiple=round(float(r_mult), 4),
        exit_reason=exit_reason,
    )


def run_s1_donchian_trail(
    arr: dict[str, np.ndarray],
    *,
    total_cost_px: float = 0.40,
    fixed_tp_r: float | None = None,
    name: str = "S1_DonchianTrail",
) -> list[CoreTrade]:
    """Strategy 1: 20-Bar Donchian Breakout + H1 Trend/ADX + ATR Chandelier Trailing Stop."""
    closes = arr["close"]
    ema50 = arr["ema50"]
    atr14 = arr["atr14"]
    atr50 = arr["atr50"]
    hh20 = arr["hh20_prev"]
    ll20 = arr["ll20_prev"]
    h1_e20 = arr["h1_ema20"]
    h1_e50 = arr["h1_ema50"]
    h1_adx = arr["h1_adx14"]
    hours = arr["hour"]
    n = len(closes)

    trades: list[CoreTrade] = []
    next_free_idx = 220

    for t in range(220, n - 2):
        if t < next_free_idx:
            continue
        hr = int(hours[t])
        if hr < 7 or hr > 20:
            continue
        a14 = float(atr14[t])
        a50 = float(atr50[t])
        if not (np.isfinite(a14) and np.isfinite(a50) and a14 > 0.0 and a50 > 0.0):
            continue
        if (a14 / a50) < 0.80:
            continue
        if not (np.isfinite(h1_e20[t]) and np.isfinite(h1_e50[t]) and np.isfinite(h1_adx[t])):
            continue
        if float(h1_adx[t]) < 20.0:
            continue
        if not (np.isfinite(hh20[t]) and np.isfinite(ll20[t]) and np.isfinite(hh20[t - 1]) and np.isfinite(ll20[t - 1])):
            continue

        c = float(closes[t])
        c_prev = float(closes[t - 1])
        direction = 0
        if float(h1_e20[t]) > float(h1_e50[t]) and c > float(ema50[t]) and c > float(hh20[t]) and c_prev <= float(hh20[t - 1]):
            direction = 1
        elif float(h1_e20[t]) < float(h1_e50[t]) and c < float(ema50[t]) and c < float(ll20[t]) and c_prev >= float(ll20[t - 1]):
            direction = -1

        if direction == 0:
            continue

        sl_dist = 2.0 * a14
        tr = _simulate_position(
            arr=arr,
            strategy=name,
            direction=direction,
            entry_idx=t + 1,
            sl_dist=sl_dist,
            tp_r=fixed_tp_r,
            trail_atr_mult=None if fixed_tp_r is not None else 2.5,
            trail_start_r=1.0,
            be_trigger_r=None,
            eod_flat_hour_min=None,
            max_hold_bars=192,  # 48h safety bound
            total_cost_px=total_cost_px,
        )
        trades.append(tr)
        next_free_idx = tr.exit_idx + 1

    return trades


def run_s2_session_orb(
    arr: dict[str, np.ndarray],
    *,
    total_cost_px: float = 0.40,
    tp_r: float | None = 2.0,
    trail_atr_mult: float | None = None,
    be_trigger_r: float | None = None,
    name: str = "S2_SessionORB",
) -> list[CoreTrade]:
    """Strategy 2: Asian Compression Box (00:00-06:45 UTC) Breakout during London/NY + EOD Flat."""
    highs = arr["high"]
    lows = arr["low"]
    closes = arr["close"]
    atr14 = arr["atr14"]
    h1_e20 = arr["h1_ema20"]
    h1_e50 = arr["h1_ema50"]
    h1_atr = arr["h1_atr14"]
    hours = arr["hour"]
    days = arr["day"]
    n = len(closes)

    # Precompute Asian session High/Low per UTC calendar day (strictly causal: bars with hour 0..6)
    day_box: dict[int, tuple[float, float, int]] = {}
    for i in range(n):
        if int(hours[i]) < 7:
            d = int(days[i])
            hi, lo = float(highs[i]), float(lows[i])
            if d not in day_box:
                day_box[d] = (hi, lo, 1)
            else:
                oh, ol, cnt = day_box[d]
                day_box[d] = (max(oh, hi), min(ol, lo), cnt + 1)

    trades: list[CoreTrade] = []
    traded_days: set[int] = set()
    next_free_idx = 220

    for t in range(220, n - 2):
        if t < next_free_idx:
            continue
        hr = int(hours[t])
        if hr < 7 or hr > 15:
            continue
        d = int(days[t])
        if d in traded_days or d not in day_box:
            continue
        box_hi, box_lo, box_cnt = day_box[d]
        if box_cnt < 16:  # require at least 4h of Asian session data
            continue
        a14 = float(atr14[t])
        ha = float(h1_atr[t])
        if not (np.isfinite(a14) and np.isfinite(ha) and np.isfinite(h1_e20[t]) and np.isfinite(h1_e50[t]) and a14 > 0 and ha > 0):
            continue

        box_w = box_hi - box_lo
        if box_w < 0.6 * ha or box_w > 2.5 * ha:
            continue

        c = float(closes[t])
        direction = 0
        if c > box_hi and float(h1_e20[t]) > float(h1_e50[t]):
            direction = 1
        elif c < box_lo and float(h1_e20[t]) < float(h1_e50[t]):
            direction = -1

        if direction == 0:
            continue

        sl_dist = float(np.clip(box_w, 1.5 * a14, 2.5 * a14))
        tr = _simulate_position(
            arr=arr,
            strategy=name,
            direction=direction,
            entry_idx=t + 1,
            sl_dist=sl_dist,
            tp_r=tp_r,
            trail_atr_mult=trail_atr_mult,
            trail_start_r=1.0,
            be_trigger_r=be_trigger_r,
            eod_flat_hour_min=(20, 45),
            max_hold_bars=64,
            total_cost_px=total_cost_px,
        )
        trades.append(tr)
        traded_days.add(d)
        next_free_idx = tr.exit_idx + 1

    return trades


def run_s3_trend_pullback(
    arr: dict[str, np.ndarray],
    *,
    total_cost_px: float = 0.40,
    tp_r: float = 2.0,
    be_trigger_r: float | None = None,
    name: str = "S3_TrendPullback",
) -> list[CoreTrade]:
    """Strategy 3: H1+H4 Strong Trend Pullback into M15 EMA20-50 Value Zone + Resumption Close."""
    opens = arr["open"]
    highs = arr["high"]
    lows = arr["low"]
    closes = arr["close"]
    ema20 = arr["ema20"]
    ema50 = arr["ema50"]
    atr14 = arr["atr14"]
    rsi14 = arr["rsi14"]
    h1_e20 = arr["h1_ema20"]
    h1_e50 = arr["h1_ema50"]
    h1_adx = arr["h1_adx14"]
    h4_e20 = arr["h4_ema20"]
    h4_e50 = arr["h4_ema50"]
    hours = arr["hour"]
    n = len(closes)

    trades: list[CoreTrade] = []
    next_free_idx = 220

    for t in range(220, n - 2):
        if t < next_free_idx:
            continue
        hr = int(hours[t])
        if hr < 7 or hr > 19:
            continue
        a14 = float(atr14[t])
        if not (
            np.isfinite(a14) and a14 > 0.0
            and np.isfinite(h1_e20[t]) and np.isfinite(h1_e50[t]) and np.isfinite(h1_adx[t])
            and np.isfinite(h4_e20[t]) and np.isfinite(h4_e50[t])
            and np.isfinite(rsi14[t - 1])
        ):
            continue
        if float(h1_adx[t]) < 22.0:
            continue

        o, h, l, c = float(opens[t]), float(highs[t]), float(lows[t]), float(closes[t])
        e20, e50 = float(ema20[t]), float(ema50[t])
        prev_rsi = float(rsi14[t - 1])

        direction = 0
        raw_sl = 0.0
        if (
            float(h1_e20[t]) > float(h1_e50[t])
            and float(h4_e20[t]) > float(h4_e50[t])
            and e20 > e50
            and min(l, float(lows[t - 1])) <= e20
            and l >= e50 - 0.5 * a14
            and prev_rsi <= 50.0
            and c > o
            and c > e20
            and c > float(highs[t - 1])
        ):
            direction = 1
            swing_lo = min(l, float(lows[t - 1]))
            raw_sl = (c - swing_lo) + 0.25 * a14
        elif (
            float(h1_e20[t]) < float(h1_e50[t])
            and float(h4_e20[t]) < float(h4_e50[t])
            and e20 < e50
            and max(h, float(highs[t - 1])) >= e20
            and h <= e50 + 0.5 * a14
            and prev_rsi >= 50.0
            and c < o
            and c < e20
            and c < float(lows[t - 1])
        ):
            direction = -1
            swing_hi = max(h, float(highs[t - 1]))
            raw_sl = (swing_hi - c) + 0.25 * a14

        if direction == 0:
            continue

        sl_dist = float(np.clip(raw_sl, 1.5 * a14, 2.5 * a14))
        tr = _simulate_position(
            arr=arr,
            strategy=name,
            direction=direction,
            entry_idx=t + 1,
            sl_dist=sl_dist,
            tp_r=tp_r,
            trail_atr_mult=None,
            trail_start_r=1.0,
            be_trigger_r=be_trigger_r,
            eod_flat_hour_min=None,
            max_hold_bars=96,
            total_cost_px=total_cost_px,
        )
        trades.append(tr)
        next_free_idx = tr.exit_idx + 1

    return trades


def run_s4_h1_pullback(
    arr: dict[str, np.ndarray],
    *,
    total_cost_px: float = 0.40,
    tp_r: float | None = 2.0,
    trail_atr_mult: float | None = None,
    name: str = "S4_H1Pullback",
) -> list[CoreTrade]:
    """Strategy 4: Single-HTF (H1 Only) Trend EMA Pullback (removes slow H4 lag; NO BE)."""
    opens = arr["open"]
    highs = arr["high"]
    lows = arr["low"]
    closes = arr["close"]
    ema20 = arr["ema20"]
    ema50 = arr["ema50"]
    atr14 = arr["atr14"]
    rsi14 = arr["rsi14"]
    h1_e20 = arr["h1_ema20"]
    h1_e50 = arr["h1_ema50"]
    h1_adx = arr["h1_adx14"]
    hours = arr["hour"]
    n = len(closes)

    trades: list[CoreTrade] = []
    next_free_idx = 220

    for t in range(220, n - 2):
        if t < next_free_idx:
            continue
        hr = int(hours[t])
        if hr < 7 or hr > 19:
            continue
        a14 = float(atr14[t])
        if not (
            np.isfinite(a14) and a14 > 0.0
            and np.isfinite(h1_e20[t]) and np.isfinite(h1_e50[t]) and np.isfinite(h1_adx[t])
            and np.isfinite(rsi14[t - 1])
        ):
            continue
        if float(h1_adx[t]) < 20.0:
            continue

        o, h, l, c = float(opens[t]), float(highs[t]), float(lows[t]), float(closes[t])
        e20, e50 = float(ema20[t]), float(ema50[t])
        prev_rsi = float(rsi14[t - 1])

        direction = 0
        raw_sl = 0.0
        if (
            float(h1_e20[t]) > float(h1_e50[t])
            and e20 > e50
            and min(l, float(lows[t - 1])) <= e20
            and l >= e50 - 0.5 * a14
            and prev_rsi <= 50.0
            and c > o
            and c > e20
            and c > float(highs[t - 1])
        ):
            direction = 1
            raw_sl = (c - min(l, float(lows[t - 1]))) + 0.25 * a14
        elif (
            float(h1_e20[t]) < float(h1_e50[t])
            and e20 < e50
            and max(h, float(highs[t - 1])) >= e20
            and h <= e50 + 0.5 * a14
            and prev_rsi >= 50.0
            and c < o
            and c < e20
            and c < float(lows[t - 1])
        ):
            direction = -1
            raw_sl = (max(h, float(highs[t - 1])) - c) + 0.25 * a14

        if direction == 0:
            continue

        sl_dist = float(np.clip(raw_sl, 1.5 * a14, 2.5 * a14))
        tr = _simulate_position(
            arr=arr,
            strategy=name,
            direction=direction,
            entry_idx=t + 1,
            sl_dist=sl_dist,
            tp_r=tp_r,
            trail_atr_mult=trail_atr_mult,
            trail_start_r=1.0,
            be_trigger_r=None,
            eod_flat_hour_min=None,
            max_hold_bars=128,
            total_cost_px=total_cost_px,
        )
        trades.append(tr)
        next_free_idx = tr.exit_idx + 1

    return trades


def run_s5_stop_hunt_reversal(
    arr: dict[str, np.ndarray],
    *,
    total_cost_px: float = 0.40,
    tp_r: float = 2.0,
    name: str = "S5_StopHuntReversal",
) -> list[CoreTrade]:
    """Strategy 5: Pure OHLC 20-Bar High/Low Sweep & Snap-Back Reversal (ZERO candlestick library)."""
    opens = arr["open"]
    highs = arr["high"]
    lows = arr["low"]
    closes = arr["close"]
    atr14 = arr["atr14"]
    hh20 = arr["hh20_prev"]
    ll20 = arr["ll20_prev"]
    h1_adx = arr["h1_adx14"]
    hours = arr["hour"]
    n = len(closes)

    trades: list[CoreTrade] = []
    next_free_idx = 220

    for t in range(220, n - 2):
        if t < next_free_idx:
            continue
        hr = int(hours[t])
        if hr < 7 or hr > 20:
            continue
        a14 = float(atr14[t])
        if not (
            np.isfinite(a14) and a14 > 0.0
            and np.isfinite(hh20[t]) and np.isfinite(ll20[t])
            and np.isfinite(h1_adx[t])
        ):
            continue
        # Avoid fading extreme parabolic H1 runaway moves
        if float(h1_adx[t]) >= 35.0:
            continue

        o, h, l, c = float(opens[t]), float(highs[t]), float(lows[t]), float(closes[t])
        direction = 0
        raw_sl = 0.0
        # Pure High/Low/Close sweep rules: pierce 20-bar extreme and close strictly back inside
        if l < float(ll20[t]) and c > float(ll20[t]) and c > o:
            direction = 1
            raw_sl = (c - l) + 0.35 * a14
        elif h > float(hh20[t]) and c < float(hh20[t]) and c < o:
            direction = -1
            raw_sl = (h - c) + 0.35 * a14

        if direction == 0:
            continue

        sl_dist = float(np.clip(raw_sl, 1.25 * a14, 2.25 * a14))
        tr = _simulate_position(
            arr=arr,
            strategy=name,
            direction=direction,
            entry_idx=t + 1,
            sl_dist=sl_dist,
            tp_r=tp_r,
            trail_atr_mult=None,
            trail_start_r=1.0,
            be_trigger_r=None,
            eod_flat_hour_min=None,
            max_hold_bars=96,
            total_cost_px=total_cost_px,
        )
        trades.append(tr)
        next_free_idx = tr.exit_idx + 1

    return trades


def run_s6_squeeze_breakout(
    arr: dict[str, np.ndarray],
    *,
    total_cost_px: float = 0.40,
    tp_r: float | None = None,
    trail_atr_mult: float | None = 2.5,
    name: str = "S6_SqueezeBreakout",
) -> list[CoreTrade]:
    """Strategy 6: Volatility Compression (ATR + BB Width Squeeze) Breakout with H1 Trend."""
    closes = arr["close"]
    atr14 = arr["atr14"]
    atr50 = arr["atr50"]
    sma20 = arr["sma20"]
    std20 = arr["std20"]
    std20_ma50 = arr["std20_ma50"]
    h1_e20 = arr["h1_ema20"]
    h1_e50 = arr["h1_ema50"]
    hours = arr["hour"]
    n = len(closes)

    trades: list[CoreTrade] = []
    next_free_idx = 220

    for t in range(220, n - 2):
        if t < next_free_idx:
            continue
        hr = int(hours[t])
        if hr < 7 or hr > 20:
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

        # Prior bar must be in genuine volatility compression (squeeze)
        if (a14_p / a50_p) > 0.85 or s20_p >= s20_ma_p:
            continue

        c = float(closes[t])
        direction = 0
        if c > (m20 + 2.0 * s20) and float(h1_e20[t]) > float(h1_e50[t]):
            direction = 1
        elif c < (m20 - 2.0 * s20) and float(h1_e20[t]) < float(h1_e50[t]):
            direction = -1

        if direction == 0:
            continue

        sl_dist = 2.0 * a14
        tr = _simulate_position(
            arr=arr,
            strategy=name,
            direction=direction,
            entry_idx=t + 1,
            sl_dist=sl_dist,
            tp_r=tp_r,
            trail_atr_mult=trail_atr_mult,
            trail_start_r=1.0,
            be_trigger_r=None,
            eod_flat_hour_min=None,
            max_hold_bars=192,
            total_cost_px=total_cost_px,
        )
        trades.append(tr)
        next_free_idx = tr.exit_idx + 1

    return trades


def summarize_core_trades(name: str, trades: list[CoreTrade]) -> CoreStrategyStats:
    n = len(trades)
    if n == 0:
        return CoreStrategyStats(name, 0, 0, 0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0, 0.0, 0, 0.0)

    r_arr = np.array([t.r_multiple for t in trades], dtype=np.float64)
    wins_arr = r_arr[r_arr > 0.0]
    loss_arr = r_arr[r_arr <= 0.0]
    gw = float(np.sum(wins_arr)) if len(wins_arr) else 0.0
    gl = float(np.abs(np.sum(loss_arr))) if len(loss_arr) else 0.0
    pf = (gw / gl) if gl > 1e-9 else (99.99 if gw > 0 else 0.0)

    cum = np.cumsum(r_arr)
    peaks = np.maximum.accumulate(np.insert(cum, 0, 0.0))[1:]
    max_dd = float(np.max(peaks - cum))

    def _dir_pf(d: int) -> tuple[int, float]:
        sub = np.array([t.r_multiple for t in trades if t.direction == d], dtype=np.float64)
        if len(sub) == 0:
            return 0, 0.0
        w = float(np.sum(sub[sub > 0.0]))
        l = float(np.abs(np.sum(sub[sub <= 0.0])))
        return int(len(sub)), round((w / l) if l > 1e-9 else (99.99 if w > 0 else 0.0), 3)

    b_n, b_pf = _dir_pf(1)
    s_n, s_pf = _dir_pf(-1)

    return CoreStrategyStats(
        name=name,
        trades=n,
        wins=int(len(wins_arr)),
        losses=int(len(loss_arr)),
        win_rate_pct=round(len(wins_arr) / n * 100.0, 2),
        avg_win_r=round(float(np.mean(wins_arr)) if len(wins_arr) else 0.0, 3),
        avg_loss_r=round(float(np.mean(loss_arr)) if len(loss_arr) else 0.0, 3),
        expectancy_r=round(float(np.mean(r_arr)), 4),
        profit_factor=round(pf, 3),
        total_r=round(float(np.sum(r_arr)), 2),
        max_dd_r=round(max_dd, 2),
        buy_trades=b_n,
        buy_pf=b_pf,
        sell_trades=s_n,
        sell_pf=s_pf,
    )
