"""Train 5-Seed Bagged LightGBM Master Quant AI on deep MT5 history and export MQL5 trees (.mqh)."""

from __future__ import annotations

from dataclasses import dataclass, field
from datetime import datetime, timezone
from pathlib import Path
from typing import Any
import math
import numpy as np
import pandas as pd

try:
    import lightgbm as lgb
except Exception:  # pragma: no cover
    lgb = None

from src.data.market_feed import MarketDataFeed
from src.data.symbols import get_symbol_spec
from src.ml.indicators import mt5_adx, mt5_atr, mt5_ema, mt5_macd, mt5_rsi
from src.models import Timeframe
from src.patterns.candlestick import detect_candlestick_patterns
from src.patterns.chart_patterns import detect_chart_patterns
from src.patterns.pivots import Pivot, detect_support_resistance

EA_FEATURE_NAMES: list[str] = [
    "pat_conf",
    "is_chart_pat",
    "dual_aligned",
    "is_sweep",
    "pat_group",
    "dir_htf1_align",
    "htf1_adx",
    "dir_htf1_slope",
    "dir_htf2_align",
    "htf2_adx",
    "dir_htf2_slope",
    "dir_d1_align",
    "d1_adx",
    "dir_d1_slope",
    "dir_ema20_dist",
    "dir_ema50_dist",
    "dir_ema200_dist",
    "dir_ema20_slope",
    "dir_macd_hist",
    "dir_rsi_centered",
    "adx14",
    "dir_di_diff",
    "er14",
    "atr_regime",
    "vol_ratio",
    "dir_close_pos",
    "body_atr",
    "rej_wick_ratio",
    "chop6",
    "dir_bb_zscore",
    "dir_donch_pos",
    "dir_ret3_atr",
    "dir_ret8_atr",
    "dist_obstacle_atr",
    "dist_ally_sr_atr",
    "sl_atr_ratio",
    "spread_atr_ratio",
    "hour_sin",
    "hour_cos",
]

PAT_GROUP_MAP: dict[str, float] = {
    "Bearish Flag": 1.0,
    "Bullish Flag": 1.0,
    "Symmetrical Triangle": 1.0,
    "Ascending Triangle": 1.0,
    "Descending Triangle": 1.0,
    "Rising Three Methods": 1.0,
    "Falling Three Methods": 1.0,
    "Three White Soldiers": 1.0,
    "Three Black Crows": 1.0,
    "Bullish Marubozu": 1.0,
    "Bearish Marubozu": 1.0,
    "Double Top": 2.0,
    "Double Bottom": 2.0,
    "Head & Shoulders": 2.0,
    "Inverse Head & Shoulders": 2.0,
    "Inverse H&S": 2.0,
    "Rising Wedge": 2.0,
    "Falling Wedge": 2.0,
    "Liquidity Sweep": 3.0,
    "Evening Star": 4.0,
    "Morning Star": 4.0,
    "Bearish Engulfing": 4.0,
    "Bullish Engulfing": 4.0,
    "Piercing Line": 4.0,
    "Dark Cloud Cover": 4.0,
}

TF_SECONDS: dict[str, int] = {
    "M1": 60,
    "M5": 300,
    "M15": 900,
    "M30": 1800,
    "H1": 3600,
    "H4": 14400,
    "D1": 86400,
    "W1": 604800,
}

HTF_STR_MAP: dict[str, str] = {
    "M1": "M15",
    "M5": "M15",
    "M15": "H1",
    "M30": "H4",
    "H1": "H4",
    "H4": "D1",
    "D1": "W1",
}

HTF2_STR_MAP: dict[str, str] = {
    "M1": "M15",
    "M5": "H1",
    "M15": "H4",
    "M30": "H4",
    "H1": "D1",
    "H4": "W1",
    "D1": "W1",
}

HTF_MAP: dict[Timeframe, Timeframe] = {
    Timeframe.M5: Timeframe.M15,
    Timeframe.M15: Timeframe.H1,
    Timeframe.M30: Timeframe.H4,
    Timeframe.H1: Timeframe.H4,
    Timeframe.H4: Timeframe.D1,
}

DEFAULT_TRAINING_PAIRS: list[tuple[str, str]] = [
    ("XAUUSD", "M5"),
    ("XAUUSD", "M15"),
    ("XAUUSD", "H1"),
    ("EURUSD", "M5"),
    ("EURUSD", "M15"),
    ("EURUSD", "H1"),
    ("GBPUSD", "M5"),
    ("GBPUSD", "M15"),
    ("GBPUSD", "H1"),
    ("USDJPY", "M5"),
    ("USDJPY", "M15"),
    ("USDJPY", "H1"),
]


@dataclass
class EAMetaDataset:
    X_train: pd.DataFrame
    y_train: np.ndarray
    r_train: np.ndarray
    X_val: pd.DataFrame
    y_val: np.ndarray
    r_val: np.ndarray
    data_sources: dict[str, int]
    train_is_es: np.ndarray = field(default_factory=lambda: np.array([], dtype=bool))
    val_hours: np.ndarray = field(default_factory=lambda: np.array([], dtype=np.int64))


