"""Purged Rolling Walk-Forward, Monte Carlo Stress Test, Step-Lock A/B, and Gemini Verdict A/B."""

from __future__ import annotations

from dataclasses import dataclass
from datetime import datetime, timezone
import csv
import math
from pathlib import Path
from typing import Any

import numpy as np
import pandas as pd

try:
    import lightgbm as lgb
except Exception:  # pragma: no cover
    lgb = None

from src.data.market_feed import MarketDataFeed
from src.data.symbols import get_symbol_spec
from src.ml.indicators import mt5_adx, mt5_atr, mt5_ema, mt5_macd, mt5_rsi
from src.ml.mt5_ea_trainer import (
    EA_FEATURE_NAMES,
    HTF2_STR_MAP,
    HTF_STR_MAP,
    PAT_GROUP_MAP,
    TF_SECONDS,
    _compute_htf_lookup,
    _fetch_mt5_or_feed,
    _get_live_mt5_spread,
    _htf_bias_from_ema,
    compute_mt5_sr_context,
)
from src.patterns.candlestick import detect_candlestick_patterns
from src.patterns.chart_patterns import detect_chart_patterns
from src.patterns.pivots import Pivot, detect_support_resistance


@dataclass(frozen=True)
class ExitModeMetrics:
    mode: str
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


@dataclass(frozen=True)
class WalkForwardFold:
    fold_idx: int
    train_start: str
    train_end: str
    test_start: str
    test_end: str
    embargo_dropped: int
    train_samples: int
    threshold: float
    test_trades: int
    win_rate_pct: float
    profit_factor: float
    expectancy_r: float
    total_r: float


@dataclass(frozen=True)
class MonteCarloResult:
    n_runs: int
    trades: int
    risk_pct: float
    slippage_range_r: tuple[float, float]
    drop_win_pct: float
    prob_profit_pct: float
    median_return_pct: float
    p05_return_pct: float
    median_max_dd_pct: float
    p90_max_dd_pct: float
    p95_max_dd_pct: float
    p99_max_dd_pct: float


def simulate_exit_modes_detailed_on_bars(
    *,
    direction: int,
    entry: float,
    sl_dist: float,
    tp_r: float,
    spread: float,
    highs: np.ndarray,
    lows: np.ndarray,
    closes: np.ndarray,
    atr14: np.ndarray,
    start_idx: int,
    horizon: int = 48,
) -> dict[str, tuple[float, int]]:
    """Simulate Baseline, Simple BE, and 5-Step Lock returning (r_outcome, exit_bar_idx) per mode.

    Strictly conservative intrabar ordering: if a bar touches current SL and TP/milestone in the
    same candle, SL is evaluated BEFORE advancing SL or hitting TP.
    """
    n = len(closes)
    end_idx = min(n - 1, start_idx + horizon)
    if end_idx <= start_idx or sl_dist <= 0.0:
        return {
            "baseline": (0.0, start_idx),
            "simple_be": (0.0, start_idx),
            "step_lock_5": (0.0, start_idx),
        }

    fill = entry + 0.5 * spread if direction > 0 else entry - 0.5 * spread
    tp_dist = tp_r * sl_dist
    tp_px = fill + tp_dist if direction > 0 else fill - tp_dist

    def _run(mode: str) -> tuple[float, int]:
        cur_sl = fill - sl_dist if direction > 0 else fill + sl_dist
        for j in range(start_idx + 1, end_idx + 1):
            hi = float(highs[j])
            lo = float(lows[j])
            atr_j = max(float(atr14[j]), 1e-9)

            # 1. Conservative stop check first
            if direction > 0:
                if lo <= cur_sl:
                    return round((cur_sl - fill) / sl_dist, 4), j
                if hi >= tp_px:
                    return round(tp_r, 4), j
                fav_move = hi - fill
            else:
                if hi >= cur_sl:
                    return round((fill - cur_sl) / sl_dist, 4), j
                if lo <= tp_px:
                    return round(tp_r, 4), j
                fav_move = fill - lo

            r_peak = fav_move / sl_dist
            eps = 1e-9
            if mode == "baseline":
                continue

            if mode == "simple_be":
                if r_peak >= 1.00 - eps:
                    be_sl = fill + 0.05 * sl_dist if direction > 0 else fill - 0.05 * sl_dist
                    cur_sl = max(cur_sl, be_sl) if direction > 0 else min(cur_sl, be_sl)
                continue

            # 5-Step Profit-Trap SL Ladder matching AuraQuant v5.14/v5.15/v5.16/v5.17
            cands: list[float] = []
            if r_peak >= 0.55 - eps:
                cands.append(fill - 0.45 * sl_dist if direction > 0 else fill + 0.45 * sl_dist)
            if r_peak >= 0.75 - eps:
                cands.append(fill + 0.08 * sl_dist if direction > 0 else fill - 0.08 * sl_dist)
            if r_peak >= 0.90 - eps:
                cands.append(fill + 0.50 * sl_dist if direction > 0 else fill - 0.50 * sl_dist)
            if r_peak >= 1.05 - eps or (tp_dist > 0.0 and fav_move >= 0.85 * tp_dist - eps and r_peak >= 0.75 - eps):
                lock_dist = max(0.65 * sl_dist, 0.65 * fav_move)
                cands.append(fill + lock_dist if direction > 0 else fill - lock_dist)
            if r_peak >= 1.10 - eps:
                # Use bar close for causal trailing update at bar end
                c_px = float(closes[j])
                trail_sl = c_px - 0.75 * atr_j if direction > 0 else c_px + 0.75 * atr_j
                if (direction > 0 and trail_sl < c_px) or (direction < 0 and trail_sl > c_px):
                    cands.append(trail_sl)

            for cand in cands:
                if direction > 0:
                    if cand > cur_sl and cand < float(closes[j]):
                        cur_sl = cand
                else:
                    if cand < cur_sl and cand > float(closes[j]):
                        cur_sl = cand

        final_r = ((float(closes[end_idx]) - fill) if direction > 0 else (fill - float(closes[end_idx]))) / sl_dist
        return round(float(final_r), 4), end_idx

    return {
        "baseline": _run("baseline"),
        "simple_be": _run("simple_be"),
        "step_lock_5": _run("step_lock_5"),
    }


