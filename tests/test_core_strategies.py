"""Unit tests for pure rule-based Core Strategies (`src/backtest/core_strategies.py`)."""

from __future__ import annotations

import numpy as np
import pandas as pd

from src.backtest.core_strategies import (
    compute_causal_htf_state,
    prepare_m15_market_arrays,
    run_s1_donchian_trail,
    run_s2_session_orb,
    run_s3_trend_pullback,
    run_s4_h1_pullback,
    run_s5_stop_hunt_reversal,
    run_s6_squeeze_breakout,
    summarize_core_trades,
)


def _make_synthetic_ohlc(n: int, step_sec: int, drift: float = 0.05) -> pd.DataFrame:
    rng = np.random.default_rng(42)
    t0 = 1717545600  # 2024-06-05 00:00 UTC
    times = t0 + np.arange(n, dtype=np.int64) * step_sec
    rets = rng.normal(drift, 0.8, size=n)
    closes = 2500.0 + np.cumsum(rets)
    opens = np.concatenate([[2500.0], closes[:-1]])
    highs = np.maximum(opens, closes) + rng.uniform(0.5, 2.5, size=n)
    lows = np.minimum(opens, closes) - rng.uniform(0.5, 2.5, size=n)
    return pd.DataFrame(
        {"time": times, "open": opens, "high": highs, "low": lows, "close": closes, "volume": np.full(n, 100.0)}
    )


def test_causal_htf_lookup_never_peeks_unclosed_bar() -> None:
    base_ts = 30 * 3600
    m15_times = np.array([base_ts, base_ts + 900, base_ts + 1800, base_ts + 2700, base_ts + 3600], dtype=np.int64)
    h1_df = _make_synthetic_ohlc(70, 3600, drift=1.0)
    h1_df["time"] = np.arange(70, dtype=np.int64) * 3600
    e20, _, _, _ = compute_causal_htf_state(m15_times, h1_df, 3600)
    # At M15 bar open=base_ts (closes at base_ts+900), H1 bar open=base_ts closes at base_ts+3600 (NOT closed yet!)
    # Only H1 bar open=base_ts-3600 (closes at base_ts) is closed.
    # At M15 bar open=base_ts+2700 (closes at base_ts+3600), H1 bar open=base_ts IS closed.
    assert np.isfinite(e20[0])
    assert e20[0] == e20[1] == e20[2]
    assert e20[3] != e20[2]
    assert e20[4] == e20[3]


def test_three_core_strategies_run_cleanly_non_overlapping() -> None:
    m15 = _make_synthetic_ohlc(900, 900, drift=0.04)
    h1 = _make_synthetic_ohlc(300, 3600, drift=0.16)
    h4 = _make_synthetic_ohlc(120, 14400, drift=0.64)
    arr = prepare_m15_market_arrays(m15, h1, h4)

    for fn in (
        run_s1_donchian_trail,
        run_s2_session_orb,
        run_s3_trend_pullback,
        run_s4_h1_pullback,
        run_s5_stop_hunt_reversal,
        run_s6_squeeze_breakout,
    ):
        trades = fn(arr, total_cost_px=0.40)
        for prev, nxt in zip(trades, trades[1:]):
            assert nxt.entry_idx > prev.exit_idx
        stats = summarize_core_trades(fn.__name__, trades)
        assert stats.trades == len(trades)
        assert stats.max_dd_r >= 0.0