def _resolve_mt5_symbol(mt5_mod: Any, symbol: str) -> str:
    """Resolve symbol on MT5 broker (tries exact, then Cent 'c' and Micro 'm' suffixes)."""
    candidates = [symbol]
    if not symbol.endswith(("c", "m")):
        candidates.extend([symbol + "c", symbol + "m"])
    for cand in candidates:
        if mt5_mod.symbol_select(cand, True) and mt5_mod.symbol_info(cand) is not None:
            return cand
    return symbol


def _get_live_mt5_spread(symbol: str, default_spread: float) -> float:
    try:
        import MetaTrader5 as mt5

        if mt5.initialize():
            resolved = _resolve_mt5_symbol(mt5, symbol)
            info = mt5.symbol_info(resolved)
            if info is not None and info.point > 0:
                return max(float(info.spread) * float(info.point), float(info.point) * 2.0)
    except Exception:
        pass
    return float(default_spread)


def _fetch_mt5_or_feed(
    symbol: str, tf_str: str, bars: int, feed: MarketDataFeed, allow_network: bool = True
) -> tuple[pd.DataFrame, str]:
    try:
        import MetaTrader5 as mt5

        if mt5.initialize():
            tf_attr = {
                "M1": "TIMEFRAME_M1",
                "M5": "TIMEFRAME_M5",
                "M15": "TIMEFRAME_M15",
                "M30": "TIMEFRAME_M30",
                "H1": "TIMEFRAME_H1",
                "H4": "TIMEFRAME_H4",
                "D1": "TIMEFRAME_D1",
                "W1": "TIMEFRAME_W1",
            }.get(tf_str.upper(), "TIMEFRAME_M15")
            mt5_tf = getattr(mt5, tf_attr, None)
            if mt5_tf is not None:
                resolved = _resolve_mt5_symbol(mt5, symbol)
                rates = mt5.copy_rates_from_pos(resolved, mt5_tf, 1, int(bars))
                if rates is not None and len(rates) >= 200:
                    raw = pd.DataFrame(rates)
                    vol_col = "tick_volume" if "tick_volume" in raw.columns else "real_volume"
                    df = pd.DataFrame(
                        {
                            "time": raw["time"].astype("int64"),
                            "open": raw["open"].astype("float64"),
                            "high": raw["high"].astype("float64"),
                            "low": raw["low"].astype("float64"),
                            "close": raw["close"].astype("float64"),
                            "volume": raw[vol_col].astype("float64"),
                        }
                    )
                    return df, "MT5"
    except Exception:
        pass

    tf_norm = tf_str.upper()
    if tf_norm == "M1":
        tf_enum = Timeframe.M5
    elif tf_norm == "W1":
        tf_enum = Timeframe.D1
    else:
        tf_enum = Timeframe(tf_norm)
    return feed.get_ohlcv(symbol, tf_enum, bars=min(bars, 1500), allow_network=allow_network)


def compute_mt5_sr_context(
    pivots: list[Pivot], cur_price: float, atr_val: float
) -> tuple[float, float]:
    """Exact mirror of MQL5 ComputeSRContext() returning (nearest_support, nearest_resistance)."""
    npiv = len(pivots)
    if npiv < 4:
        return 0.0, 0.0

    tol = max(0.45 * atr_val, cur_price * 0.0005)
    start = max(0, npiv - 28)
    best_sup = 0.0
    best_res = 0.0
    best_sup_dist = 1e12
    best_res_dist = 1e12

    for i in range(start, npiv):
        pi = pivots[i].price
        sum_p = pi
        touches = 1
        for j in range(start, npiv):
            if i == j:
                continue
            pj = pivots[j].price
            if abs(pj - pi) <= tol:
                sum_p += pj
                touches += 1
        if touches < 2:
            continue

        level = sum_p / float(touches)
        dist = abs(cur_price - level)
        if level <= cur_price + 0.10 * atr_val:
            if dist < best_sup_dist:
                best_sup_dist = dist
                best_sup = level
        else:
            if dist < best_res_dist:
                best_res_dist = dist
                best_res = level
    return best_sup, best_res


def _compute_htf_lookup(
    htf_df: pd.DataFrame | None, htf_sec: int
) -> tuple[np.ndarray, np.ndarray, np.ndarray, np.ndarray, np.ndarray]:
    """Return (htf_close_times, htf_e20, htf_e50, htf_adx, htf_slope) using exact MT5 formulas."""
    if htf_df is None or htf_df.empty or len(htf_df) < 30:
        empty_i = np.array([], dtype=np.int64)
        empty_f = np.array([], dtype=np.float64)
        return empty_i, empty_f, empty_f, empty_f, empty_f

    c_arr = htf_df["close"].to_numpy(dtype=np.float64)
    h_arr = htf_df["high"].to_numpy(dtype=np.float64)
    l_arr = htf_df["low"].to_numpy(dtype=np.float64)
    e20 = mt5_ema(c_arr, 20)
    e50 = mt5_ema(c_arr, 50)
    adx_arr, _, _ = mt5_adx(h_arr, l_arr, c_arr, 14)
    h_atr = mt5_atr(h_arr, l_arr, c_arr, 14)
    slope_arr = np.nan_to_num((e20 - e50) / h_atr, nan=0.0, posinf=0.0, neginf=0.0)

    close_times = htf_df["time"].to_numpy(dtype=np.int64) + int(htf_sec)
    return close_times, e20, e50, np.nan_to_num(adx_arr, nan=20.0), slope_arr


