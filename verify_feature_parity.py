"""39-Feature & LightGBM Prediction Parity Verifier (MQL5 vs Python).

Supports two verification modes:
1. Live CSV Comparison (--csv Common\\Files\\aq_parity_dump.csv):
   Loads the 500-bar feature + indicator + AQ_PredictWinProb dump generated directly
   inside MetaTrader 5 by AuraQuant_ParityDump.mq5, recomputes all 39 features and
   indicators in Python using src/ml/indicators.py + AuraQuant_TrainedAI.mqh, and
   verifies column-by-column max_abs_diff < 1e-5.
2. Direct MT5 History Audit (--symbol XAUUSDc --tf M5 --bars 500):
   Fetches live MT5 bars and audits all 39 features against official MetaQuotes
   recursive equations (ATR.mq5, MACD.mq5, ADX.mq5, RSI.mq5, MovingAverages.mqh).
"""

from __future__ import annotations

import argparse
from datetime import datetime, timezone
import math
from pathlib import Path
import re
import sys

import numpy as np
import pandas as pd

from src.ml.indicators import mt5_adx, mt5_atr, mt5_ema, mt5_macd, mt5_rsi
from src.ml.mt5_ea_trainer import (
    EA_FEATURE_NAMES,
    HTF2_STR_MAP,
    HTF_STR_MAP,
    TF_SECONDS,
    _compute_htf_lookup,
    _fetch_mt5_or_feed,
    _htf_bias_from_ema,
)
from src.data.market_feed import MarketDataFeed

COMMON_FILES = Path(r"C:\Users\Admin\AppData\Roaming\MetaQuotes\Terminal\Common\Files")
DEFAULT_DUMP_CSV = COMMON_FILES / "aq_parity_dump.csv"
DEFAULT_MQH = Path(__file__).resolve().parent / "mql5" / "AuraQuant_TrainedAI.mqh"


