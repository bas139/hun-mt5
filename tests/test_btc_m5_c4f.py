"""Unit tests for BTC M5 (H4+H1 -> M5) C4f strategy engine and MQL5 production EA audit."""

from __future__ import annotations

import re
from pathlib import Path

import numpy as np
import pandas as pd

from src.backtest.btc_m5_strategies import (
    compute_causal_htf_for_m5,
    prepare_btc_m5_arrays,
    resample_m5_to_htf,
    run_btc_c4f_htf_pullback,
    summarize_core_trades,
    summarize_spreads,
)

ROOT = Path(__file__).resolve().parents[1]
EA_PATH = ROOT / "mql5" / "AuraQuant_BTC_M5_C4f_Prod.mq5"
PRESET_PATH = ROOT / "mql5" / "AuraQuant_BTC_M5_C4f_Exness_Risk10.set"
FAST_PRESET_PATH = ROOT / "mql5" / "AuraQuant_BTC_M5_C4f_Fast_Conviction.set"
PREC_PRESET_PATH = ROOT / "mql5" / "AuraQuant_BTC_M5_C4f_Precision_v120.set"
PINE_PATH = ROOT / "tradingview" / "AuraQuant_BTC_M5_C4f.pine"


def _make_synthetic_btc_m5(n_bars: int = 3000, direction: int = 1) -> pd.DataFrame:
    """Create deterministic synthetic trending BTC M5 dataset with periodic pullbacks."""
    start_ts = 1761955200  # 2025-11-01 00:00 UTC (Saturday -> advances into Mon-Fri)
    times = np.array([start_ts + i * 300 for i in range(n_bars)], dtype=np.int64)
    base = 70000.0
    drift = 18.0 * direction
    closes = np.empty(n_bars, dtype=np.float64)
    opens = np.empty(n_bars, dtype=np.float64)
    highs = np.empty(n_bars, dtype=np.float64)
    lows = np.empty(n_bars, dtype=np.float64)

    px = base
    for i in range(n_bars):
        # Smooth trend with periodic 12-bar pullbacks so EMA20/50/100 stack cleanly
        wave = -260.0 * direction if (i % 48 in (20, 21, 22)) else (160.0 * direction if (i % 48 == 23) else 0.0)
        o = px
        c = px + drift + wave
        hi = max(o, c) + 95.0
        lo = min(o, c) - 95.0
        opens[i], highs[i], lows[i], closes[i] = o, hi, lo, c
        px = c

    return pd.DataFrame(
        {
            "time": times,
            "open": opens,
            "high": highs,
            "low": lows,
            "close": closes,
            "tick_volume": np.full(n_bars, 200, dtype=np.int64),
            "spread_open": np.full(n_bars, 14.0, dtype=np.float64),
            "spread_close": np.full(n_bars, 14.0, dtype=np.float64),
            "spread_mean": np.full(n_bars, 14.0, dtype=np.float64),
            "spread_max": np.full(n_bars, 18.0, dtype=np.float64),
        }
    )


def test_causal_htf_mapping_has_zero_lookahead():
    """An H1 bar covering [10:00, 11:00) must NOT be visible on M5 bar 10:50 (closes 10:55),
    and MUST become visible strictly on M5 bar 10:55 (closes 11:00)."""
    m5 = _make_synthetic_btc_m5(1200, direction=1)
    h1 = resample_m5_to_htf(m5, 3600)
    m5_times = m5["time"].to_numpy(dtype=np.int64)
    mapped = compute_causal_htf_for_m5(m5_times, h1, 3600)

    # Pick an H1 bar well after warmup
    h1_idx = 70
    h1_open = int(h1["time"].iloc[h1_idx])
    h1_close_val = float(h1["close"].iloc[h1_idx])
    prev_h1_close_val = float(h1["close"].iloc[h1_idx - 1])

    # M5 bar opening at h1_open + 50*60 closes at h1_open + 55*60 < h1_open + 3600 -> must still see prev H1!
    m5_before = int(np.where(m5_times == h1_open + 3000)[0][0])
    # M5 bar opening at h1_open + 55*60 closes at h1_open + 3600 == h1_close -> sees current H1!
    m5_at_close = int(np.where(m5_times == h1_open + 3300)[0][0])

    assert mapped["close"][m5_before] == prev_h1_close_val
    assert mapped["close"][m5_at_close] == h1_close_val


