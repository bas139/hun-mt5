"""Triple-barrier forward labeling and embargoed chronological split for zero-leakage ML training."""

from __future__ import annotations

import numpy as np
import pandas as pd

from src.ml.indicators import atr_series


def create_triple_barrier_labels(
    df: pd.DataFrame,
    horizon: int = 16,
    tp_atr_mult: float = 2.0,
    sl_atr_mult: float = 1.25,
) -> pd.Series:
    """
    Create 3-class triple-barrier target labels:
      0 = SELL (bearish barrier hit first)
      1 = HOLD (no decisive move / ambiguous)
      2 = BUY  (bullish barrier hit first)
    """
    n = len(df)
    labels = np.ones(n, dtype=np.int64)
    highs = df["high"].to_numpy(dtype=np.float64)
    lows = df["low"].to_numpy(dtype=np.float64)
    closes = df["close"].to_numpy(dtype=np.float64)
    atr = atr_series(df["high"], df["low"], df["close"], 14).to_numpy(dtype=np.float64)

    for i in range(0, max(0, n - horizon)):
        entry = closes[i]
        cur_atr = max(atr[i], 1e-9)
        up_tp = entry + tp_atr_mult * cur_atr
        dn_tp = entry - tp_atr_mult * cur_atr
        up_sl = entry + sl_atr_mult * cur_atr
        dn_sl = entry - sl_atr_mult * cur_atr

        long_win_bar: int | None = None
        short_win_bar: int | None = None

        # Evaluate long barrier race
        for j in range(i + 1, i + horizon + 1):
            hit_sl = lows[j] <= dn_sl
            hit_tp = highs[j] >= up_tp
            if hit_sl:
                break
            if hit_tp:
                long_win_bar = j
                break

        # Evaluate short barrier race
        for j in range(i + 1, i + horizon + 1):
            hit_sl = highs[j] >= up_sl
            hit_tp = lows[j] <= dn_tp
            if hit_sl:
                break
            if hit_tp:
                short_win_bar = j
                break

        if long_win_bar is not None and short_win_bar is None:
            labels[i] = 2  # BUY
        elif short_win_bar is not None and long_win_bar is None:
            labels[i] = 0  # SELL
        elif long_win_bar is not None and short_win_bar is not None:
            if long_win_bar < short_win_bar:
                labels[i] = 2
            elif short_win_bar < long_win_bar:
                labels[i] = 0
            else:
                labels[i] = 1
        else:
            labels[i] = 1

    # Tail `horizon` bars cannot form full forward labels
    if n > horizon:
        labels[-horizon:] = -1
    else:
        labels[:] = -1
    return pd.Series(labels, index=df.index, name="label")


def chronological_embargo_split(
    n_samples: int,
    train_ratio: float = 0.75,
    embargo: int = 16,
) -> tuple[np.ndarray, np.ndarray]:
    """Return non-overlapping chronological train and validation index arrays."""
    split_idx = int(n_samples * train_ratio)
    train_end = max(1, split_idx - embargo)
    val_start = min(n_samples, split_idx)
    train_idx = np.arange(0, train_end, dtype=np.int64)
    val_idx = np.arange(val_start, n_samples, dtype=np.int64)
    return train_idx, val_idx
