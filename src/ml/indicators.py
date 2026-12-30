"""Pure numpy/pandas causal technical indicators."""

from __future__ import annotations

import numpy as np
import pandas as pd


def ema(series: pd.Series, period: int) -> pd.Series:
    return series.ewm(span=max(1, period), adjust=False).mean()


def atr_series(high: pd.Series, low: pd.Series, close: pd.Series, period: int = 14) -> pd.Series:
    prev_close = close.shift(1).fillna(close)
    tr = pd.concat(
        [
            (high - low).abs(),
            (high - prev_close).abs(),
            (low - prev_close).abs(),
        ],
        axis=1,
    ).max(axis=1)
    return tr.ewm(alpha=1.0 / max(1, period), adjust=False).mean().clip(lower=1e-9)


def rsi(close: pd.Series, period: int = 14) -> pd.Series:
    delta = close.diff().fillna(0.0)
    gain = delta.clip(lower=0.0)
    loss = (-delta).clip(lower=0.0)
    avg_gain = gain.ewm(alpha=1.0 / period, adjust=False).mean()
    avg_loss = loss.ewm(alpha=1.0 / period, adjust=False).mean().clip(lower=1e-9)
    rs = avg_gain / avg_loss
    return 100.0 - (100.0 / (1.0 + rs))


def macd(close: pd.Series, fast: int = 12, slow: int = 26, signal: int = 9) -> tuple[pd.Series, pd.Series, pd.Series]:
    macd_line = ema(close, fast) - ema(close, slow)
    signal_line = ema(macd_line, signal)
    hist = macd_line - signal_line
    return macd_line, signal_line, hist


def bollinger_bands(close: pd.Series, period: int = 20, std_mult: float = 2.0) -> tuple[pd.Series, pd.Series, pd.Series]:
    mid = close.rolling(period, min_periods=1).mean()
    std = close.rolling(period, min_periods=1).std().fillna(0.0)
    upper = mid + std_mult * std
    lower = mid - std_mult * std
    return upper, mid, lower


def adx_indicators(
    high: pd.Series, low: pd.Series, close: pd.Series, period: int = 14
) -> tuple[pd.Series, pd.Series, pd.Series]:
    up_move = high.diff().fillna(0.0)
    dn_move = (-low.diff()).fillna(0.0)
    plus_dm = pd.Series(np.where((up_move > dn_move) & (up_move > 0), up_move, 0.0), index=close.index)
    minus_dm = pd.Series(np.where((dn_move > up_move) & (dn_move > 0), dn_move, 0.0), index=close.index)

    atr = atr_series(high, low, close, period)
    plus_di = 100.0 * (plus_dm.ewm(alpha=1.0 / period, adjust=False).mean() / atr)
    minus_di = 100.0 * (minus_dm.ewm(alpha=1.0 / period, adjust=False).mean() / atr)
    dx = 100.0 * ((plus_di - minus_di).abs() / (plus_di + minus_di).clip(lower=1e-9))
    adx = dx.ewm(alpha=1.0 / period, adjust=False).mean()
    return adx, plus_di, minus_di


def stochastic(
    high: pd.Series, low: pd.Series, close: pd.Series, k_period: int = 14, d_period: int = 3
) -> tuple[pd.Series, pd.Series]:
    lowest = low.rolling(k_period, min_periods=1).min()
    highest = high.rolling(k_period, min_periods=1).max()
    denom = (highest - lowest).clip(lower=1e-9)
    k = 100.0 * (close - lowest) / denom
    d = k.rolling(d_period, min_periods=1).mean()
    return k, d


# ---------------------------------------------------------------------------
# Official MetaTrader 5 Built-in Indicator Parity Functions
# Bit-for-bit parity with MetaQuotes ATR.mq5, MACD.mq5, ADX.mq5, RSI.mq5, iMA
# ---------------------------------------------------------------------------

def mt5_ema(values: np.ndarray, period: int) -> np.ndarray:
    """Match MT5 iMA(..., MODE_EMA) / ExponentialMAOnBuffer exactly."""
    arr = np.asarray(values, dtype=np.float64)
    n = len(arr)
    out = np.zeros(n, dtype=np.float64)
    p = max(1, int(period))
    if n == 0:
        return out
    if n < p:
        return arr.copy()

    out[p - 1] = float(np.mean(arr[:p]))
    pr = 2.0 / (p + 1.0)
    for i in range(p, n):
        out[i] = arr[i] * pr + out[i - 1] * (1.0 - pr)
    if p > 1:
        out[: p - 1] = out[p - 1]
    return out


