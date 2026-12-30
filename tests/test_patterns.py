"""Tests for causal pivot invariance, geometric chart patterns, and candlestick patterns."""

from __future__ import annotations

import numpy as np
import pandas as pd

from src.patterns.candlestick import detect_candlestick_patterns
from src.patterns.chart_patterns import detect_chart_patterns
from src.patterns.detector import PatternDetector
from src.patterns.pivots import compute_atr_array, detect_causal_pivots


def _make_df_from_closes(closes: np.ndarray, spread: float = 0.4) -> pd.DataFrame:
    n = len(closes)
    times = np.arange(1_700_000_000, 1_700_000_000 + n * 900, 900, dtype=np.int64)
    opens = np.empty(n, dtype=np.float64)
    opens[0] = closes[0] - 0.1
    opens[1:] = closes[:-1]
    highs = np.maximum(opens, closes) + spread
    lows = np.minimum(opens, closes) - spread
    return pd.DataFrame(
        {
            "time": times,
            "open": opens,
            "high": highs,
            "low": lows,
            "close": closes,
            "volume": np.full(n, 1000.0),
        }
    )


def test_causal_pivots_no_lookahead():
    rng = np.random.default_rng(7)
    base = 2600.0 + np.cumsum(rng.normal(0, 2.0, size=120))
    df_full = _make_df_from_closes(base, spread=0.8)

    cutoff = 80
    df_prefix = df_full.iloc[:cutoff].reset_index(drop=True)
    piv_prefix = detect_causal_pivots(
        df_prefix["high"].to_numpy(),
        df_prefix["low"].to_numpy(),
        df_prefix["time"].to_numpy(),
    )
    piv_full = detect_causal_pivots(
        df_full["high"].to_numpy(),
        df_full["low"].to_numpy(),
        df_full["time"].to_numpy(),
    )

    confirmed_in_prefix_from_full = [p for p in piv_full if p.confirm_idx < cutoff]
    assert [(p.idx, p.kind, p.price) for p in piv_prefix] == [
        (p.idx, p.kind, p.price) for p in confirmed_in_prefix_from_full
    ]


def test_detects_double_bottom_and_double_top():
    # Craft clean Double Bottom (L-H-L then breakout above neckline)
    seg_db = np.concatenate(
        [
            np.linspace(110, 108, 12),
            np.linspace(108, 100, 8),   # Bot 1
            np.linspace(100, 106, 7),   # Neckline
            np.linspace(106, 100.2, 8), # Bot 2
            np.linspace(100.2, 107.2, 6), # Breakout above neckline
        ]
    )
    df_db = _make_df_from_closes(seg_db, spread=0.25)
    pats_db, _, _ = PatternDetector().scan_latest(df_db)
    names_db = {p.name for p in pats_db}
    assert "Double Bottom" in names_db
    db_pat = next(p for p in pats_db if p.name == "Double Bottom")
    assert db_pat.direction == "BUY"
    assert db_pat.target_price > db_pat.entry_price > db_pat.invalidation_price

    # Craft clean Double Top (H-L-H then breakdown below neckline)
    seg_dt = np.concatenate(
        [
            np.linspace(90, 92, 12),
            np.linspace(92, 100, 8),    # Top 1
            np.linspace(100, 94, 7),    # Neckline
            np.linspace(94, 99.8, 8),   # Top 2
            np.linspace(99.8, 92.5, 6), # Breakdown below neckline
        ]
    )
    df_dt = _make_df_from_closes(seg_dt, spread=0.25)
    pats_dt, _, _ = PatternDetector().scan_latest(df_dt)
    names_dt = {p.name for p in pats_dt}
    assert "Double Top" in names_dt
    dt_pat = next(p for p in pats_dt if p.name == "Double Top")
    assert dt_pat.direction == "SELL"
    assert dt_pat.target_price < dt_pat.entry_price < dt_pat.invalidation_price


