"""Causal ML feature engineering combining chart pattern geometry and market structure indicators."""

from __future__ import annotations

import numpy as np
import pandas as pd

from src.ml.indicators import (
    adx_indicators,
    atr_series,
    bollinger_bands,
    ema,
    macd,
    rsi,
    stochastic,
)
from src.patterns.detector import PatternDetector

PATTERN_FEATURE_COLUMNS = [
    "chart_bull_score",
    "chart_bear_score",
    "candle_bull_score",
    "candle_bear_score",
    "pattern_net_bias",
    "pattern_rr_potential",
    "dist_to_support_atr",
    "dist_to_resistance_atr",
    "sr_support_strength",
    "sr_resistance_strength",
]

TECH_FEATURE_COLUMNS = [
    "ema20_dist_atr",
    "ema50_dist_atr",
    "ema200_dist_atr",
    "ema20_slope_atr",
    "ema50_slope_atr",
    "rsi14",
    "rsi_delta3",
    "macd_hist_atr",
    "adx14",
    "plus_di",
    "minus_di",
    "bb_width",
    "bb_pct_b",
    "stoch_k",
    "stoch_d",
    "atr_pct",
    "body_ratio",
    "upper_wick_ratio",
    "lower_wick_ratio",
    "roc5",
    "roc14",
    "vol_zscore",
    "hour_sin",
    "hour_cos",
    "dow_sin",
    "dow_cos",
]

FEATURE_COLUMNS = PATTERN_FEATURE_COLUMNS + TECH_FEATURE_COLUMNS


def build_feature_dataframe(
    df: pd.DataFrame,
    pattern_detector: PatternDetector | None = None,
    pattern_features_df: pd.DataFrame | None = None,
) -> pd.DataFrame:
    """Build strictly causal feature matrix aligned row-for-row with `df`."""
    detector = pattern_detector or PatternDetector()
    pat_df = (
        pattern_features_df
        if pattern_features_df is not None
        else detector.compute_historical_pattern_features(df)
    )

    opens = df["open"].astype("float64")
    highs = df["high"].astype("float64")
    lows = df["low"].astype("float64")
    closes = df["close"].astype("float64")
    vols = df["volume"].astype("float64")
    times = df["time"].astype("int64")

    atr = atr_series(highs, lows, closes, 14)
    ema20 = ema(closes, 20)
    ema50 = ema(closes, 50)
    ema200 = ema(closes, 200)
    rsi14 = rsi(closes, 14)
    _, _, macd_hist = macd(closes)
    adx14, plus_di, minus_di = adx_indicators(highs, lows, closes, 14)
    bb_up, bb_mid, bb_low = bollinger_bands(closes, 20, 2.0)
    stoch_k, stoch_d = stochastic(highs, lows, closes, 14, 3)

    bar_range = (highs - lows).clip(lower=1e-9)
    body = (closes - opens)
    upper_wick = highs - pd.concat([opens, closes], axis=1).max(axis=1)
    lower_wick = pd.concat([opens, closes], axis=1).min(axis=1) - lows

    vol_mean = vols.rolling(20, min_periods=1).mean()
    vol_std = vols.rolling(20, min_periods=1).std().fillna(1.0).clip(lower=1e-6)

    dt = pd.to_datetime(times, unit="s", utc=True)
    hour = dt.dt.hour.astype("float64") + dt.dt.minute.astype("float64") / 60.0
    dow = dt.dt.day_of_week.astype("float64")

    tech = pd.DataFrame(
        {
            "ema20_dist_atr": (closes - ema20) / atr,
            "ema50_dist_atr": (closes - ema50) / atr,
            "ema200_dist_atr": (closes - ema200) / atr,
            "ema20_slope_atr": (ema20 - ema20.shift(3).fillna(ema20)) / atr,
            "ema50_slope_atr": (ema50 - ema50.shift(5).fillna(ema50)) / atr,
            "rsi14": rsi14,
            "rsi_delta3": rsi14 - rsi14.shift(3).fillna(rsi14),
            "macd_hist_atr": macd_hist / atr,
            "adx14": adx14,
            "plus_di": plus_di,
            "minus_di": minus_di,
            "bb_width": (bb_up - bb_low) / bb_mid.clip(lower=1e-9),
            "bb_pct_b": (closes - bb_low) / (bb_up - bb_low).clip(lower=1e-9),
            "stoch_k": stoch_k,
            "stoch_d": stoch_d,
            "atr_pct": atr / closes.clip(lower=1e-9),
            "body_ratio": body / bar_range,
            "upper_wick_ratio": upper_wick / bar_range,
            "lower_wick_ratio": lower_wick / bar_range,
            "roc5": closes.pct_change(5).fillna(0.0),
            "roc14": closes.pct_change(14).fillna(0.0),
            "vol_zscore": ((vols - vol_mean) / vol_std).clip(-4.0, 4.0),
            "hour_sin": np.sin(2.0 * np.pi * hour / 24.0),
            "hour_cos": np.cos(2.0 * np.pi * hour / 24.0),
            "dow_sin": np.sin(2.0 * np.pi * dow / 7.0),
            "dow_cos": np.cos(2.0 * np.pi * dow / 7.0),
        },
        index=df.index,
    )

    combined = pd.concat([pat_df[PATTERN_FEATURE_COLUMNS], tech], axis=1)
    combined = combined.replace([np.inf, -np.inf], 0.0).fillna(0.0)
    return combined[FEATURE_COLUMNS]
