"""Zero-Lookahead + Purged Walk-Forward Research on Exness USTECm (Nasdaq 100) M5.

Strict Institutional Quant Rules:
- Strictly closed-bar indicators (shift >= 1), entry at next-bar Open (opens[t+1])
- Exact per-bar Exness MT5 historical spread + extra slippage (Normal +0.5 pt / Harsh +1.5 pt)
- Conservative intrabar SL-before-TP execution + Daily -2.0R kill switch (Zero Martingale)
- Chronological Train (65%) -> 7-day Purged Embargo -> Locked One-Shot OOS (~33%)
- 4-Gate Verdict: PF(Norm) >= 1.20, Max DD <= 20R, Tr/Yr >= 80, Both BUY & SELL PF >= 1.00
- 3,000-run Bootstrap Monte Carlo @ 1.0% Risk/Trade
"""

from __future__ import annotations

from dataclasses import dataclass
from datetime import datetime, timezone
from pathlib import Path

import MetaTrader5 as mt5
import numpy as np
import pandas as pd

ROOT = Path(__file__).resolve().parent
REPORT_PATH = ROOT / "reports" / "ustec_m5_research.md"


def _ema(arr: np.ndarray, span: int) -> np.ndarray:
    return pd.Series(arr).ewm(span=span, adjust=False).mean().to_numpy(dtype=np.float64)


def _atr(high: np.ndarray, low: np.ndarray, close: np.ndarray, period: int = 14) -> np.ndarray:
    prev_c = np.roll(close, 1)
    prev_c[0] = close[0]
    tr = np.maximum(high - low, np.maximum(np.abs(high - prev_c), np.abs(low - prev_c)))
    return pd.Series(tr).ewm(alpha=1.0 / period, adjust=False).mean().to_numpy(dtype=np.float64)


def _rsi(close: np.ndarray, period: int = 14) -> np.ndarray:
    delta = np.diff(close, prepend=close[0])
    gain = np.where(delta > 0, delta, 0.0)
    loss = np.where(delta < 0, -delta, 0.0)
    ag = pd.Series(gain).ewm(alpha=1.0 / period, adjust=False).mean().to_numpy(dtype=np.float64)
    al = pd.Series(loss).ewm(alpha=1.0 / period, adjust=False).mean().to_numpy(dtype=np.float64)
    rs = ag / np.maximum(al, 1e-12)
    return 100.0 - (100.0 / (1.0 + rs))


def _adx(high: np.ndarray, low: np.ndarray, close: np.ndarray, period: int = 14) -> np.ndarray:
    up = np.diff(high, prepend=high[0])
    dn = -np.diff(low, prepend=low[0])
    pdm = np.where((up > dn) & (up > 0), up, 0.0)
    mdm = np.where((dn > up) & (dn > 0), dn, 0.0)
    atr = _atr(high, low, close, period)
    pdi = 100.0 * pd.Series(pdm).ewm(alpha=1.0 / period, adjust=False).mean().to_numpy(dtype=np.float64) / np.maximum(atr, 1e-12)
    mdi = 100.0 * pd.Series(mdm).ewm(alpha=1.0 / period, adjust=False).mean().to_numpy(dtype=np.float64) / np.maximum(atr, 1e-12)
    dx = 100.0 * np.abs(pdi - mdi) / np.maximum(pdi + mdi, 1e-12)
    return pd.Series(dx).ewm(alpha=1.0 / period, adjust=False).mean().to_numpy(dtype=np.float64)


def _resample_causal(m5: pd.DataFrame, rule: str) -> pd.DataFrame:
    df = m5.copy()
    df["dt"] = pd.to_datetime(df["time"], unit="s", utc=True)
    df = df.set_index("dt")
    agg = df.resample(rule, label="left", closed="left").agg(
        {"open": "first", "high": "max", "low": "min", "close": "last"}
    ).dropna()
    agg["close_time"] = (agg.index + pd.Timedelta(rule)).astype("datetime64[s, UTC]").astype("int64")
    return agg.reset_index(drop=True)


def _align_htf_closed(m5_close_times: np.ndarray, htf_close_times: np.ndarray, htf_vals: np.ndarray) -> np.ndarray:
    idx = np.searchsorted(htf_close_times, m5_close_times, side="right") - 1
    out = np.full(len(m5_close_times), np.nan, dtype=np.float64)
    valid = idx >= 0
    out[valid] = htf_vals[idx[valid]]
    return out