def test_detects_head_and_shoulders_and_inverse():
    # Standard H&S: H - L - H - L - H -> breakdown
    seg_hs = np.concatenate(
        [
            np.linspace(95, 96, 8),
            np.linspace(96, 102, 7),   # LS
            np.linspace(102, 97, 7),   # V1
            np.linspace(97, 107, 8),   # Head
            np.linspace(107, 97, 8),   # V2
            np.linspace(97, 102.2, 7), # RS
            np.linspace(102.2, 95.5, 6), # Neckline break
        ]
    )
    df_hs = _make_df_from_closes(seg_hs, spread=0.2)
    pats_hs, _, _ = PatternDetector().scan_latest(df_hs)
    assert any(p.name == "Head & Shoulders" and p.direction == "SELL" for p in pats_hs)

    # Inverse H&S: L - H - L - H - L -> breakout
    seg_ihs = np.concatenate(
        [
            np.linspace(105, 104, 8),
            np.linspace(104, 98, 7),   # LS
            np.linspace(98, 103, 7),   # P1
            np.linspace(103, 93, 8),   # Head
            np.linspace(93, 103, 8),   # P2
            np.linspace(103, 97.8, 7), # RS
            np.linspace(97.8, 104.5, 6), # Neckline break
        ]
    )
    df_ihs = _make_df_from_closes(seg_ihs, spread=0.2)
    pats_ihs, _, _ = PatternDetector().scan_latest(df_ihs)
    assert any(p.name == "Inverse Head & Shoulders" and p.direction == "BUY" for p in pats_ihs)


def test_detects_bullish_and_bearish_flags():
    # Bullish Flag: strong up pole -> gentle downward drift -> sharp up breakout
    seg_bf = np.concatenate(
        [
            np.linspace(100, 101, 14),
            np.linspace(101, 114, 9),     # Pole up
            np.linspace(114, 111.5, 11),  # Orderly flag pullback
            np.array([115.2]),            # Breakout bar
        ]
    )
    df_bf = _make_df_from_closes(seg_bf, spread=0.15)
    pats_bf, _, _ = PatternDetector().scan_latest(df_bf)
    assert any(p.name == "Bullish Flag" and p.direction == "BUY" for p in pats_bf)

    # Bearish Flag: strong down pole -> gentle upward drift -> sharp down breakdown
    seg_sf = np.concatenate(
        [
            np.linspace(120, 119, 14),
            np.linspace(119, 106, 9),     # Pole down
            np.linspace(106, 108.5, 11),  # Orderly flag bounce
            np.array([104.8]),            # Breakdown bar
        ]
    )
    df_sf = _make_df_from_closes(seg_sf, spread=0.15)
    pats_sf, _, _ = PatternDetector().scan_latest(df_sf)
    assert any(p.name == "Bearish Flag" and p.direction == "SELL" for p in pats_sf)


def test_detects_triangle_and_candlestick_patterns():
    # Ascending Triangle: flat top ~110, rising lows -> breakout above 110
    seg_tri = np.concatenate(
        [
            np.linspace(102, 103, 8),
            np.linspace(103, 110.0, 7),  # H1
            np.linspace(110.0, 104.0, 7), # L1
            np.linspace(104.0, 110.0, 7), # H2
            np.linspace(110.0, 106.5, 6), # L2
            np.linspace(106.5, 110.0, 6), # H3
            np.linspace(110.0, 108.2, 5), # L3
            np.array([111.5]),            # Breakout
        ]
    )
    df_tri = _make_df_from_closes(seg_tri, spread=0.15)
    pats_tri, _, _ = PatternDetector().scan_latest(df_tri)
    assert any("Triangle" in p.name and p.direction == "BUY" for p in pats_tri)

    # Craft Bullish Engulfing candlestick
    n = 30
    opens = np.full(n, 100.0)
    closes = np.full(n, 100.4)
    highs = np.full(n, 100.8)
    lows = np.full(n, 99.6)
    times = np.arange(1_700_000_000, 1_700_000_000 + n * 900, 900, dtype=np.int64)
    # Bar n-2 bearish, bar n-1 bullish engulfing
    opens[-2], closes[-2], highs[-2], lows[-2] = 100.6, 99.7, 100.8, 99.5
    opens[-1], closes[-1], highs[-1], lows[-1] = 99.5, 101.2, 101.4, 99.4
    atr = compute_atr_array(highs, lows, closes, 14)
    c_pats = detect_candlestick_patterns(opens, highs, lows, closes, times, atr, n - 1)
    assert any(p.name == "Bullish Engulfing" and p.direction == "BUY" for p in c_pats)