def simulate_exit_modes_on_bars(
    *,
    direction: int,
    entry: float,
    sl_dist: float,
    tp_r: float,
    spread: float,
    highs: np.ndarray,
    lows: np.ndarray,
    closes: np.ndarray,
    atr14: np.ndarray,
    start_idx: int,
    horizon: int = 48,
) -> dict[str, float]:
    """Simulate Baseline, Simple BE (1.0R), and 5-Step Lock on identical OHLC bars."""
    detailed = simulate_exit_modes_detailed_on_bars(
        direction=direction,
        entry=entry,
        sl_dist=sl_dist,
        tp_r=tp_r,
        spread=spread,
        highs=highs,
        lows=lows,
        closes=closes,
        atr14=atr14,
        start_idx=start_idx,
        horizon=horizon,
    )
    return {k: v[0] for k, v in detailed.items()}


def extract_validation_frame_from_df(
    symbol: str,
    tf_str: str,
    df: pd.DataFrame,
    *,
    htf_df: pd.DataFrame | None = None,
    htf2_df: pd.DataFrame | None = None,
    d1_df: pd.DataFrame | None = None,
    spread_override: float | None = None,
    tp_r: float = 1.50,
    horizon: int = 48,
) -> pd.DataFrame:
    """Extract causal 39-feature rows + timestamps + 3-mode R-outcomes for Walk-Forward & A/B."""
    n = len(df)
    if n < 260:
        return pd.DataFrame()

    spec = get_symbol_spec(symbol)
    spread = float(spread_override) if spread_override is not None else (spec.typical_spread_points * spec.point)

    opens = df["open"].to_numpy(dtype=np.float64)
    highs = df["high"].to_numpy(dtype=np.float64)
    lows = df["low"].to_numpy(dtype=np.float64)
    closes = df["close"].to_numpy(dtype=np.float64)
    vols = df["volume"].to_numpy(dtype=np.float64)
    times = df["time"].to_numpy(dtype=np.int64)

    c_s, h_s, l_s = pd.Series(closes), pd.Series(highs), pd.Series(lows)
    atr14 = mt5_atr(highs, lows, closes, 14)
    atr50 = mt5_atr(highs, lows, closes, 50)
    e20 = mt5_ema(closes, 20)
    e50 = mt5_ema(closes, 50)
    e200 = mt5_ema(closes, 200)
    rsi14 = mt5_rsi(closes, 14)
    _, _, mh_arr = mt5_macd(closes, 12, 26, 9)
    adx_arr, pdi_arr, mdi_arr = mt5_adx(highs, lows, closes, 14)

    sma20 = c_s.rolling(20).mean().to_numpy(dtype=np.float64)
    std20 = c_s.rolling(20).std().to_numpy(dtype=np.float64)
    hh20 = h_s.rolling(20).max().shift(1).to_numpy(dtype=np.float64)
    ll20 = l_s.rolling(20).min().shift(1).to_numpy(dtype=np.float64)

    tf_up = tf_str.upper()
    htf1_sec = TF_SECONDS.get(HTF_STR_MAP.get(tf_up, "H1"), 3600)
    htf2_sec = TF_SECONDS.get(HTF2_STR_MAP.get(tf_up, "H4"), 14400)
    ht1_times, ht1_e20, ht1_e50, ht1_adx, ht1_slope = _compute_htf_lookup(htf_df, htf1_sec)
    ht2_times, ht2_e20, ht2_e50, ht2_adx, ht2_slope = (
        _compute_htf_lookup(htf2_df, htf2_sec) if htf2_df is not None else (ht1_times, ht1_e20, ht1_e50, ht1_adx, ht1_slope)
    )
    d1_times, d1_e20, d1_e50, d1_adx_arr, d1_slope_arr = (
        _compute_htf_lookup(d1_df, 86400) if d1_df is not None else (ht2_times, ht2_e20, ht2_e50, ht2_adx, ht2_slope)
    )

    left, right = 3, 2
    raw_high = np.zeros(n, dtype=bool)
    raw_low = np.zeros(n, dtype=bool)
    for i in range(left, n - right):
        wh = highs[i - left : i + right + 1]
        wl = lows[i - left : i + right + 1]
        if highs[i] >= np.max(wh) and highs[i] > np.min(wh) and highs[i] > highs[i - 1] and highs[i] >= highs[i + 1]:
            raw_high[i] = True
        elif lows[i] <= np.min(wl) and lows[i] < np.max(wl) and lows[i] < lows[i - 1] and lows[i] <= lows[i + 1]:
            raw_low[i] = True

    causal_pivots: list[Pivot] = []
    out_rows: list[dict[str, Any]] = []
    last_pat_key = ""

    for t in range(25, n - horizon - 1):
        src_idx = t - right
        if src_idx >= left:
            np_piv: Pivot | None = None
            if raw_high[src_idx]:
                np_piv = Pivot(idx=src_idx, confirm_idx=t, time=int(times[src_idx]), price=float(highs[src_idx]), kind="H")
            elif raw_low[src_idx]:
                np_piv = Pivot(idx=src_idx, confirm_idx=t, time=int(times[src_idx]), price=float(lows[src_idx]), kind="L")
            if np_piv is not None:
                if not causal_pivots or causal_pivots[-1].kind != np_piv.kind:
                    causal_pivots.append(np_piv)
                else:
                    if np_piv.kind == "H" and np_piv.price >= causal_pivots[-1].price:
                        causal_pivots[-1] = np_piv
                    elif np_piv.kind == "L" and np_piv.price <= causal_pivots[-1].price:
                        causal_pivots[-1] = np_piv

        if t < 210:
            continue

        atr_val = max(float(atr14[t]), spec.point * 10)
        if not np.isfinite(atr_val) or atr_val <= 0.0 or spread > 0.25 * atr_val:
            continue

        recent_pivs = causal_pivots[-28:]
        sr_zones = detect_support_resistance(recent_pivs, atr_val, float(closes[t]), max_zones=4)
        c_pats = detect_chart_patterns(opens, highs, lows, closes, times, atr14, recent_pivs, t)
        k_pats = detect_candlestick_patterns(opens, highs, lows, closes, times, atr14, t, sr_zones=sr_zones)

        sweep_dir = 0
        if np.isfinite(ll20[t]) and lows[t] < ll20[t] and closes[t] > ll20[t] and closes[t] > opens[t]:
            sweep_dir = 1
        elif np.isfinite(hh20[t]) and highs[t] > hh20[t] and closes[t] < hh20[t] and closes[t] < opens[t]:
            sweep_dir = -1

        best_chart = c_pats[0] if c_pats else None
        best_candle = k_pats[0] if k_pats else None
        if not best_chart and not best_candle and sweep_dir == 0:
            last_pat_key = ""
            continue
        if best_chart and best_candle and best_chart.direction != best_candle.direction:
            continue

        cur_key = (
            f"{best_chart.name}_{best_chart.direction}_{best_chart.points[-1].time}"
            if (best_chart and best_chart.points)
            else ""
        )
        if best_chart is not None and cur_key != "" and cur_key == last_pat_key:
            best_chart = None
        elif cur_key != "":
            last_pat_key = cur_key

        if not best_chart and not best_candle and sweep_dir == 0:
            continue

        if best_chart is not None:
            direction = 1 if best_chart.direction == "BUY" else -1
            pat_name = best_chart.name
            pat_conf = best_chart.confidence
            is_chart_pat = 1.0
            dual_aligned = 1.0 if (best_candle and best_candle.direction == best_chart.direction) else 0.0
            inval = best_chart.invalidation_price
        elif sweep_dir != 0:
            direction = sweep_dir
            pat_name = "Liquidity Sweep"
            pat_conf = 0.72
            is_chart_pat = 1.0
            dual_aligned = 1.0 if (best_candle and ((best_candle.direction == "BUY") == (direction > 0))) else 0.0
            inval = (float(lows[t]) - 0.35 * atr_val) if direction > 0 else (float(highs[t]) + 0.35 * atr_val)
        else:
            assert best_candle is not None
            direction = 1 if best_candle.direction == "BUY" else -1
            pat_name = best_candle.name
            pat_conf = best_candle.confidence
            is_chart_pat = 0.0
            dual_aligned = 0.0
            inval = best_candle.invalidation_price

        is_sweep = 1.0 if (sweep_dir == direction) else 0.0
        if is_sweep and best_chart is not None:
            pat_conf = min(0.96, pat_conf + 0.08)
        if dual_aligned:
            pat_conf = min(0.96, pat_conf + 0.10)
        pat_grp = PAT_GROUP_MAP.get(pat_name, 5.0)

        def _lookup(
            t_arr: np.ndarray,
            e20_arr: np.ndarray,
            e50_arr: np.ndarray,
            a_arr: np.ndarray,
            s_arr: np.ndarray,
            fallback: tuple[int, float, float],
        ) -> tuple[int, float, float]:
            if len(t_arr) == 0:
                return fallback
            idx = int(np.searchsorted(t_arr, times[t], side="right")) - 1
            if idx < 0:
                return fallback
            return _htf_bias_from_ema(float(closes[t]), float(e20_arr[idx]), float(e50_arr[idx])), float(a_arr[idx]), float(s_arr[idx])

        htf1_b, htf1_a, htf1_s = _lookup(ht1_times, ht1_e20, ht1_e50, ht1_adx, ht1_slope, (0, float(adx_arr[t]), 0.0))
        htf2_b, htf2_a, htf2_s = _lookup(ht2_times, ht2_e20, ht2_e50, ht2_adx, ht2_slope, (htf1_b, htf1_a, htf1_s))
        d1_b, d1_a, d1_s = _lookup(d1_times, d1_e20, d1_e50, d1_adx_arr, d1_slope_arr, (htf2_b, htf2_a, htf2_s))

        net_chg = abs(closes[t] - closes[t - 14])
        sum_diff = float(np.sum(np.abs(np.diff(closes[t - 14 : t + 1]))))
        er14 = (net_chg / sum_diff) if sum_diff > 1e-12 else 0.0
        atr_regime = atr_val / max(float(atr50[t]), 1e-9)
        avg_vol = float(np.mean(vols[t - 20 : t]))
        vol_ratio = min(5.0, (float(vols[t]) / avg_vol) if avg_vol > 1.0 else 1.0)
        rng = max(float(highs[t] - lows[t]), 1e-9)
        close_pos = (closes[t] - lows[t]) / rng
        dir_close_pos = close_pos if direction > 0 else (1.0 - close_pos)
        body_atr = abs(closes[t] - opens[t]) / atr_val
        u_wick = highs[t] - max(opens[t], closes[t])
        l_wick = min(opens[t], closes[t]) - lows[t]
        rej_wick = (l_wick / rng) if direction > 0 else (u_wick / rng)
        chop6 = float(np.sum(highs[t - 5 : t + 1] - lows[t - 5 : t + 1])) / max(
            float(np.max(highs[t - 5 : t + 1]) - np.min(lows[t - 5 : t + 1])), 1e-9
        )
        std_val = float(std20[t]) if np.isfinite(std20[t]) and std20[t] > 1e-9 else atr_val
        sma_val = float(sma20[t]) if np.isfinite(sma20[t]) else closes[t]
        dir_bb_z = direction * (closes[t] - sma_val) / std_val
        donch_hi = float(hh20[t]) if np.isfinite(hh20[t]) else float(highs[t])
        donch_lo = float(ll20[t]) if np.isfinite(ll20[t]) else float(lows[t])
        donch = (closes[t] - donch_lo) / max(donch_hi - donch_lo, 1e-9)
        dir_donch = donch if direction > 0 else (1.0 - donch)
        ret3_atr = direction * (closes[t] - closes[t - 3]) / atr_val
        ret8_atr = direction * (closes[t] - closes[t - 8]) / atr_val

        near_sup, near_res = compute_mt5_sr_context(causal_pivots, float(closes[t]), atr_val)
        dist_sup = (abs(closes[t] - near_sup) / atr_val) if near_sup > 0.0 else 5.0
        dist_res = (abs(near_res - closes[t]) / atr_val) if near_res > 0.0 else 5.0
        dist_obstacle = dist_res if direction > 0 else dist_sup
        dist_ally = dist_sup if direction > 0 else dist_res

        raw_sl = abs(closes[t] - inval)
        min_sl_bound = max(1.15 * atr_val, 4.0 * spread)
        sl_dist = float(np.clip(raw_sl if raw_sl > 0 else 1.40 * atr_val, min_sl_bound, 1.75 * atr_val))

        dt = datetime.fromtimestamp(int(times[t]), tz=timezone.utc)
        hour_rad = 2.0 * math.pi * (dt.hour + dt.minute / 60.0) / 24.0

        outcomes = simulate_exit_modes_detailed_on_bars(
            direction=direction,
            entry=float(closes[t]),
            sl_dist=sl_dist,
            tp_r=tp_r,
            spread=spread,
            highs=highs,
            lows=lows,
            closes=closes,
            atr14=atr14,
            start_idx=t,
            horizon=horizon,
        )

        row: dict[str, Any] = {
            "time": int(times[t]),
            "symbol": symbol,
            "timeframe": tf_up,
            "direction": direction,
            "pattern": pat_name,
            "hour_utc": int(dt.hour),
            "y_win": 1 if outcomes["baseline"][0] > 0.0 else 0,
            "r_baseline": outcomes["baseline"][0],
            "r_simple_be": outcomes["simple_be"][0],
            "r_step_lock_5": outcomes["step_lock_5"][0],
            "exit_time_baseline": int(times[outcomes["baseline"][1]]),
            "exit_time_simple_be": int(times[outcomes["simple_be"][1]]),
            "exit_time_step_lock_5": int(times[outcomes["step_lock_5"][1]]),
        }
        feat_vals = [
            pat_conf, is_chart_pat, dual_aligned, is_sweep, pat_grp,
            float(direction * htf1_b), htf1_a, float(direction * htf1_s),
            float(direction * htf2_b), htf2_a, float(direction * htf2_s),
            float(direction * d1_b), d1_a, float(direction * d1_s),
            direction * (closes[t] - e20[t]) / atr_val,
            direction * (closes[t] - e50[t]) / atr_val,
            direction * (closes[t] - e200[t]) / atr_val,
            direction * (e20[t] - e20[t - 3]) / atr_val,
            direction * mh_arr[t] / atr_val,
            direction * (rsi14[t] - 50.0) / 50.0,
            float(adx_arr[t]),
            direction * (pdi_arr[t] - mdi_arr[t]) / 50.0,
            er14, atr_regime, vol_ratio, dir_close_pos, body_atr, rej_wick, chop6,
            dir_bb_z, dir_donch, ret3_atr, ret8_atr,
            min(5.0, dist_obstacle), min(5.0, dist_ally),
            sl_dist / atr_val, spread / atr_val, math.sin(hour_rad), math.cos(hour_rad),
        ]
        for fname, fval in zip(EA_FEATURE_NAMES, feat_vals):
            row[fname] = 0.0 if (not math.isfinite(float(fval))) else float(fval)
        out_rows.append(row)

    if not out_rows:
        return pd.DataFrame()
    return pd.DataFrame(out_rows).sort_values("time", kind="mergesort").reset_index(drop=True)