@dataclass
class BacktestStats:
    name: str
    trades: int
    tr_per_yr: float
    win_rate: float
    expectancy_r: float
    pf: float
    total_r: float
    max_dd_r: float
    buy_n: int
    buy_pf: float
    sell_n: int
    sell_pf: float
    r_list: np.ndarray


def _calc_pf(rs: np.ndarray) -> float:
    if len(rs) == 0:
        return 0.0
    gp = float(np.sum(rs[rs > 0]))
    gl = float(-np.sum(rs[rs < 0]))
    if gl <= 1e-12:
        return 99.99 if gp > 0 else 0.0
    return gp / gl


def _summarize(name: str, r_list: list[float], sides: list[int], years: float) -> BacktestStats:
    rs = np.array(r_list, dtype=np.float64)
    sd = np.array(sides, dtype=np.int8)
    n = len(rs)
    if n == 0:
        return BacktestStats(name, 0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0, 0.0, 0, 0.0, rs)
    eq = np.cumsum(rs)
    peak = np.maximum.accumulate(np.concatenate(([0.0], eq)))[1:]
    dd = float(np.max(peak - eq)) if len(eq) else 0.0
    buys = rs[sd == 1]
    sells = rs[sd == -1]
    return BacktestStats(
        name=name,
        trades=n,
        tr_per_yr=n / max(years, 1e-4),
        win_rate=float(np.mean(rs > 0) * 100.0),
        expectancy_r=float(np.mean(rs)),
        pf=_calc_pf(rs),
        total_r=float(np.sum(rs)),
        max_dd_r=dd,
        buy_n=len(buys),
        buy_pf=_calc_pf(buys),
        sell_n=len(sells),
        sell_pf=_calc_pf(sells),
        r_list=rs,
    )