def _htf_bias_from_ema(close_px: float, e20_val: float, e50_val: float) -> int:
    """Exact mirror of MQL5: closePx > hE50 && hE20 > hE50."""
    if close_px > e50_val and e20_val > e50_val:
        return 1
    if close_px < e50_val and e20_val < e50_val:
        return -1
    return 0


def _simulate_sniper_outcome(
    *,
    direction: int,
    entry: float,
    sl_dist: float,
    tp_dist: float,
    spread: float,
    highs: np.ndarray,
    lows: np.ndarray,
    closes: np.ndarray,
    start_idx: int,
    horizon: int = 48,
) -> tuple[int, float]:
    """Simulate clean sniper TP/SL outcome (conservative SL-first ordering)."""
    n = len(closes)
    end_idx = min(n - 1, start_idx + horizon)
    if end_idx <= start_idx or sl_dist <= 0.0:
        return 0, 0.0

    fill_entry = entry + 0.5 * spread if direction > 0 else entry - 0.5 * spread
    sl = fill_entry - sl_dist if direction > 0 else fill_entry + sl_dist
    tp = fill_entry + tp_dist if direction > 0 else fill_entry - tp_dist

    for j in range(start_idx + 1, end_idx + 1):
        if direction > 0:
            if lows[j] <= sl:
                return 0, -1.0
            if highs[j] >= tp:
                return 1, round(tp_dist / sl_dist, 3)
        else:
            if highs[j] >= sl:
                return 0, -1.0
            if lows[j] <= tp:
                return 1, round(tp_dist / sl_dist, 3)

    final_r = ((closes[end_idx] - fill_entry) if direction > 0 else (fill_entry - closes[end_idx])) / sl_dist
    return (1 if final_r > 0.0 else 0), round(float(final_r), 3)