def compute_exit_metrics(mode: str, r_values: np.ndarray) -> ExitModeMetrics:
    arr = np.asarray(r_values, dtype=np.float64)
    n = int(len(arr))
    if n == 0:
        return ExitModeMetrics(mode, 0, 0, 0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0)

    wins_arr = arr[arr > 0.0]
    loss_arr = arr[arr <= 0.0]
    wins = int(len(wins_arr))
    losses = int(len(loss_arr))
    gross_win = float(np.sum(wins_arr)) if wins else 0.0
    gross_loss = float(np.abs(np.sum(loss_arr))) if losses else 0.0
    pf = (gross_win / gross_loss) if gross_loss > 1e-9 else (99.99 if gross_win > 0.0 else 0.0)

    cum = np.cumsum(arr)
    peaks = np.maximum.accumulate(np.insert(cum, 0, 0.0))[1:]
    max_dd = float(np.max(peaks - cum)) if n else 0.0

    return ExitModeMetrics(
        mode=mode,
        trades=n,
        wins=wins,
        losses=losses,
        win_rate_pct=round(wins / n * 100.0, 2),
        avg_win_r=round(float(np.mean(wins_arr)) if wins else 0.0, 4),
        avg_loss_r=round(float(np.mean(loss_arr)) if losses else 0.0, 4),
        expectancy_r=round(float(np.mean(arr)), 4),
        profit_factor=round(pf, 3),
        total_r=round(float(np.sum(arr)), 3),
        max_dd_r=round(max_dd, 3),
    )