def simulate_variant(
    df: pd.DataFrame,
    feats: dict[str, np.ndarray],
    *,
    name: str,
    start_hour: int,
    end_hour: int,
    min_h1_adx: float,
    sl_h1_atr: float,
    trail_trigger_r: float,
    trail_m15_atr: float,
    fixed_tp_r: float,
    be_trigger_r: float,
    allow_break8: bool,
    extra_slip: float,
    max_hold_bars: int = 192,
) -> BacktestStats:
    times = df["time"].to_numpy(dtype=np.int64)
    opens = df["open"].to_numpy(dtype=np.float64)
    highs = df["high"].to_numpy(dtype=np.float64)
    lows = df["low"].to_numpy(dtype=np.float64)
    closes = df["close"].to_numpy(dtype=np.float64)
    spreads = df["spread_px"].to_numpy(dtype=np.float64)
    hours = feats["hour"]
    dows = feats["dow"]

    m5e20, m5e50, m5atr, m5rsi = feats["m5e20"], feats["m5e50"], feats["m5atr"], feats["m5rsi"]
    m15e20, m15e50, m15atr = feats["m15e20"], feats["m15e50"], feats["m15atr"]
    h1e20, h1e50, h1atr, h1adx, h1c = feats["h1e20"], feats["h1e50"], feats["h1atr"], feats["h1adx"], feats["h1c"]
    h4e20, h4e50, h4e100 = feats["h4e20"], feats["h4e50"], feats["h4e100"]

    r_list: list[float] = []
    sides: list[int] = []

    in_pos = False
    pos_dir = 0
    entry_px = 0.0
    sl_px = 0.0
    tp_px = 0.0
    sl_dist = 0.0
    peak_fav = 0.0
    be_locked = False
    entry_idx = 0

    day_key = -1
    day_r = 0.0

    n = len(df)
    for t in range(12, n - 1):
        dk = int(times[t] // 86400)
        if dk != day_key:
            day_key = dk
            day_r = 0.0

        # Manage open position on bar t (conservative SL-before-TP)
        if in_pos:
            sp_exit = spreads[t] + extra_slip
            closed_r: float | None = None

            if pos_dir == 1:
                if lows[t] <= sl_px:
                    closed_r = ((sl_px - extra_slip) - entry_px) / sl_dist
                elif fixed_tp_r > 0 and highs[t] >= tp_px:
                    closed_r = (tp_px - entry_px) / sl_dist
                else:
                    fav = highs[t] - entry_px
                    if fav > peak_fav:
                        peak_fav = fav
                    r_pk = peak_fav / sl_dist
                    if be_trigger_r > 0 and not be_locked and r_pk >= be_trigger_r:
                        be_px = entry_px + 0.05 * sl_dist
                        if be_px > sl_px:
                            sl_px = be_px
                        be_locked = True
                    if trail_m15_atr > 0 and r_pk >= trail_trigger_r and np.isfinite(m15atr[t]):
                        tr_px = closes[t] - trail_m15_atr * m15atr[t]
                        if tr_px > sl_px and tr_px < closes[t]:
                            sl_px = tr_px
                    if (t - entry_idx) >= max_hold_bars:
                        closed_r = ((closes[t] - extra_slip) - entry_px) / sl_dist
            else:
                if highs[t] + spreads[t] >= sl_px:
                    closed_r = (entry_px - (sl_px + extra_slip)) / sl_dist
                elif fixed_tp_r > 0 and lows[t] + spreads[t] <= tp_px:
                    closed_r = (entry_px - tp_px) / sl_dist
                else:
                    fav = entry_px - (lows[t] + spreads[t])
                    if fav > peak_fav:
                        peak_fav = fav
                    r_pk = peak_fav / sl_dist
                    if be_trigger_r > 0 and not be_locked and r_pk >= be_trigger_r:
                        be_px = entry_px - 0.05 * sl_dist
                        if be_px < sl_px:
                            sl_px = be_px
                        be_locked = True
                    if trail_m15_atr > 0 and r_pk >= trail_trigger_r and np.isfinite(m15atr[t]):
                        tr_px = (closes[t] + sp_exit) + trail_m15_atr * m15atr[t]
                        if tr_px < sl_px and tr_px > closes[t] + sp_exit:
                            sl_px = tr_px
                    if (t - entry_idx) >= max_hold_bars:
                        closed_r = (entry_px - (closes[t] + sp_exit)) / sl_dist

            if closed_r is not None:
                r_list.append(float(closed_r))
                sides.append(pos_dir)
                day_r += float(closed_r)
                in_pos = False
            continue

        # Flat -> evaluate strictly closed bar t, enter at opens[t+1]
        if day_r <= -2.0:
            continue
        if dows[t] < 0 or dows[t] > 4:
            continue
        if not (start_hour <= hours[t] <= end_hour):
            continue
        if not (np.isfinite(h4e100[t]) and np.isfinite(h1adx[t]) and np.isfinite(m15atr[t]) and m15atr[t] > 0):
            continue
        if h1adx[t] < min_h1_adx or h1atr[t] <= 0 or m5atr[t] <= 0:
            continue
        if (spreads[t] / m15atr[t]) > 0.15:
            continue

        h1u = h1e20[t] > h1e50[t]
        h4u = h4e20[t] > h4e50[t] > h4e100[t]
        m15u = m15e20[t] > m15e50[t]
        h1d = h1e20[t] < h1e50[t]
        h4d = h4e20[t] < h4e50[t] < h4e100[t]
        m15d = m15e20[t] < m15e50[t]

        rng = max(highs[t] - lows[t], 1e-6)
        b_rat = abs(closes[t] - opens[t]) / rng
        c_pos_up = (closes[t] - lows[t]) / rng
        c_pos_dn = (highs[t] - closes[t]) / rng

        sig = 0
        if (
            h1u and h4u and m15u and m5e20[t] > m5e50[t]
            and min(lows[t], lows[t - 1]) <= m5e20[t]
            and lows[t] >= m5e50[t] - 0.5 * m5atr[t]
            and m5rsi[t - 1] <= 58.0
            and closes[t] > opens[t] and closes[t] > m5e20[t] and closes[t] > highs[t - 1]
            and (h1c[t] - h1e20[t]) <= 1.8 * h1atr[t]
        ):
            sig = 1
        elif (
            h1d and h4d and m15d and m5e20[t] < m5e50[t]
            and max(highs[t], highs[t - 1]) >= m5e20[t]
            and highs[t] <= m5e50[t] + 0.5 * m5atr[t]
            and m5rsi[t - 1] >= 42.0
            and closes[t] < opens[t] and closes[t] < m5e20[t] and closes[t] < lows[t - 1]
            and (h1e20[t] - h1c[t]) <= 1.8 * h1atr[t]
        ):
            sig = -1
        elif allow_break8:
            hh8 = float(np.max(highs[t - 8 : t]))
            ll8 = float(np.min(lows[t - 8 : t]))
            hh8p = float(np.max(highs[t - 9 : t - 1]))
            ll8p = float(np.min(lows[t - 9 : t - 1]))
            if h1u and h4u and m15u and m5e20[t] > m5e50[t] and closes[t] > hh8 and closes[t - 1] <= hh8p and c_pos_up >= 0.70 and b_rat >= 0.50:
                sig = 1
            elif h1d and h4d and m15d and m5e20[t] < m5e50[t] and closes[t] < ll8 and closes[t - 1] >= ll8p and c_pos_dn >= 0.70 and b_rat >= 0.50:
                sig = -1

        if sig != 0:
            sd_raw = max(15.0, sl_h1_atr * h1atr[t])
            sp_in = spreads[t + 1] + extra_slip
            if sig == 1:
                entry_px = opens[t + 1] + sp_in
                sl_px = entry_px - sd_raw
                tp_px = entry_px + (fixed_tp_r * sd_raw if fixed_tp_r > 0 else 8.0 * sd_raw)
            else:
                entry_px = opens[t + 1] - extra_slip
                sl_px = entry_px + sd_raw
                tp_px = entry_px - (fixed_tp_r * sd_raw if fixed_tp_r > 0 else 8.0 * sd_raw)
            sl_dist = sd_raw
            pos_dir = sig
            peak_fav = 0.0
            be_locked = False
            entry_idx = t + 1
            in_pos = True

    years = max((times[-1] - times[0]) / (365.25 * 86400.0), 1e-4)
    return _summarize(name, r_list, sides, years)


def _build_features(df: pd.DataFrame) -> dict[str, np.ndarray]:
    times = df["time"].to_numpy(dtype=np.int64)
    m5_close_times = times + 300
    dt = pd.to_datetime(times, unit="s", utc=True)

    m15 = _resample_causal(df, "15min")
    h1 = _resample_causal(df, "1h")
    h4 = _resample_causal(df, "4h")

    m15_e20 = _ema(m15["close"].to_numpy(), 20)
    m15_e50 = _ema(m15["close"].to_numpy(), 50)
    m15_atr = _atr(m15["high"].to_numpy(), m15["low"].to_numpy(), m15["close"].to_numpy(), 14)

    h1_c = h1["close"].to_numpy()
    h1_e20 = _ema(h1_c, 20)
    h1_e50 = _ema(h1_c, 50)
    h1_atr = _atr(h1["high"].to_numpy(), h1["low"].to_numpy(), h1_c, 14)
    h1_adx = _adx(h1["high"].to_numpy(), h1["low"].to_numpy(), h1_c, 14)

    h4_c = h4["close"].to_numpy()
    h4_e20 = _ema(h4_c, 20)
    h4_e50 = _ema(h4_c, 50)
    h4_e100 = _ema(h4_c, 100)

    return {
        "hour": dt.hour.to_numpy(dtype=np.int32),
        "dow": dt.day_of_week.to_numpy(dtype=np.int32),
        "m5e20": _ema(df["close"].to_numpy(), 20),
        "m5e50": _ema(df["close"].to_numpy(), 50),
        "m5atr": _atr(df["high"].to_numpy(), df["low"].to_numpy(), df["close"].to_numpy(), 14),
        "m5rsi": _rsi(df["close"].to_numpy(), 14),
        "m15e20": _align_htf_closed(m5_close_times, m15["close_time"].to_numpy(), m15_e20),
        "m15e50": _align_htf_closed(m5_close_times, m15["close_time"].to_numpy(), m15_e50),
        "m15atr": _align_htf_closed(m5_close_times, m15["close_time"].to_numpy(), m15_atr),
        "h1e20": _align_htf_closed(m5_close_times, h1["close_time"].to_numpy(), h1_e20),
        "h1e50": _align_htf_closed(m5_close_times, h1["close_time"].to_numpy(), h1_e50),
        "h1atr": _align_htf_closed(m5_close_times, h1["close_time"].to_numpy(), h1_atr),
        "h1adx": _align_htf_closed(m5_close_times, h1["close_time"].to_numpy(), h1_adx),
        "h1c": _align_htf_closed(m5_close_times, h1["close_time"].to_numpy(), h1_c),
        "h4e20": _align_htf_closed(m5_close_times, h4["close_time"].to_numpy(), h4_e20),
        "h4e50": _align_htf_closed(m5_close_times, h4["close_time"].to_numpy(), h4_e50),
        "h4e100": _align_htf_closed(m5_close_times, h4["close_time"].to_numpy(), h4_e100),
    }


def _bootstrap_mc(rs: np.ndarray, runs: int = 3000, risk_pct: float = 0.01) -> tuple[float, float, float, float]:
    if len(rs) < 5:
        return 0.0, 0.0, 0.0, 0.0
    rng = np.random.default_rng(42)
    idx = rng.integers(0, len(rs), size=(runs, len(rs)))
    samples = rs[idx]
    eq = np.cumprod(1.0 + samples * risk_pct, axis=1)
    finals = (eq[:, -1] - 1.0) * 100.0
    peaks = np.maximum.accumulate(np.concatenate([np.ones((runs, 1)), eq], axis=1), axis=1)[:, 1:]
    mdds = np.max((peaks - eq) / np.maximum(peaks, 1e-12), axis=1) * 100.0
    return (
        float(np.mean(finals > 0) * 100.0),
        float(np.median(finals)),
        float(np.median(mdds)),
        float(np.percentile(mdds, 95)),
    )


def main() -> None:
    assert mt5.initialize(), f"MT5 init failed: {mt5.last_error()}"
    try:
        sym = "USTECm"
        mt5.symbol_select(sym, True)
        info = mt5.symbol_info(sym)
        rates = mt5.copy_rates_from_pos(sym, mt5.TIMEFRAME_M5, 1, 50000)
        assert rates is not None and len(rates) > 5000, "Insufficient USTECm M5 bars"
        df = pd.DataFrame(rates)[["time", "open", "high", "low", "close", "spread"]].copy()
        df["spread_px"] = df["spread"].astype(np.float64) * float(info.point)
    finally:
        mt5.shutdown()

    # Chronological 65% Train -> 7-day Purged Embargo -> ~33% Locked OOS
    t_arr = df["time"].to_numpy(dtype=np.int64)
    cut_idx = int(len(df) * 0.65)
    train_end_t = int(t_arr[cut_idx])
    oos_start_t = train_end_t + 7 * 86400

    train_df = df[df["time"] <= train_end_t].reset_index(drop=True)
    oos_df = df[df["time"] >= oos_start_t].reset_index(drop=True)

    train_feats = _build_features(train_df)
    oos_feats = _build_features(oos_df)

    variants = [
        ("U1: Turbo Pullback (13-20 UTC | 1.2H1 SL | 3.0M15 Trail)", dict(start_hour=13, end_hour=20, min_h1_adx=18.0, sl_h1_atr=1.2, trail_trigger_r=1.0, trail_m15_atr=3.0, fixed_tp_r=0.0, be_trigger_r=0.0, allow_break8=False)),
        ("U2: Turbo Pullback (13-20 UTC | 1.2H1 SL | 2.0M15 Trail)", dict(start_hour=13, end_hour=20, min_h1_adx=18.0, sl_h1_atr=1.2, trail_trigger_r=1.0, trail_m15_atr=2.0, fixed_tp_r=0.0, be_trigger_r=0.0, allow_break8=False)),
        ("U3: Turbo Pullback (13-20 UTC | Fixed 2.0R + BE +1.0R)", dict(start_hour=13, end_hour=20, min_h1_adx=18.0, sl_h1_atr=1.2, trail_trigger_r=99.0, trail_m15_atr=0.0, fixed_tp_r=2.0, be_trigger_r=1.0, allow_break8=False)),
        ("U4: Turbo Rapid +Brk8 (12-20 UTC | 1.2H1 SL | 3.0M15 Trail)", dict(start_hour=12, end_hour=20, min_h1_adx=18.0, sl_h1_atr=1.2, trail_trigger_r=1.0, trail_m15_atr=3.0, fixed_tp_r=0.0, be_trigger_r=0.0, allow_break8=True)),
        ("U5: Full London+NY (07-20 UTC | 1.2H1 SL | 3.0M15 Trail)", dict(start_hour=7, end_hour=20, min_h1_adx=18.0, sl_h1_atr=1.2, trail_trigger_r=1.0, trail_m15_atr=3.0, fixed_tp_r=0.0, be_trigger_r=0.0, allow_break8=False)),
    ]

    d0 = datetime.fromtimestamp(int(train_df["time"].iloc[0]), tz=timezone.utc).strftime("%Y-%m-%d")
    d1 = datetime.fromtimestamp(int(train_df["time"].iloc[-1]), tz=timezone.utc).strftime("%Y-%m-%d")
    o0 = datetime.fromtimestamp(int(oos_df["time"].iloc[0]), tz=timezone.utc).strftime("%Y-%m-%d")
    o1 = datetime.fromtimestamp(int(oos_df["time"].iloc[-1]), tz=timezone.utc).strftime("%Y-%m-%d")

    lines = [
        f"# USTECm (Nasdaq 100) M5 Zero-Lookahead + Purged Walk-Forward Research ({datetime.now().strftime('%Y-%m-%d %H:%M')})",
        "",
        f"- **Data:** Exness MT5 `USTECm` `{len(df):,}` M5 bars | Median Spread `{df['spread_px'].median():.2f} pt` | P90 Spread `{df['spread_px'].quantile(0.90):.2f} pt`",
        f"- **Train Window:** `{d0}` .. `{d1}` (`{len(train_df):,}` bars) -> **7-Day Purged Embargo** -> **OOS Window:** `{o0}` .. `{o1}` (`{len(oos_df):,}` bars)",
        "- **Execution:** Next-bar Open (`opens[t+1]`), Exact Per-Bar Exness Spread + `0.5 pt` Normal / `1.5 pt` Harsh extra slippage, SL-before-TP, Daily `-2R` Kill Switch, Zero Martingale",
        "- **4-Gate Verdict:** `PF(Norm) >= 1.20` AND `Max DD <= 20R` AND `Tr/Yr >= 80` AND `Both BUY & SELL PF >= 1.00`",
        "",
        "## 1. Train Scorecard (Strict Zero-Lookahead)",
        "| Variant | Trades | Tr/Yr | WR % | Exp (R) | PF (Norm) | PF (Harsh) | Total R | Max DD | BUY (n/PF) | SELL (n/PF) | Train Gate |",
        "| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | --- |",
    ]

    train_results = []
    for name, kw in variants:
        st_n = simulate_variant(train_df, train_feats, name=name, extra_slip=0.5, **kw)
        st_h = simulate_variant(train_df, train_feats, name=name, extra_slip=1.5, **kw)
        passed = (st_n.pf >= 1.20 and st_n.max_dd_r <= 20.0 and st_n.tr_per_yr >= 80.0 and st_n.buy_pf >= 1.00 and st_n.sell_pf >= 1.00)
        verdict = "PASS" if passed else "FAIL"
        train_results.append((name, kw, st_n, st_h, verdict))
        lines.append(
            f"| {name} | {st_n.trades} | {st_n.tr_per_yr:.0f} | {st_n.win_rate:.1f}% | {st_n.expectancy_r:+.3f}R | "
            f"**{st_n.pf:.3f}** | {st_h.pf:.3f} | {st_n.total_r:+.1f}R | {st_n.max_dd_r:.1f}R | "
            f"{st_n.buy_n}/{st_n.buy_pf:.2f} | {st_n.sell_n}/{st_n.sell_pf:.2f} | **{verdict}** |"
        )

    lines += [
        "",
        "## 2. Locked One-Shot OOS Validation (Post 7-Day Embargo)",
        "| Variant | Trades | Tr/Yr | WR % | Exp (R) | **OOS PF (Norm)** | OOS PF (Harsh) | Total R | Max DD | BUY (n/PF) | SELL (n/PF) | MC Prob(+) | MC 95% DD |",
        "| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: |",
    ]

    for name, kw, _, _, _ in train_results:
        os_n = simulate_variant(oos_df, oos_feats, name=name, extra_slip=0.5, **kw)
        os_h = simulate_variant(oos_df, oos_feats, name=name, extra_slip=1.5, **kw)
        p_prof, med_ret, med_dd, p95_dd = _bootstrap_mc(os_n.r_list)
        lines.append(
            f"| {name} | {os_n.trades} | {os_n.tr_per_yr:.0f} | {os_n.win_rate:.1f}% | {os_n.expectancy_r:+.3f}R | "
            f"**{os_n.pf:.3f}** | {os_h.pf:.3f} | {os_n.total_r:+.1f}R | {os_n.max_dd_r:.1f}R | "
            f"{os_n.buy_n}/{os_n.buy_pf:.2f} | {os_n.sell_n}/{os_n.sell_pf:.2f} | {p_prof:.1f}% | {p95_dd:.1f}% |"
        )

    REPORT_PATH.parent.mkdir(parents=True, exist_ok=True)
    REPORT_PATH.write_text("\n".join(lines) + "\n", encoding="utf-8")
    print("\n".join(lines))


if __name__ == "__main__":
    main()