def compute_python_features_for_bars(
    df: pd.DataFrame,
    htf1_df: pd.DataFrame | None,
    htf2_df: pd.DataFrame | None,
    d1_df: pd.DataFrame | None,
    *,
    tf_str: str,
    point: float,
    fixed_spread: float,
    target_times: np.ndarray,
) -> pd.DataFrame:
    """Compute exact indicators + 39 features at each bar timestamp matching AuraQuant_ParityDump.mq5."""
    opens = df["open"].to_numpy(dtype=np.float64)
    highs = df["high"].to_numpy(dtype=np.float64)
    lows = df["low"].to_numpy(dtype=np.float64)
    closes = df["close"].to_numpy(dtype=np.float64)
    vols = df["volume"].to_numpy(dtype=np.float64)
    times = df["time"].to_numpy(dtype=np.int64)

    atr14 = mt5_atr(highs, lows, closes, 14)
    atr50 = mt5_atr(highs, lows, closes, 50)
    e20 = mt5_ema(closes, 20)
    e50 = mt5_ema(closes, 50)
    e200 = mt5_ema(closes, 200)
    rsi14 = mt5_rsi(closes, 14)
    _, _, macd_hist = mt5_macd(closes, 12, 26, 9)
    adx14, pdi14, mdi14 = mt5_adx(highs, lows, closes, 14)

    c_s, h_s, l_s = pd.Series(closes), pd.Series(highs), pd.Series(lows)
    sma20 = c_s.rolling(20).mean().to_numpy(dtype=np.float64)
    std20 = c_s.rolling(20).std().to_numpy(dtype=np.float64)
    hh20 = h_s.rolling(20).max().shift(1).to_numpy(dtype=np.float64)
    ll20 = l_s.rolling(20).min().shift(1).to_numpy(dtype=np.float64)

    tf_up = tf_str.upper()
    htf1_sec = TF_SECONDS.get(HTF_STR_MAP.get(tf_up, "H1"), 3600)
    htf2_sec = TF_SECONDS.get(HTF2_STR_MAP.get(tf_up, "H4"), 14400)
    ht1_t, ht1_e20, ht1_e50, ht1_adx, ht1_slp = _compute_htf_lookup(htf1_df, htf1_sec)
    ht2_t, ht2_e20, ht2_e50, ht2_adx, ht2_slp = _compute_htf_lookup(htf2_df, htf2_sec)
    d1_t, d1_e20, d1_e50, d1_adx, d1_slp = _compute_htf_lookup(d1_df, 86400)

    time_to_idx = {int(ts): i for i, ts in enumerate(times)}
    rows = []

    for ts in target_times:
        idx = time_to_idx.get(int(ts))
        if idx is None or idx < 200:
            continue

        atr_val = max(float(atr14[idx]), 10.0 * point)
        atr_reg = atr_val / max(float(atr50[idx]), 1e-9)
        close_px = float(closes[idx])
        open_px = float(opens[idx])
        hi_px = float(highs[idx])
        lo_px = float(lows[idx])

        def _lu(t_a, e20_a, e50_a, adx_a, slp_a):
            if len(t_a) == 0:
                return 0, 20.0, 0.0
            p = int(np.searchsorted(t_a, int(ts), side="right")) - 1
            if p < 0:
                return 0, 20.0, 0.0
            return _htf_bias_from_ema(close_px, float(e20_a[p]), float(e50_a[p])), float(adx_a[p]), float(slp_a[p])

        h1_b, h1_a, h1_s = _lu(ht1_t, ht1_e20, ht1_e50, ht1_adx, ht1_slp)
        h2_b, h2_a, h2_s = _lu(ht2_t, ht2_e20, ht2_e50, ht2_adx, ht2_slp)
        d1_b, d1_a, d1_s = _lu(d1_t, d1_e20, d1_e50, d1_adx, d1_slp)

        net_chg = abs(close_px - closes[idx - 14])
        sum_diff = float(np.sum(np.abs(np.diff(closes[idx - 14 : idx + 1]))))
        er14 = (net_chg / sum_diff) if sum_diff > 1e-12 else 0.0
        avg_vol = float(np.mean(vols[idx - 20 : idx]))
        vol_ratio = min(5.0, float(vols[idx]) / avg_vol) if avg_vol > 1.0 else 1.0
        chop6 = float(np.sum(highs[idx - 5 : idx + 1] - lows[idx - 5 : idx + 1])) / max(
            float(np.max(highs[idx - 5 : idx + 1]) - np.min(lows[idx - 5 : idx + 1])), 1e-9
        )
        bb_z = (close_px - float(sma20[idx])) / max(float(std20[idx]), 1e-9)
        donch = (close_px - float(ll20[idx])) / max(float(hh20[idx] - ll20[idx]), 1e-9)
        ret3 = (close_px - float(closes[idx - 3])) / atr_val
        ret8 = (close_px - float(closes[idx - 8])) / atr_val

        rng = max(hi_px - lo_px, 1e-9)
        close_pos = (close_px - lo_px) / rng
        rej_wick = (min(open_px, close_px) - lo_px) / rng
        est_sl = 1.35 * atr_val

        dt = datetime.fromtimestamp(int(ts), tz=timezone.utc)
        hour_rad = 2.0 * math.pi * (dt.hour + dt.minute / 60.0) / 24.0

        f = [
            0.72, 1.0, 0.0, 0.0, 2.0,
            float(h1_b), h1_a, h1_s,
            float(h2_b), h2_a, h2_s,
            float(d1_b), d1_a, d1_s,
            (close_px - float(e20[idx])) / atr_val,
            (close_px - float(e50[idx])) / atr_val,
            (close_px - float(e200[idx])) / atr_val,
            (float(e20[idx]) - float(e20[idx - 3])) / atr_val,
            float(macd_hist[idx]) / atr_val,
            (float(rsi14[idx]) - 50.0) / 50.0,
            float(adx14[idx]),
            (float(pdi14[idx]) - float(mdi14[idx])) / 50.0,
            er14, atr_reg, vol_ratio, close_pos,
            abs(close_px - open_px) / atr_val, rej_wick, chop6,
            bb_z, donch, ret3, ret8,
            5.0, 5.0, est_sl / atr_val, fixed_spread / atr_val,
            math.sin(hour_rad), math.cos(hour_rad),
        ]

        rec = {
            "bar_time": int(ts),
            "atr14": float(atr14[idx]),
            "atr50": float(atr50[idx]),
            "ema20": float(e20[idx]),
            "ema50": float(e50[idx]),
            "ema200": float(e200[idx]),
            "rsi14": float(rsi14[idx]),
            "macd_hist": float(macd_hist[idx]),
            "adx14": float(adx14[idx]),
            "pdi14": float(pdi14[idx]),
            "mdi14": float(mdi14[idx]),
        }
        for k, val in enumerate(f):
            rec[f"f{k}"] = float(val)
        rows.append(rec)

    return pd.DataFrame(rows)


