"""Static Production QA Audit for AuraQuant_Signal_Notify_M5.mq5 (Alert-Only Mobile Push EA)."""

from __future__ import annotations

from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
EA_PATH = ROOT / "mql5" / "AuraQuant_Signal_Notify_M5.mq5"


def test_signal_notify_m5_qa_invariants():
    src = EA_PATH.read_text(encoding="utf-8")

    # 1. Alert-Only Safety: MUST NEVER contain any order execution calls
    for forbidden in ("OrderSend(", "CTrade", "PositionClose(", "PositionModify(", "Trade.mqh"):
        assert forbidden not in src, f"Alert-only EA must not contain {forbidden}"

    # 2. Zero-Lookahead: strictly closed bars (shift >= 1)
    assert "CopyRates(_Symbol, PERIOD_M5, 1," in src
    assert "CopyRates(_Symbol, PERIOD_M15, 1," in src
    assert "ReadBuf(g_hM5Ema20,  1," in src

    # 3. 5-Minute Push Schedule, UTF-8 length caps, News & Spread Guards
    assert "InpIntervalMinutes       = 5" in src
    assert "SendNotification(clipped)" in src
    assert "StringSubstr(clean, 0, 240)" in src
    assert "StringSubstr(text, 0, 60)" in src
    assert "CalendarValueHistory" in src
    assert "InpMaxSpreadAtrRatio" in src

    # 4. High-DPI HUD (Top-Right non-overlapping) & Clean OnDeinit teardown
    assert "CORNER_RIGHT_UPPER" in src
    assert "TERMINAL_SCREEN_DPI" in src
    assert "CHART_FOREGROUND, false" in src
    assert "EventKillTimer()" in src
    assert "IndicatorRelease(" in src
    assert "ObjectsDeleteAll(0, NOTIFY_HUD_PREFIX)" in src