def mt5_atr(high: np.ndarray, low: np.ndarray, close: np.ndarray, period: int = 14) -> np.ndarray:
    """Match MT5 built-in iATR (ATR.mq5: exact SMA of True Range)."""
    h = np.asarray(high, dtype=np.float64)
    l = np.asarray(low, dtype=np.float64)
    c = np.asarray(close, dtype=np.float64)
    n = len(c)
    p = max(1, int(period))
    out = np.full(n, 1e-9, dtype=np.float64)
    if n <= p:
        return np.maximum(h - l, 1e-9)

    tr = np.zeros(n, dtype=np.float64)
    tr[1:] = np.maximum(h[1:], c[:-1]) - np.minimum(l[1:], c[:-1])
    out[p] = float(np.sum(tr[1 : p + 1]) / p)
    for i in range(p + 1, n):
        out[i] = out[i - 1] + (tr[i] - tr[i - p]) / p
    out[:p] = out[p]
    return np.maximum(out, 1e-9)


def mt5_macd(
    close: np.ndarray, fast: int = 12, slow: int = 26, signal: int = 9
) -> tuple[np.ndarray, np.ndarray, np.ndarray]:
    """Match MT5 built-in iMACD (MACD.mq5: EMA12 - EMA26, Signal = SMA9)."""
    c = np.asarray(close, dtype=np.float64)
    n = len(c)
    macd_line = mt5_ema(c, fast) - mt5_ema(c, slow)
    sig_line = np.zeros(n, dtype=np.float64)
    s = max(1, int(signal))
    if n >= s:
        sig_line[s - 1] = float(np.mean(macd_line[:s]))
        for i in range(s, n):
            sig_line[i] = sig_line[i - 1] + (macd_line[i] - macd_line[i - s]) / s
    hist = macd_line - sig_line
    return macd_line, sig_line, hist


def mt5_rsi(close: np.ndarray, period: int = 14) -> np.ndarray:
    """Match MT5 built-in iRSI (RSI.mq5: SMA seed + Wilder SMMA)."""
    c = np.asarray(close, dtype=np.float64)
    n = len(c)
    p = max(1, int(period))
    out = np.full(n, 50.0, dtype=np.float64)
    if n <= p:
        return out

    diffs = np.diff(c, prepend=c[0])
    pos = float(np.sum(np.maximum(diffs[1 : p + 1], 0.0)) / p)
    neg = float(np.sum(np.maximum(-diffs[1 : p + 1], 0.0)) / p)
    out[p] = (100.0 - 100.0 / (1.0 + pos / neg)) if neg != 0.0 else (100.0 if pos != 0.0 else 50.0)

    for i in range(p + 1, n):
        d = diffs[i]
        pos = (pos * (p - 1) + (d if d > 0.0 else 0.0)) / p
        neg = (neg * (p - 1) + (-d if d < 0.0 else 0.0)) / p
        if neg != 0.0:
            out[i] = 100.0 - 100.0 / (1.0 + pos / neg)
        else:
            out[i] = 100.0 if pos != 0.0 else 50.0
    return out


def mt5_adx(
    high: np.ndarray, low: np.ndarray, close: np.ndarray, period: int = 14
) -> tuple[np.ndarray, np.ndarray, np.ndarray]:
    """Match MT5 built-in iADX (ADX.mq5: per-bar DM/TR -> EMA -> DX -> EMA)."""
    h = np.asarray(high, dtype=np.float64)
    l = np.asarray(low, dtype=np.float64)
    c = np.asarray(close, dtype=np.float64)
    n = len(c)
    p = max(1, int(period))
    adx_arr = np.zeros(n, dtype=np.float64)
    pdi_arr = np.zeros(n, dtype=np.float64)
    ndi_arr = np.zeros(n, dtype=np.float64)
    if n < 2:
        return adx_arr, pdi_arr, ndi_arr

    pr = 2.0 / (p + 1.0)
    one_m_pr = 1.0 - pr
    pdi_prev = 0.0
    ndi_prev = 0.0
    adx_prev = 0.0

    for i in range(1, n):
        tmp_pos = h[i] - h[i - 1]
        tmp_neg = l[i - 1] - l[i]
        if tmp_pos < 0.0:
            tmp_pos = 0.0
        if tmp_neg < 0.0:
            tmp_neg = 0.0
        if tmp_pos > tmp_neg:
            tmp_neg = 0.0
        elif tmp_pos < tmp_neg:
            tmp_pos = 0.0
        else:
            tmp_pos = 0.0
            tmp_neg = 0.0

        tr = max(abs(h[i] - l[i]), abs(h[i] - c[i - 1]), abs(l[i] - c[i - 1]))
        if tr != 0.0:
            pd_i = 100.0 * tmp_pos / tr
            nd_i = 100.0 * tmp_neg / tr
        else:
            pd_i = 0.0
            nd_i = 0.0

        pdi_i = pd_i * pr + pdi_prev * one_m_pr
        ndi_i = nd_i * pr + ndi_prev * one_m_pr
        denom = pdi_i + ndi_i
        dx_i = (100.0 * abs((pdi_i - ndi_i) / denom)) if denom != 0.0 else 0.0
        adx_i = dx_i * pr + adx_prev * one_m_pr

        pdi_arr[i] = pdi_i
        ndi_arr[i] = ndi_i
        adx_arr[i] = adx_i
        pdi_prev, ndi_prev, adx_prev = pdi_i, ndi_i, adx_i

    return adx_arr, pdi_arr, ndi_arr