def _train_fold_lgbm(X_tr: pd.DataFrame, y_tr: np.ndarray, seeds: tuple[int, ...] = (42, 1337, 2026)) -> list[Any]:
    """Train bagged LightGBM ensemble using strictly chronological early-stopping split."""
    if lgb is None or len(X_tr) < 40 or len(np.unique(y_tr)) < 2:
        return []
    split_es = max(25, int(len(X_tr) * 0.82))
    X_fit, y_fit = X_tr.iloc[:split_es], y_tr[:split_es]
    X_es, y_es = X_tr.iloc[split_es:], y_tr[split_es:]
    if len(np.unique(y_fit)) < 2 or len(X_es) < 10:
        X_fit, y_fit = X_tr, y_tr
        X_es, y_es = None, None

    models: list[Any] = []
    for seed in seeds:
        clf = lgb.LGBMClassifier(
            n_estimators=160,
            learning_rate=0.04,
            num_leaves=15,
            max_depth=5,
            min_child_samples=max(12, len(X_fit) // 40),
            subsample=0.80,
            colsample_bytree=0.80,
            reg_alpha=1.0,
            reg_lambda=2.0,
            random_state=seed,
            verbose=-1,
        )
        if X_es is not None and y_es is not None and len(np.unique(y_es)) >= 2:
            clf.fit(
                X_fit,
                y_fit,
                eval_set=[(X_es, y_es)],
                callbacks=[lgb.early_stopping(stopping_rounds=20, verbose=False)],
            )
        else:
            clf.fit(X_fit, y_fit)
        models.append(clf)
    return models


def _predict_bagged(models: list[Any], X: pd.DataFrame) -> np.ndarray:
    if not models or len(X) == 0:
        return np.full(len(X), 0.5, dtype=np.float64)
    preds = np.mean([m.predict_proba(X)[:, 1] for m in models], axis=0)
    return np.asarray(preds, dtype=np.float64)


def _passes_quant_mask(df: pd.DataFrame) -> np.ndarray:
    """Apply production Quad-TF + ADX + Rollover + S/R guard mask without future leakage."""
    return (
        (df["dir_d1_align"].to_numpy() > 0.0)
        & (df["dir_htf1_align"].to_numpy() > 0.0)
        & (df["htf1_adx"].to_numpy() >= 18.0)
        & (df["body_atr"].to_numpy() <= 1.45)
        & (df["dir_ret3_atr"].to_numpy() <= 2.20)
        & (df["atr_regime"].to_numpy() >= 0.62)
        & (df["dir_bb_zscore"].to_numpy() <= 2.65)
        & (df["dist_obstacle_atr"].to_numpy() >= 0.45)
        & (df["vol_ratio"].to_numpy() >= 0.50)
        & (~df["hour_utc"].isin([0, 3]).to_numpy())
    )


def run_rolling_walk_forward(
    df: pd.DataFrame,
    *,
    n_folds: int = 5,
    embargo_hours: float = 24.0,
    top_quantile: float = 0.75,
    min_train_rows: int = 120,
    seeds: tuple[int, ...] = (42, 1337, 2026),
) -> tuple[list[WalkForwardFold], pd.DataFrame]:
    """Chronological rolling Walk-Forward with explicit time-based Embargo purge between Train and Test."""
    if df.empty or len(df) < min_train_rows + 40:
        return [], pd.DataFrame()

    ordered = df.sort_values("time", kind="mergesort").reset_index(drop=True)
    times = ordered["time"].to_numpy(dtype=np.int64)
    embargo_sec = int(max(0.0, embargo_hours) * 3600.0)

    t_min, t_max = int(times[0]), int(times[-1])
    total_span = max(1, t_max - t_min)

    # Initial train window = 50% of time span; remaining 50% split into n_folds sequential OOS test blocks
    init_train_end = t_min + int(total_span * 0.50)
    step_sec = max(1, int((t_max - init_train_end) / max(1, n_folds)))

    folds: list[WalkForwardFold] = []
    oos_frames: list[pd.DataFrame] = []

    for f in range(n_folds):
        test_start_ts = init_train_end + f * step_sec
        test_end_ts = t_max + 1 if f == n_folds - 1 else (test_start_ts + step_sec)
        # Rolling window keeps fixed time width (=50% span) sliding forward with embargo purge
        train_end_ts = test_start_ts - embargo_sec
        train_start_ts = max(t_min, train_end_ts - int(total_span * 0.50))

        train_mask = (times >= train_start_ts) & (times < train_end_ts)
        embargo_mask = (times >= train_end_ts) & (times < test_start_ts)
        test_mask = (times >= test_start_ts) & (times < test_end_ts)

        tr_df = ordered.loc[train_mask]
        te_df = ordered.loc[test_mask].copy()
        if len(tr_df) < min_train_rows or len(te_df) == 0:
            continue

        models = _train_fold_lgbm(tr_df[EA_FEATURE_NAMES], tr_df["y_win"].to_numpy(dtype=np.int64), seeds=seeds)
        if not models:
            continue

        # Calibrate probability cutoff strictly on the tail of the training fold (never on test_df!)
        cal_start = max(20, int(len(tr_df) * 0.78))
        cal_probs = _predict_bagged(models, tr_df[EA_FEATURE_NAMES].iloc[cal_start:])
        thr = float(np.quantile(cal_probs, top_quantile))

        te_probs = _predict_bagged(models, te_df[EA_FEATURE_NAMES])
        te_df["ml_prob"] = te_probs
        te_df["wf_threshold"] = thr
        te_df["wf_fold"] = f + 1

        sel_mask = (te_probs >= thr) & _passes_quant_mask(te_df)
        sel_df = te_df.loc[sel_mask].copy()
        oos_frames.append(sel_df)

        m_base = compute_exit_metrics("baseline", sel_df["r_baseline"].to_numpy() if len(sel_df) else np.array([]))
        folds.append(
            WalkForwardFold(
                fold_idx=f + 1,
                train_start=datetime.fromtimestamp(int(tr_df["time"].iloc[0]), tz=timezone.utc).strftime("%Y-%m-%d"),
                train_end=datetime.fromtimestamp(int(tr_df["time"].iloc[-1]), tz=timezone.utc).strftime("%Y-%m-%d"),
                test_start=datetime.fromtimestamp(int(te_df["time"].iloc[0]), tz=timezone.utc).strftime("%Y-%m-%d"),
                test_end=datetime.fromtimestamp(int(te_df["time"].iloc[-1]), tz=timezone.utc).strftime("%Y-%m-%d"),
                embargo_dropped=int(np.sum(embargo_mask)),
                train_samples=int(len(tr_df)),
                threshold=round(thr, 4),
                test_trades=m_base.trades,
                win_rate_pct=m_base.win_rate_pct,
                profit_factor=m_base.profit_factor,
                expectancy_r=m_base.expectancy_r,
                total_r=m_base.total_r,
            )
        )

    combined_oos = pd.concat(oos_frames, ignore_index=True) if oos_frames else pd.DataFrame()
    return folds, combined_oos


def run_monte_carlo_stress_test(
    r_outcomes: np.ndarray,
    *,
    n_runs: int = 3000,
    risk_pct: float = 0.50,
    slippage_range_r: tuple[float, float] = (0.02, 0.08),
    drop_win_pct: float = 7.5,
    bootstrap: bool = True,
    seed: int = 2026,
) -> MonteCarloResult:
    """Monte Carlo stress test using Bootstrap resampling (with replacement) + slippage + optional win drop."""
    arr = np.asarray(r_outcomes, dtype=np.float64)
    n = len(arr)
    if n == 0 or n_runs <= 0:
        return MonteCarloResult(n_runs, 0, risk_pct, slippage_range_r, drop_win_pct, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0)

    rng = np.random.default_rng(seed)
    risk_frac = max(0.0001, risk_pct / 100.0)
    drop_prob = np.clip(drop_win_pct / 100.0, 0.0, 0.50)

    final_returns = np.empty(n_runs, dtype=np.float64)
    max_dds = np.empty(n_runs, dtype=np.float64)

    for k in range(n_runs):
        sample = rng.choice(arr, size=n, replace=True) if bootstrap else rng.permutation(arr)
        slip = rng.uniform(slippage_range_r[0], slippage_range_r[1], size=n)
        stressed = sample - slip
        if drop_prob > 0.0:
            win_idx = sample > 0.0
            drop_mask = win_idx & (rng.random(size=n) < drop_prob)
            stressed = stressed[~drop_mask]

        if len(stressed) == 0:
            final_returns[k] = 0.0
            max_dds[k] = 0.0
            continue

        mults = np.maximum(0.01, 1.0 + risk_frac * stressed)
        eq = np.cumprod(mults)
        peaks = np.maximum.accumulate(np.insert(eq, 0, 1.0))[1:]
        dds = (peaks - eq) / np.maximum(peaks, 1e-9) * 100.0
        final_returns[k] = (float(eq[-1]) - 1.0) * 100.0
        max_dds[k] = float(np.max(dds))

    return MonteCarloResult(
        n_runs=n_runs,
        trades=n,
        risk_pct=risk_pct,
        slippage_range_r=slippage_range_r,
        drop_win_pct=drop_win_pct,
        prob_profit_pct=round(float(np.mean(final_returns > 0.0) * 100.0), 2),
        median_return_pct=round(float(np.median(final_returns)), 2),
        p05_return_pct=round(float(np.percentile(final_returns, 5)), 2),
        median_max_dd_pct=round(float(np.median(max_dds)), 2),
        p90_max_dd_pct=round(float(np.percentile(max_dds, 90)), 2),
        p95_max_dd_pct=round(float(np.percentile(max_dds, 95)), 2),
        p99_max_dd_pct=round(float(np.percentile(max_dds, 99)), 2),
    )


def filter_non_overlapping_trades(
    oos_df: pd.DataFrame,
    mode: str = "simple_be",
    *,
    cooldown_bars_after_loss: int = 0,
    double_cooldown_on_streak: bool = True,
    bar_seconds: int = 900,
) -> pd.DataFrame:
    """Enforce strict 1-position-per-symbol non-overlapping execution matching live MT5 behavior.

    Uses each exit mode's own `exit_time_<mode>` so a new trade on the same symbol cannot open
    until the active trade has closed (plus optional post-SL cooldown bars).
    """
    if oos_df.empty:
        return oos_df.copy()

    ordered = oos_df.sort_values("time", kind="mergesort").reset_index(drop=True)
    exit_col = f"exit_time_{mode}"
    r_col = f"r_{mode}"
    if exit_col not in ordered.columns:
        raise KeyError(f"Missing column {exit_col} in DataFrame")

    has_sym = "symbol" in ordered.columns
    busy_until: dict[str, int] = {}
    loss_streak: dict[str, int] = {}
    keep_idx: list[int] = []

    for i, row in ordered.iterrows():
        sym = str(row["symbol"]) if has_sym else "_DEFAULT"
        t_open = int(row["time"])
        if t_open < busy_until.get(sym, -1):
            continue

        keep_idx.append(i)
        t_exit = max(t_open + bar_seconds, int(row[exit_col]))
        r_val = float(row[r_col])

        extra_cd = 0
        if r_val < 0.0:
            loss_streak[sym] = loss_streak.get(sym, 0) + 1
            if cooldown_bars_after_loss > 0:
                mult = 2 if (double_cooldown_on_streak and loss_streak[sym] >= 2) else 1
                extra_cd = cooldown_bars_after_loss * mult * bar_seconds
        elif r_val > 0.0:
            loss_streak[sym] = 0

        busy_until[sym] = t_exit + extra_cd

    return ordered.iloc[keep_idx].reset_index(drop=True)


def compare_exit_modes_ab(oos_df: pd.DataFrame) -> dict[str, ExitModeMetrics]:
    """Compare Baseline (Fixed 1.5R), Simple BE (1.0R), and 5-Step Lock on identical OOS signals."""
    if oos_df.empty:
        return {
            "baseline": compute_exit_metrics("baseline", np.array([])),
            "simple_be": compute_exit_metrics("simple_be", np.array([])),
            "step_lock_5": compute_exit_metrics("step_lock_5", np.array([])),
        }
    return {
        "baseline": compute_exit_metrics("baseline", oos_df["r_baseline"].to_numpy()),
        "simple_be": compute_exit_metrics("simple_be", oos_df["r_simple_be"].to_numpy()),
        "step_lock_5": compute_exit_metrics("step_lock_5", oos_df["r_step_lock_5"].to_numpy()),
    }


def evaluate_gemini_ab_csv(
    csv_path: Path,
    bars_by_sym_tf: dict[tuple[str, str], pd.DataFrame] | None = None,
    *,
    horizon: int = 48,
) -> dict[str, Any]:
    """Evaluate Gemini APPROVE vs REJECT vs DOWNGRADE verdicts from aq_gemini_ab_log.csv."""
    if not csv_path.exists():
        return {"exists": False, "rows": 0}

    rows: list[dict[str, str]] = []
    with csv_path.open("r", encoding="utf-8-sig", errors="replace", newline="") as fh:
        reader = csv.DictReader(fh)
        for r in reader:
            rows.append(r)

    if not rows:
        return {"exists": True, "rows": 0}

    approved_r: list[float] = []
    rejected_r: list[float] = []
    downgraded_r: list[float] = []
    latencies: list[float] = []
    drifts: list[float] = []
    drift_aborts = 0

    for r in rows:
        lat = float(r.get("latency_ms", 0) or 0)
        dft = float(r.get("drift_sl_pct", 0) or 0)
        latencies.append(lat)
        drifts.append(dft)
        if str(r.get("drift_aborted", "0")).strip() in ("1", "true", "True"):
            drift_aborts += 1

        if not bars_by_sym_tf:
            continue
        sym = str(r.get("symbol", "")).strip()
        tf = str(r.get("tf", "")).strip().upper()
        df_bars = bars_by_sym_tf.get((sym, tf))
        if df_bars is None or df_bars.empty:
            continue

        bar_ts = int(float(r.get("bar_time", 0) or 0))
        times = df_bars["time"].to_numpy(dtype=np.int64)
        idx = int(np.searchsorted(times, bar_ts, side="left"))
        if idx >= len(times) - 2:
            continue

        direction = 1 if str(r.get("dir", "")).upper() in ("BUY", "1") else -1
        entry_px = float(r.get("entry_px", 0) or 0)
        sl_px = float(r.get("sl_px", 0) or 0)
        tp_px = float(r.get("tp_px", 0) or 0)
        sl_dist = abs(entry_px - sl_px)
        tp_r = abs(tp_px - entry_px) / sl_dist if sl_dist > 0 else 1.50
        if entry_px <= 0 or sl_dist <= 0:
            continue

        highs = df_bars["high"].to_numpy(dtype=np.float64)
        lows = df_bars["low"].to_numpy(dtype=np.float64)
        closes = df_bars["close"].to_numpy(dtype=np.float64)
        atr14 = mt5_atr(highs, lows, closes, 14)
        res = simulate_exit_modes_on_bars(
            direction=direction,
            entry=entry_px,
            sl_dist=sl_dist,
            tp_r=tp_r,
            spread=0.0,
            highs=highs,
            lows=lows,
            closes=closes,
            atr14=atr14,
            start_idx=idx,
            horizon=horizon,
        )
        r_val = res["step_lock_5"]
        dec = str(r.get("api_decision", "")).upper()
        is_down = str(r.get("downgraded", "0")).strip() in ("1", "true", "True")
        if dec == "REJECT":
            rejected_r.append(r_val)
        elif dec == "APPROVE":
            approved_r.append(r_val)
            if is_down:
                downgraded_r.append(r_val)

    return {
        "exists": True,
        "rows": len(rows),
        "avg_latency_ms": round(float(np.mean(latencies)) if latencies else 0.0, 1),
        "avg_drift_sl_pct": round(float(np.mean(drifts)) if drifts else 0.0, 2),
        "drift_aborts": drift_aborts,
        "approved": compute_exit_metrics("gemini_approved", np.asarray(approved_r)),
        "rejected_counterfactual": compute_exit_metrics("gemini_rejected", np.asarray(rejected_r)),
        "downgraded": compute_exit_metrics("gemini_downgraded", np.asarray(downgraded_r)),
    }


def load_live_mt5_validation_dataset(
    pairs: list[tuple[str, str]],
    bars_per_pair: int = 8000,
    tp_r: float = 1.50,
    allow_network: bool = False,
) -> tuple[pd.DataFrame, dict[tuple[str, str], pd.DataFrame], dict[str, int]]:
    """Fetch historical MT5 bars and construct combined validation DataFrame."""
    feed = MarketDataFeed()
    frames: list[pd.DataFrame] = []
    bars_cache: dict[tuple[str, str], pd.DataFrame] = {}
    sources: dict[str, int] = {}

    for sym, tf_str in pairs:
        df, src = _fetch_mt5_or_feed(sym, tf_str, bars_per_pair, feed, allow_network=allow_network)
        if df is None or len(df) < 260:
            continue
        sources[src] = sources.get(src, 0) + len(df)
        tf_up = tf_str.upper()
        bars_cache[(sym, tf_up)] = df

        htf1_df, _ = _fetch_mt5_or_feed(sym, HTF_STR_MAP.get(tf_up, "H1"), max(1500, bars_per_pair // 2), feed, allow_network=allow_network)
        htf2_df, _ = _fetch_mt5_or_feed(sym, HTF2_STR_MAP.get(tf_up, "H4"), max(1200, bars_per_pair // 3), feed, allow_network=allow_network)
        d1_df, _ = _fetch_mt5_or_feed(sym, "D1", 2500, feed, allow_network=allow_network)

        spec = get_symbol_spec(sym)
        live_spread = _get_live_mt5_spread(sym, spec.typical_spread_points * spec.point) if src == "MT5" else None
        vf = extract_validation_frame_from_df(
            sym,
            tf_up,
            df,
            htf_df=htf1_df,
            htf2_df=htf2_df,
            d1_df=d1_df,
            spread_override=live_spread,
            tp_r=tp_r,
            horizon=48,
        )
        if not vf.empty:
            frames.append(vf)

    combined = pd.concat(frames, ignore_index=True).sort_values("time", kind="mergesort").reset_index(drop=True) if frames else pd.DataFrame()
    return combined, bars_cache, sources