def test_c4f_respects_spread_guard_and_non_overlapping_trades():
    m5 = _make_synthetic_btc_m5(3500, direction=1)
    arr = prepare_btc_m5_arrays(m5)
    trades = run_btc_c4f_htf_pullback(arr, extra_slip_px=10.0, max_spread_sl_ratio=0.20, min_sl_usd=100.0)
    # Non-overlapping check
    for i in range(1, len(trades)):
        assert trades[i].entry_idx > trades[i - 1].exit_idx

    # Extreme spread should block all trades via max_spread_sl_ratio
    m5_wide = m5.copy()
    m5_wide["spread_open"] = 5000.0
    arr_wide = prepare_btc_m5_arrays(m5_wide)
    blocked = run_btc_c4f_htf_pullback(arr_wide, extra_slip_px=10.0, max_spread_sl_ratio=0.20, min_sl_usd=100.0)
    assert len(blocked) == 0


def test_spread_summary_and_stats_helpers():
    m5 = _make_synthetic_btc_m5(200, direction=-1)
    sp = summarize_spreads(m5)
    assert sp.bars == 200
    assert sp.median_spread == 14.0
    st = summarize_core_trades("empty", [])
    assert st.trades == 0 and st.profit_factor == 0.0


def test_mql5_btc_c4f_prod_static_audit():
    """Verify production MQL5 EA and .set preset contain all required safety & parity invariants."""
    src = EA_PATH.read_text(encoding="utf-8")
    preset = PRESET_PATH.read_text(encoding="utf-8")

    fast_preset = FAST_PRESET_PATH.read_text(encoding="utf-8")
    assert "InpMagicNumber            = 202641" in src
    assert "InpRiskPercent            = 1.00" in src
    assert "InpUseConvictionSizing    = true" in src
    assert "ComputeConvictionTier(" in src
    assert "ResolveEffectiveRiskPct(" in src
    assert "SyncConsecLossesFromHistory()" in src
    assert "MqlRates rates[];" in src
    assert "InpAllowLiveAccount       = false" in src
    assert "_Period != PERIOD_M5" in src
    assert "FindLatestClosedHtfShift(PERIOD_H1, 3600" in src
    assert "FindLatestClosedHtfShift(PERIOD_H4, 14400" in src
    assert "ReconstructStateFromBrokerOnInit()" in src
    assert "HasOurPosition(existingTk)" in src
    assert "InpMaxSpreadSlRatio" in src
    assert "InpEmergencyMaxSpreadUSD" in src
    assert "WriteHeartbeatFile()" in src
    assert re.search(r"InpMagicNumber=202641", preset)
    assert re.search(r"InpRiskPercent=1\.00", preset)
    assert re.search(r"InpAllowLiveAccount=false", preset)
    assert re.search(r"InpUseConvictionSizing=true", fast_preset)
    assert re.search(r"InpRiskTier3Pct=2\.25", fast_preset)
    assert re.search(r"InpMinH1Adx=18\.0", fast_preset)
    assert re.search(r"InpRsiPullbackPad=5\.0", fast_preset)
    prec_preset = PREC_PRESET_PATH.read_text(encoding="utf-8")
    assert "InpMinConvictionTier      = 2" in src
    assert "InpMaxH1StretchAtr        = 1.50" in src
    assert re.search(r"InpMinConvictionTier=2", prec_preset)
    assert re.search(r"InpMaxH1StretchAtr=1\.50", prec_preset)
    assert re.search(r"InpAllowLiveAccount=false", prec_preset)


def test_pinescript_btc_c4f_static_audit():
    """Verify TradingView Pine Script v5 uses non-repainting HTF lookups, Precision & Conviction sizing."""
    pine = PINE_PATH.read_text(encoding="utf-8")
    assert "//@version=5" in pine
    assert 'request.security(\n    syminfo.tickerid, "60"' in pine
    assert 'request.security(\n    syminfo.tickerid, "240"' in pine
    assert "barstate.isconfirmed" in pine
    assert "f_conviction_tier(" in pine
    assert "f_effective_risk(" in pine
    assert "minConvTier" in pine
    assert "maxH1Stretch" in pine
    assert "slH1AtrMult" in pine
    assert "trailH1Mult" in pine
    assert "alertcondition(longCond" in pine
    assert "alertcondition(shortCond" in pine