def extract_pattern_samples_with_times_from_df(
    symbol: str,
    tf_str: str,
    df: pd.DataFrame,
    htf_df: pd.DataFrame | None = None,
    *,
    htf2_df: pd.DataFrame | None = None,
    d1_df: pd.DataFrame | None = None,
    spread_override: float | None = None,
    tp_r: float = 1.50,
    horizon: int = 48,
) -> tuple[pd.DataFrame, np.ndarray, np.ndarray, np.ndarray]:
    """Extract strictly causal 39-feature Quad-TF rows, outcomes, and bar timestamps."""
    n = len(df)
    if n < 250:
        return (
            pd.DataFrame(columns=EA_FEATURE_NAMES),
            np.array([], dtype=np.int64),
            np.array([], dtype=np.float64),
            np.array([], dtype=np.int64),
        )

    spec = get_symbol_spec(symbol)
    default_spread = spec.typical_spread_points * spec.point
    spread = float(spread_override) if spread_override is not None else default_spread

    opens = df["open"].to_numpy(dtype=np.float64)
    highs = df["high"].to_numpy(dtype=np.float64)
    lows = df["low"].to_numpy(dtype=np.float64)
    closes = df["close"].to_numpy(dtype=np.float64)
    vols = df["volume"].to_numpy(dtype=np.float64)
    times = df["time"].to_numpy(dtype=np.int64)

    c_s = pd.Series(closes)
    h_s = pd.Series(highs)
    l_s = pd.Series(lows)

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
    htf1_name = HTF_STR_MAP.get(tf_up, "H1")
    htf2_name = HTF2_STR_MAP.get(tf_up, "H4")
    htf1_sec = TF_SECONDS.get(htf1_name, 3600)
    htf2_sec = TF_SECONDS.get(htf2_name, 14400)

    ht1_times, ht1_e20, ht1_e50, ht1_adx, ht1_slope = _compute_htf_lookup(htf_df, htf1_sec)
    if htf2_df is not None:
        ht2_times, ht2_e20, ht2_e50, ht2_adx, ht2_slope = _compute_htf_lookup(htf2_df, htf2_sec)
    else:
        ht2_times, ht2_e20, ht2_e50, ht2_adx, ht2_slope = ht1_times, ht1_e20, ht1_e50, ht1_adx, ht1_slope

    if d1_df is not None:
        d1_times, d1_e20, d1_e50, d1_adx_arr, d1_slope_arr = _compute_htf_lookup(d1_df, 86400)
    else:
        d1_times, d1_e20, d1_e50, d1_adx_arr, d1_slope_arr = ht2_times, ht2_e20, ht2_e50, ht2_adx, ht2_slope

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
    rows: list[list[float]] = []
    labels: list[int] = []
    r_outcomes: list[float] = []
    sample_times: list[int] = []
    last_pat_key = ""

    for t in range(25, n - horizon):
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
        if spread > 0.25 * atr_val:
            continue

        recent_pivs = causal_pivots[-28:]
        sr_zones = detect_support_resistance(recent_pivs, atr_val, float(closes[t]), max_zones=4)

        chart_pats = detect_chart_patterns(opens, highs, lows, closes, times, atr14, recent_pivs, t)
        candle_pats = detect_candlestick_patterns(opens, highs, lows, closes, times, atr14, t, sr_zones=sr_zones)

        sweep_dir = 0
        if np.isfinite(ll20[t]) and lows[t] < ll20[t] and closes[t] > ll20[t] and closes[t] > opens[t]:
            sweep_dir = 1
        elif np.isfinite(hh20[t]) and highs[t] > hh20[t] and closes[t] < hh20[t] and closes[t] < opens[t]:
            sweep_dir = -1

        best_chart = chart_pats[0] if chart_pats else None
        best_candle = candle_pats[0] if candle_pats else None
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

        # Strictly causal HTF1, Macro HTF2, and Daily D1 lookups (exact MQL5 closePx > hE50 parity)
        htf1_b, htf1_a, htf1_s = 0, float(adx_arr[t]), 0.0
        if len(ht1_times) > 0:
            p1 = int(np.searchsorted(ht1_times, times[t], side="right")) - 1
            if p1 >= 0:
                htf1_b = _htf_bias_from_ema(float(closes[t]), float(ht1_e20[p1]), float(ht1_e50[p1]))
                htf1_a = float(ht1_adx[p1])
                htf1_s = float(ht1_slope[p1])

        htf2_b, htf2_a, htf2_s = htf1_b, htf1_a, htf1_s
        if len(ht2_times) > 0:
            p2 = int(np.searchsorted(ht2_times, times[t], side="right")) - 1
            if p2 >= 0:
                htf2_b = _htf_bias_from_ema(float(closes[t]), float(ht2_e20[p2]), float(ht2_e50[p2]))
                htf2_a = float(ht2_adx[p2])
                htf2_s = float(ht2_slope[p2])

        d1_b, d1_a, d1_s = htf2_b, htf2_a, htf2_s
        if len(d1_times) > 0:
            pd1 = int(np.searchsorted(d1_times, times[t], side="right")) - 1
            if pd1 >= 0:
                d1_b = _htf_bias_from_ema(float(closes[t]), float(d1_e20[pd1]), float(d1_e50[pd1]))
                d1_a = float(d1_adx_arr[pd1])
                d1_s = float(d1_slope_arr[pd1])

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
        tp_dist = float(tp_r) * sl_dist

        dt = datetime.fromtimestamp(int(times[t]), tz=timezone.utc)
        hour_rad = 2.0 * math.pi * (dt.hour + dt.minute / 60.0) / 24.0

        feat_row = [
            pat_conf,
            is_chart_pat,
            dual_aligned,
            is_sweep,
            pat_grp,
            float(direction * htf1_b),
            htf1_a,
            float(direction * htf1_s),
            float(direction * htf2_b),
            htf2_a,
            float(direction * htf2_s),
            float(direction * d1_b),
            d1_a,
            float(direction * d1_s),
            direction * (closes[t] - e20[t]) / atr_val,
            direction * (closes[t] - e50[t]) / atr_val,
            direction * (closes[t] - e200[t]) / atr_val,
            direction * (e20[t] - e20[t - 3]) / atr_val,
            direction * mh_arr[t] / atr_val,
            direction * (rsi14[t] - 50.0) / 50.0,
            float(adx_arr[t]),
            direction * (pdi_arr[t] - mdi_arr[t]) / 50.0,
            er14,
            atr_regime,
            vol_ratio,
            dir_close_pos,
            body_atr,
            rej_wick,
            chop6,
            dir_bb_z,
            dir_donch,
            ret3_atr,
            ret8_atr,
            min(5.0, dist_obstacle),
            min(5.0, dist_ally),
            sl_dist / atr_val,
            spread / atr_val,
            math.sin(hour_rad),
            math.cos(hour_rad),
        ]

        win_y, r_out = _simulate_sniper_outcome(
            direction=direction,
            entry=float(closes[t]),
            sl_dist=sl_dist,
            tp_dist=tp_dist,
            spread=spread,
            highs=highs,
            lows=lows,
            closes=closes,
            start_idx=t,
            horizon=horizon,
        )
        rows.append(feat_row)
        labels.append(win_y)
        r_outcomes.append(r_out)
        sample_times.append(int(times[t]))

    if not rows:
        return (
            pd.DataFrame(columns=EA_FEATURE_NAMES),
            np.array([], dtype=np.int64),
            np.array([], dtype=np.float64),
            np.array([], dtype=np.int64),
        )

    X = pd.DataFrame(rows, columns=EA_FEATURE_NAMES).replace([np.inf, -np.inf], 0.0).fillna(0.0)
    return (
        X,
        np.asarray(labels, dtype=np.int64),
        np.asarray(r_outcomes, dtype=np.float64),
        np.asarray(sample_times, dtype=np.int64),
    )