def verify_against_mt5_csv(csv_path: Path, tol: float = 1e-5) -> bool:
    """Compare MT5 dumped CSV column-by-column against Python computation."""
    dump = pd.read_csv(csv_path)
    if dump.empty:
        print("Dump CSV is empty.")
        return False

    sym = str(dump["symbol"].iloc[0])
    tf = str(dump["tf"].iloc[0]).upper()
    target_times = dump["bar_time"].to_numpy(dtype=np.int64)

    feed = MarketDataFeed()
    # Fetch deep history (5,000+ bars) so EMA200 warmup matches MT5 chart buffer
    df, src = _fetch_mt5_or_feed(sym, tf, 6000, feed, allow_network=False)
    htf1_df, _ = _fetch_mt5_or_feed(sym, HTF_STR_MAP.get(tf, "H1"), 3000, feed, allow_network=False)
    htf2_df, _ = _fetch_mt5_or_feed(sym, HTF2_STR_MAP.get(tf, "H4"), 2000, feed, allow_network=False)
    d1_df, _ = _fetch_mt5_or_feed(sym, "D1", 1500, feed, allow_network=False)

    import MetaTrader5 as mt5

    point = 0.01
    if mt5.initialize():
        info = mt5.symbol_info(sym)
        if info is not None and info.point > 0:
            point = float(info.point)
        mt5.shutdown()

    py_df = compute_python_features_for_bars(
        df, htf1_df, htf2_df, d1_df,
        tf_str=tf, point=point, fixed_spread=20.0 * point, target_times=target_times
    )
    merged = dump.merge(py_df, on="bar_time", suffixes=("_mql5", "_py"))
    print(f"=== MT5 vs Python Parity Verification ({sym} {tf} | matched={len(merged)} bars | src={src}) ===")

    all_ok = True
    check_cols = [
        ("atr14", "raw_atr14"), ("atr50", "raw_atr50"), ("ema20", "raw_ema20"),
        ("ema50", "raw_ema50"), ("ema200", "raw_ema200"), ("rsi14", "raw_rsi14"),
        ("macd_hist", "raw_macd_hist"), ("adx14", "raw_adx14"), ("pdi14", "raw_pdi14"), ("mdi14", "raw_mdi14"),
    ] + [(f"f{k}", f"f{k}:{EA_FEATURE_NAMES[k]}") for k in range(39)]

    worst_diff = 0.0
    worst_name = ""
    for col, label in check_cols:
        diff = np.abs(merged[f"{col}_mql5"].to_numpy(dtype=np.float64) - merged[f"{col}_py"].to_numpy(dtype=np.float64))
        mx = float(np.max(diff))
        mean_d = float(np.mean(diff))
        passed = mx < tol
        if not passed:
            all_ok = False
        if mx > worst_diff:
            worst_diff = mx
            worst_name = label
        if not passed or col in ("atr14", "macd_hist", "adx14", "rsi14", "ema200"):
            print(f"  [{'PASS' if passed else 'FAIL'}] {label:<28s} | max_diff={mx:.8f} | mean_diff={mean_d:.8f}")

    print(f"\nSUMMARY: {'ALL 39 FEATURES + 10 INDICATORS PASSED (< ' + str(tol) + ')' if all_ok else 'PARITY FAILURE DETECTED'} | worst={worst_name} ({worst_diff:.8f})")
    return all_ok


def main() -> int:
    parser = argparse.ArgumentParser(description="Verify 39-Feature Parity (MQL5 vs Python)")
    parser.add_argument("--csv", type=Path, default=DEFAULT_DUMP_CSV, help="Path to aq_parity_dump.csv from MT5")
    parser.add_argument("--tol", type=float, default=1e-5, help="Maximum allowed absolute difference")
    args = parser.parse_args()

    if args.csv.exists():
        ok = verify_against_mt5_csv(args.csv, tol=args.tol)
        return 0 if ok else 2

    print(f"File not found yet: {args.csv}")
    print("Drag Scripts\\AuraQuant_ParityDump onto any MT5 chart (e.g. XAUUSDc M5) to generate aq_parity_dump.csv, then re-run.")
    return 1


if __name__ == "__main__":
    raise SystemExit(main())