def extract_pattern_samples_from_df(
    symbol: str,
    tf_str: str,
    df: pd.DataFrame,
    htf_df: pd.DataFrame | None = None,
    *,
    htf2_df: pd.DataFrame | None = None,
    d1_df: pd.DataFrame | None = None,
    spread_override: float | None = None,
    tp_r: float = 1.50,
    horizon: int = 48,
) -> tuple[pd.DataFrame, np.ndarray, np.ndarray]:
    """Extract strictly causal 39-feature Quad-TF rows and outcomes from OHLCV history."""
    X, y, r, _ = extract_pattern_samples_with_times_from_df(
        symbol,
        tf_str,
        df,
        htf_df=htf_df,
        htf2_df=htf2_df,
        d1_df=d1_df,
        spread_override=spread_override,
        tp_r=tp_r,
        horizon=horizon,
    )
    return X, y, r


def build_mt5_meta_dataset(
    pairs: list[tuple[str, str]] | None = None,
    bars_per_pair: int = 10000,
    allow_network: bool = True,
    *,
    tp_r: float = 1.50,
    horizon: int = 48,
    cutoff_date: str | None = None,
    embargo_hours: float = 24.0,
) -> EAMetaDataset:
    """Build zero-leakage chronological train/ES/OOS validation dataset across MT5 pairs.

    When `cutoff_date` (YYYY-MM-DD, inclusive end of embargo day) is given:
      - OOS validation = bars with `time >= cutoff_date + 1 day (00:00 UTC)`
      - Embargo purge  = `[cutoff_next_day - embargo_hours, cutoff_next_day)` dropped completely
      - Training       = bars with `time < cutoff_next_day - embargo_hours`
    """
    feed = MarketDataFeed()
    target_pairs = pairs or DEFAULT_TRAINING_PAIRS

    cutoff_oos_ts: int | None = None
    train_end_ts: int | None = None
    if cutoff_date:
        dt_cut = datetime.strptime(cutoff_date.strip(), "%Y-%m-%d").replace(tzinfo=timezone.utc)
        cutoff_oos_ts = int(dt_cut.timestamp()) + 86400
        train_end_ts = cutoff_oos_ts - int(max(0.0, embargo_hours) * 3600.0)

    tr_X, tr_y, tr_r, tr_es = [], [], [], []
    va_X, va_y, va_r, va_hrs = [], [], [], []
    sources: dict[str, int] = {}

    for sym, tf_str in target_pairs:
        df, src = _fetch_mt5_or_feed(sym, tf_str, bars_per_pair, feed, allow_network=allow_network)
        sources[src] = sources.get(src, 0) + len(df)
        tf_up = tf_str.upper()
        htf1_str = HTF_STR_MAP.get(tf_up, "H1")
        htf2_str = HTF2_STR_MAP.get(tf_up, "H4")

        htf1_df, _ = _fetch_mt5_or_feed(sym, htf1_str, max(1500, bars_per_pair // 2), feed, allow_network=allow_network)
        htf2_df, _ = _fetch_mt5_or_feed(sym, htf2_str, max(1200, bars_per_pair // 3), feed, allow_network=allow_network)
        d1_df, _ = _fetch_mt5_or_feed(sym, "D1", 2500, feed, allow_network=allow_network)

        spec = get_symbol_spec(sym)
        live_spread = _get_live_mt5_spread(sym, spec.typical_spread_points * spec.point) if src == "MT5" else None

        X, y, r, ts_arr = extract_pattern_samples_with_times_from_df(
            sym,
            tf_str,
            df,
            htf_df=htf1_df,
            htf2_df=htf2_df,
            d1_df=d1_df,
            spread_override=live_spread,
            tp_r=tp_r,
            horizon=horizon,
        )
        if len(X) < 25:
            continue

        if cutoff_oos_ts is not None and train_end_ts is not None:
            tr_mask = ts_arr < train_end_ts
            va_mask = ts_arr >= cutoff_oos_ts
            X_tr_i, y_tr_i, r_tr_i = X.loc[tr_mask].reset_index(drop=True), y[tr_mask], r[tr_mask]
            X_va_i, y_va_i, r_va_i = X.loc[va_mask].reset_index(drop=True), y[va_mask], r[va_mask]
            if len(X_tr_i) < 20 or len(X_va_i) < 5:
                continue
            es_cut = max(6, int(len(X_tr_i) * 0.82))
            es_mask = np.zeros(len(X_tr_i), dtype=bool)
            es_mask[es_cut:] = True
            tr_X.append(X_tr_i)
            tr_y.append(y_tr_i)
            tr_r.append(r_tr_i)
            tr_es.append(es_mask)
            va_slice = X_va_i
            va_X.append(va_slice)
            va_y.append(y_va_i)
            va_r.append(r_va_i)
        else:
            split = int(len(X) * 0.75)
            embargo = min(12, max(2, len(X) // 20))
            tr_end = max(10, split - embargo)
            es_cut = max(6, int(tr_end * 0.82))
            es_mask = np.zeros(tr_end, dtype=bool)
            es_mask[es_cut:] = True

            tr_X.append(X.iloc[:tr_end])
            tr_y.append(y[:tr_end])
            tr_r.append(r[:tr_end])
            tr_es.append(es_mask)

            va_slice = X.iloc[split:]
            va_X.append(va_slice)
            va_y.append(y[split:])
            va_r.append(r[split:])

        # Recover exact hour 0..23 cleanly from hour_sin/hour_cos
        angles = np.arctan2(va_slice["hour_sin"].to_numpy(), va_slice["hour_cos"].to_numpy())
        hrs = (np.floor((angles % (2.0 * math.pi)) * 24.0 / (2.0 * math.pi) + 1e-9).astype(np.int64)) % 24
        va_hrs.append(hrs)

    if not tr_X:
        raise ValueError("No pattern setups extracted to train EA AI model")

    return EAMetaDataset(
        X_train=pd.concat(tr_X, ignore_index=True),
        y_train=np.concatenate(tr_y),
        r_train=np.concatenate(tr_r),
        X_val=pd.concat(va_X, ignore_index=True),
        y_val=np.concatenate(va_y),
        r_val=np.concatenate(va_r),
        data_sources=sources,
        train_is_es=np.concatenate(tr_es),
        val_hours=np.concatenate(va_hrs),
    )


def _tree_to_mql5(node: dict[str, Any], indent: str = "   ") -> list[str]:
    if "leaf_value" in node:
        return [f"{indent}return {float(node['leaf_value']):.8f};"]

    feat_idx = int(node["split_feature"])
    thresh = float(node["threshold"])
    dec_type = node.get("decision_type", "<=")
    op = "<=" if dec_type == "<=" else "=="
    left_lines = _tree_to_mql5(node["left_child"], indent + "   ")
    right_lines = _tree_to_mql5(node["right_child"], indent + "   ")

    lines = [f"{indent}if(f[{feat_idx}] {op} {thresh:.8f})"]
    lines.append(f"{indent}{{")
    lines.extend(left_lines)
    lines.append(f"{indent}}}")
    lines.append(f"{indent}else")
    lines.append(f"{indent}{{")
    lines.extend(right_lines)
    lines.append(f"{indent}}}")
    return lines


def _eval_tree_dict(node: dict[str, Any], row: np.ndarray) -> float:
    while "leaf_value" not in node:
        val = float(row[int(node["split_feature"])])
        thresh = float(node["threshold"])
        go_left = (val <= thresh) if node.get("decision_type", "<=") == "<=" else (val == thresh)
        node = node["left_child"] if go_left else node["right_child"]
    return float(node["leaf_value"])


def evaluate_dumped_trees(tree_info: list[dict[str, Any]], X: pd.DataFrame, bias: float = 0.0) -> np.ndarray:
    """Pure Python verification evaluator matching a single MQL5 tree ensemble 1:1."""
    arr = X.to_numpy(dtype=np.float64)
    probs = np.empty(len(arr), dtype=np.float64)
    for i in range(len(arr)):
        raw = bias
        row = arr[i]
        for t in tree_info:
            raw += _eval_tree_dict(t["tree_structure"], row)
        raw = max(-30.0, min(30.0, raw))
        probs[i] = 1.0 / (1.0 + math.exp(-raw))
    return probs


def evaluate_bagged_models(
    models_and_biases: list[tuple[list[dict[str, Any]], float]], X: pd.DataFrame
) -> np.ndarray:
    """Evaluate 5-seed bagged ensemble exactly as exported to MQL5."""
    all_probs = [evaluate_dumped_trees(info, X, bias=b) for info, b in models_and_biases]
    return np.mean(all_probs, axis=0)


def export_trees_to_mqh(
    models_and_biases: list[tuple[list[dict[str, Any]], float]],
    output_path: Path,
    *,
    stats: dict[str, Any],
) -> None:
    """Write native MQL5 header `AuraQuant_TrainedAI.mqh` with 5-seed bagged decision trees & calibrated cutoffs."""
    output_path.parent.mkdir(parents=True, exist_ok=True)
    n_feats = len(EA_FEATURE_NAMES)
    total_trees = sum(len(info) for info, _ in models_and_biases)

    lines: list[str] = [
        "//+------------------------------------------------------------------+",
        "//|                                      AuraQuant_TrainedAI.mqh     |",
        "//|  Auto-generated 5-Seed Bagged LightGBM v5.0 trained on MT5 bars  |",
        "//+------------------------------------------------------------------+",
        "#ifndef __AURAQUANT_TRAINED_AI_MQH__",
        "#define __AURAQUANT_TRAINED_AI_MQH__",
        "",
        f'#define AQ_AI_TRAINED_AT      "{stats["trained_at_iso"]}"',
        f'#define AQ_AI_CUTOFF_DATE     "{stats.get("cutoff_date", "rolling_75_25")}"',
        f"#define AQ_AI_LABEL_TP_R      {float(stats.get('label_tp_r', 1.50)):.2f}",
        f"#define AQ_AI_TRAIN_SAMPLES   {stats['train_samples']}",
        f"#define AQ_AI_OOS_SAMPLES     {stats['val_samples']}",
        f"#define AQ_AI_OOS_RAW_WR      {stats['oos_raw_winrate']:.4f}",
        f"#define AQ_AI_OOS_AI_WR       {stats['oos_ai_winrate']:.4f}",
        f"#define AQ_AI_OOS_AI_PF       {stats['oos_ai_pf']:.4f}",
        f"#define AQ_AI_THR_GRADE_B     {stats['thr_grade_b']:.6f}",
        f"#define AQ_AI_THR_GRADE_A     {stats['thr_grade_a']:.6f}",
        f"#define AQ_AI_THR_GRADE_AP    {stats['thr_grade_ap']:.6f}",
        f"#define AQ_AI_NUM_MODELS      {len(models_and_biases)}",
        f"#define AQ_AI_NUM_TREES       {total_trees}",
        f"#define AQ_AI_NUM_FEATURES    {n_feats}",
        "",
    ]

    for m_idx, (_, bias) in enumerate(models_and_biases):
        lines.append(f"#define AQ_AI_RAW_BIAS_{m_idx}      {bias:.10f}")
    lines.append("")

    for m_idx, (tree_info, _) in enumerate(models_and_biases):
        prefix = "AQ_Tree_" if m_idx == 0 else f"AQ_M{m_idx}_Tree_"
        for t_idx, t in enumerate(tree_info):
            lines.append(f"double {prefix}{t_idx}(const double &f[])")
            lines.append("{")
            lines.extend(_tree_to_mql5(t["tree_structure"], "   "))
            lines.append("}")
            lines.append("")

        lines.append(f"double AQ_PredictModel_{m_idx}(const double &f[])")
        lines.append("{")
        lines.append(f"   double raw = AQ_AI_RAW_BIAS_{m_idx};")
        for t_idx in range(len(tree_info)):
            lines.append(f"   raw += {prefix}{t_idx}(f);")
        lines.append("   if(raw > 30.0) raw = 30.0;")
        lines.append("   if(raw < -30.0) raw = -30.0;")
        lines.append("   return 1.0 / (1.0 + MathExp(-raw));")
        lines.append("}")
        lines.append("")

    sum_expr = " + ".join(f"AQ_PredictModel_{m_idx}(f)" for m_idx in range(len(models_and_biases)))
    lines.append("double AQ_PredictWinProb(const double &f[])")
    lines.append("{")
    lines.append(f"   if(ArraySize(f) < {n_feats}) return 0.50;")
    lines.append(f"   return ({sum_expr}) / {float(len(models_and_biases)):.1f};")
    lines.append("}")
    lines.append("")
    lines.append("#endif")
    lines.append("")

    output_path.write_text("\n".join(lines), encoding="utf-8")


def train_and_export_mt5_ai(
    output_mqh: Path,
    *,
    pairs: list[tuple[str, str]] | None = None,
    bars_per_pair: int = 10000,
    allow_network: bool = True,
    tp_r: float = 1.50,
    horizon: int = 48,
    cutoff_date: str | None = None,
    embargo_hours: float = 24.0,
) -> dict[str, Any]:
    if lgb is None:
        raise RuntimeError("lightgbm is required to train MT5 AI model")

    ds = build_mt5_meta_dataset(
        pairs=pairs,
        bars_per_pair=bars_per_pair,
        allow_network=allow_network,
        tp_r=tp_r,
        horizon=horizon,
        cutoff_date=cutoff_date,
        embargo_hours=embargo_hours,
    )

    min_child = min(55, max(10, len(ds.X_train) // 15))
    seeds = [42, 101, 777, 2026, 9001]
    clf_models: list[Any] = []
    models_and_biases: list[tuple[list[dict[str, Any]], float]] = []

    for seed in seeds:
        model = lgb.LGBMClassifier(
            objective="binary",
            n_estimators=110,
            learning_rate=0.030,
            max_depth=4,
            num_leaves=12,
            min_child_samples=min_child,
            subsample=0.75,
            subsample_freq=1,
            colsample_bytree=0.70,
            reg_alpha=2.5,
            reg_lambda=6.0,
            random_state=seed,
            verbose=-1,
        )
        model.fit(ds.X_train, ds.y_train)
        dumped = model.booster_.dump_model()
        tree_info = dumped["tree_info"]

        lgb_raw = model.booster_.predict(ds.X_val, raw_score=True)
        tree_only_probs = evaluate_dumped_trees(tree_info, ds.X_val, bias=0.0)
        clipped = np.clip(tree_only_probs, 1e-12, 1.0 - 1e-12)
        tree_only_raw = np.log(clipped / (1.0 - clipped))
        bias = float(np.median(lgb_raw - tree_only_raw)) if len(lgb_raw) > 0 else 0.0

        clf_models.append(model)
        models_and_biases.append((tree_info, bias))

    verified_probs = evaluate_bagged_models(models_and_biases, ds.X_val)
    lgb_probs = np.mean([m.predict_proba(ds.X_val)[:, 1] for m in clf_models], axis=0)
    parity_err = float(np.max(np.abs(verified_probs - lgb_probs)))

    raw_wr = float(np.mean(ds.r_val > 0.0))
    raw_wins = ds.r_val[ds.r_val > 0]
    raw_losses = ds.r_val[ds.r_val < 0]
    raw_pf = float(np.sum(raw_wins) / max(abs(np.sum(raw_losses)), 1e-9))

    # Calibrate probability cutoffs strictly on train_is_es tail (ZERO leakage from X_val!)
    es_mask = ds.train_is_es if len(ds.train_is_es) == len(ds.X_train) else np.zeros(len(ds.X_train), dtype=bool)
    X_cal = ds.X_train.loc[es_mask] if int(np.sum(es_mask)) >= 30 else ds.X_train
    cal_probs = evaluate_bagged_models(models_and_biases, X_cal)
    cal_cand_mask = (
        (X_cal["dir_htf1_align"].to_numpy() == 1.0)
        & (X_cal["dir_htf2_align"].to_numpy() == 1.0)
        & (X_cal["dir_d1_align"].to_numpy() == 1.0)
        & (X_cal["htf1_adx"].to_numpy() >= 20.0)
        & (X_cal["htf2_adx"].to_numpy() >= 18.0)
        & (X_cal["body_atr"].to_numpy() <= 1.45)
        & (X_cal["dir_ret3_atr"].to_numpy() <= 2.20)
    )
    p_cal = cal_probs[cal_cand_mask] if int(np.sum(cal_cand_mask)) >= 25 else cal_probs
    if len(p_cal) >= 20:
        thr_b = round(float(np.percentile(p_cal, 75)), 6)
        thr_a = round(float(np.percentile(p_cal, 91)), 6)
        thr_ap = round(float(np.percentile(p_cal, 98)), 6)
    else:
        thr_b, thr_a, thr_ap = 0.50, 0.52, 0.54

    # Strict Unseen OOS Evaluation on Quad-TF + HTF-ADX + No-Climax + No-Rollover Candidates
    hrs_ok = np.ones(len(ds.X_val), dtype=bool)
    if len(ds.val_hours) == len(ds.X_val):
        hrs_ok = (ds.val_hours != 0) & (ds.val_hours != 3)

    cand_mask = (
        (ds.X_val["dir_htf1_align"].to_numpy() == 1.0)
        & (ds.X_val["dir_htf2_align"].to_numpy() == 1.0)
        & (ds.X_val["dir_d1_align"].to_numpy() == 1.0)
        & (ds.X_val["htf1_adx"].to_numpy() >= 20.0)
        & (ds.X_val["htf2_adx"].to_numpy() >= 18.0)
        & (ds.X_val["body_atr"].to_numpy() <= 1.45)
        & (ds.X_val["dir_ret3_atr"].to_numpy() <= 2.20)
        & hrs_ok
    )

    if int(np.sum(cand_mask)) >= 25:
        ai_mask = cand_mask & (verified_probs >= thr_b)
        ap_mask = cand_mask & (verified_probs >= thr_ap)
    else:
        ai_mask = verified_probs >= thr_b
        if int(np.sum(ai_mask)) < 5:
            ai_mask = np.ones(len(ds.X_val), dtype=bool)
        ap_mask = ai_mask

    if int(np.sum(ai_mask)) > 0:
        ai_r = ds.r_val[ai_mask]
        ai_wr = float(np.mean(ai_r > 0.0))
        ai_pf = float(np.sum(ai_r[ai_r > 0]) / max(abs(np.sum(ai_r[ai_r < 0])), 1e-9))
        ai_exp = float(np.mean(ai_r))
    else:
        ai_wr, ai_pf, ai_exp = raw_wr, raw_pf, float(np.mean(ds.r_val))

    if int(np.sum(ap_mask)) > 0:
        ap_r = ds.r_val[ap_mask]
        ap_wr = float(np.mean(ap_r > 0.0))
        ap_pf = float(np.sum(ap_r[ap_r > 0]) / max(abs(np.sum(ap_r[ap_r < 0])), 1e-9))
    else:
        ap_wr, ap_pf = ai_wr, ai_pf

    stats: dict[str, Any] = {
        "trained_at_iso": datetime.now(timezone.utc).strftime("%Y-%m-%d %H:%M UTC"),
        "cutoff_date": cutoff_date or "rolling_75_25",
        "label_tp_r": float(tp_r),
        "label_horizon": int(horizon),
        "data_sources": ds.data_sources,
        "train_samples": int(len(ds.X_train)),
        "val_samples": int(len(ds.X_val)),
        "num_models": len(models_and_biases),
        "num_trees": sum(len(info) for info, _ in models_and_biases),
        "parity_max_diff": parity_err,
        "oos_raw_winrate": round(raw_wr, 4),
        "oos_raw_pf": round(raw_pf, 3),
        "thr_grade_b": thr_b,
        "thr_grade_a": thr_a,
        "thr_grade_ap": thr_ap,
        "oos_ai_trades": int(np.sum(ai_mask)),
        "oos_ai_winrate": round(ai_wr, 4),
        "oos_ai_pf": round(ai_pf, 3),
        "oos_ai_expectancy_r": round(ai_exp, 3),
        "oos_grade_ap_trades": int(np.sum(ap_mask)),
        "oos_grade_ap_winrate": round(ap_wr, 4),
        "oos_grade_ap_pf": round(ap_pf, 3),
    }

    export_trees_to_mqh(models_and_biases, output_mqh, stats=stats)
    return stats
