"""Unit tests for AuraQuant SMC-AI Autonomous System (SMC, Calibrated ML/TreeSHAP, News, Brain, MQL5 Audit)."""

from __future__ import annotations

import re
from pathlib import Path

import numpy as np
import pandas as pd

from src.ai.autonomous_brain import AutonomousSMCBrain, LivePositionState
from src.ai.news_guard import BreakingNewsGuard, NewsGuardState
from src.ml.smc_calibrated_ml import CalibratedPrediction, train_and_validate_smc_ml
from src.smc.detector import compute_smc_series, extract_latest_smc_snapshot

ROOT = Path(__file__).resolve().parents[1]
EA_PATH = ROOT / "mql5" / "AuraQuant_SMC_AI_Prod.mq5"
XAU_PRESET = ROOT / "mql5" / "AuraQuant_SMC_AI_XAUUSDm_Demo.set"
BTC_PRESET = ROOT / "mql5" / "AuraQuant_SMC_AI_BTCUSDm_Demo.set"


def _make_synthetic_ohlc(n: int = 1600, base: float = 2600.0) -> pd.DataFrame:
    rng = np.random.default_rng(7)
    t0 = 1761955200
    times = np.array([t0 + i * 300 for i in range(n)], dtype=np.int64)
    opens = np.empty(n)
    highs = np.empty(n)
    lows = np.empty(n)
    closes = np.empty(n)
    px = base
    for i in range(n):
        wave = 1.8 * np.sin(i / 25.0) + rng.normal(0.0, 1.2)
        if i % 35 == 0:
            wave += 5.5  # create clean BOS + FVG impulses
        o = px
        c = px + wave
        h = max(o, c) + abs(rng.normal(0.8, 0.3))
        l = min(o, c) - abs(rng.normal(0.8, 0.3))
        opens[i], highs[i], lows[i], closes[i] = o, h, l, c
        px = c
    return pd.DataFrame(
        {
            "time": times,
            "open": opens,
            "high": highs,
            "low": lows,
            "close": closes,
            "spread_open": np.full(n, 0.25),
            "spread_close": np.full(n, 0.25),
            "spread_mean": np.full(n, 0.25),
        }
    )


def test_smc_detector_is_strictly_causal_zero_lookahead():
    """Mutating future bars after index `cut` must NEVER alter SMC output at `cut`."""
    df = _make_synthetic_ohlc(300)
    cut = 220
    full = compute_smc_series(df)

    df_mod = df.copy()
    df_mod.loc[cut + 1 :, ["open", "high", "low", "close"]] *= 1.35
    mod = compute_smc_series(df_mod)

    for key in ("bos_dir", "choch_dir", "liq_sweep", "pd_pos", "ob_dir", "ob_retest", "ob_confirm", "fvg_dir", "fvg_in_zone"):
        assert np.array_equal(full[key][: cut + 1], mod[key][: cut + 1]), f"Lookahead leak in {key}"


def test_breaking_news_guard_enforces_45_min_blackout():
    guard = BreakingNewsGuard(blackout_minutes=45)
    now = 1_780_000_000
    st = guard.evaluate_headlines([("Fed Powell announces emergency rate cut amid shock", now - 600)], now_utc=now)
    assert st.blackout_active is True
    assert st.blackout_until_utc == (now - 600) + 45 * 60

    # After 46 minutes, blackout expires
    st2 = guard.evaluate_headlines([], now_utc=now + 46 * 60)
    assert st2.blackout_active is False


def test_calibrated_ml_and_treeshap_pipeline_runs_cleanly():
    df = _make_synthetic_ohlc(4200, base=2600.0)
    model, rep = train_and_validate_smc_ml(symbol="XAUUSD", m5_df=df, extra_slip=0.10)
    assert rep.train_bars > 100
    assert rep.cal_bars > 50
    assert rep.oos_bars > 50
    pred = model.predict_with_shap(np.zeros(26, dtype=np.float64))
    assert abs((pred.prob_buy + pred.prob_sell + pred.prob_hold) - 1.0) < 0.01
    assert len(pred.top_shap) == 3


def test_autonomous_brain_enforces_hard_guards_and_open_position_close():
    df = _make_synthetic_ohlc(250, base=2650.0)
    snap = extract_latest_smc_snapshot(df, "XAUUSDm", "M15")
    brain = AutonomousSMCBrain(gemini_api_key="")
    ml_buy = CalibratedPrediction(0.10, 0.30, 0.60, "BUY", 0.60, [("h1_ema_bias", 0.25), ("m15_bos_dir", 0.18)])

    # 1. Breaking news forces SKIP
    dec_news = brain.decide(
        symbol="XAUUSDm", price=2650.0, spread_px=0.25, atr_m15=5.0,
        smc_m15=snap, h1_bias=1, d1_bias=1, ml_pred=ml_buy,
        news_state=NewsGuardState(True, 9999999999, "FOMC shock", []),
    )
    assert dec_news.action == "SKIP" and dec_news.news_blackout is True

    # 2. Spread/ATR > 0.15 forces SKIP
    dec_sp = brain.decide(
        symbol="XAUUSDm", price=2650.0, spread_px=1.0, atr_m15=5.0,
        smc_m15=snap, h1_bias=1, d1_bias=1, ml_pred=ml_buy,
        news_state=NewsGuardState(False, 0, "", []),
    )
    assert dec_sp.action == "SKIP"

    # 3. Open position in profit + breaking news triggers autonomous CLOSE
    pos = LivePositionState(101, "BUY", 2640.0, 2652.0, 2630.0, 2665.0, 120.0, 1.20, 4)
    dec_close = brain.decide(
        symbol="XAUUSDm", price=2652.0, spread_px=0.25, atr_m15=5.0,
        smc_m15=snap, h1_bias=1, d1_bias=1, ml_pred=ml_buy,
        news_state=NewsGuardState(True, 9999999999, "CPI surprise", []),
        open_position=pos,
    )
    assert dec_close.action == "CLOSE"


def test_mql5_smc_ai_prod_all_5_pillars_static_audit():
    src = EA_PATH.read_text(encoding="utf-8")
    xau = XAU_PRESET.read_text(encoding="utf-8")
    btc = BTC_PRESET.read_text(encoding="utf-8")

    # Pillar 1: Non-repainting M5/M15/H1/D1 SMC
    assert "ComputeClosedBarSmcM15()" in src
    assert "PERIOD_M5" in src and "PERIOD_M15" in src and "PERIOD_H1" in src and "PERIOD_D1" in src
    # Pillar 2: Autonomous Bold Tiers (0.50/1.00/1.50%) + HOLD/CLOSE
    assert "InpRiskProbePct          = 0.50" in src
    assert "InpRiskNormalPct         = 1.00" in src
    assert "InpRiskHighPct           = 1.50" in src
    assert 'g_aiSig.action == "CLOSE"' in src
    # Pillar 3: Configurable Breakeven & M15 ATR Chandelier Trailing
    assert "InpBreakevenTriggerR" in src
    assert "InpTrailTriggerR" in src
    assert "InpTrailM15AtrMult" in src
    # Pillar 4: Hard News Blackout + 5-Layer Breakers + Hard Demo Lock + Turbo M5
    assert "CalendarValueHistory" in src
    assert "InpHighNewsWindowMin     = 30" in src
    assert "InpMedNewsWindowMin      = 15" in src
    assert "InpMaxSpreadAtrRatio     = 0.15" in src
    assert "InpMaxRiskCapPct         = 1.50" in src
    assert "InpMinRR                 = 1.50" in src
    assert "InpDailyLossLimitPct     = 4.00" in src
    assert "InpConsecLossLimit       = 3" in src
    assert "InpCooldownMinutes       = 45" in src
    assert "InpHardDemoLock          = true" in src
    assert "ACCOUNT_TRADE_MODE_DEMO" in src
    assert "InpEnableTurboM5         = true" in src
    assert "InpTurboAllowBreak8" in src
    # Unlimited Safe Pyramiding + Anti-Blowup Portfolio Armor
    assert "InpMaxOpenPositions      = 0" in src
    assert "InpMaxTotalOpenRiskPct   = 4.50" in src
    assert "InpNoAveragingDown       = true" in src
    assert "InpMinMarginLevelPct     = 250.0" in src
    assert "ComputePortfolioOpenRiskPct(" in src
    assert "ManageAllPositionsBeAndTrail()" in src
    # Pillar 5: Dark Thai HUD + OB/FVG/BOS Zones + Mobile Push
    assert "RenderDarkThaiHud()" in src
    assert "DrawSmcZonesOnChart()" in src
    assert "SendNotification(" in src

    # 6-Category Production QA Hardening Invariants
    assert "ComputeLossPerLot(" in src and "OrderCalcProfit(" in src
    assert "SYMBOL_TRADE_TICK_VALUE_LOSS" in src
    assert "g_trade.SetTypeFillingBySymbol(_Symbol)" in src
    assert "AQ_SMCAI_%I64d_%s_LASTBAR" in src
    assert "slDist * 8.0" in src  # Mandatory Hard TP even in Turbo runner mode
    assert "StringSubstr(clean, 0, 240)" in src  # Push notification <= 245 chars
    assert "StringSubstr(text, 0, 60)" in src    # OBJ_LABEL <= 63 chars
    assert "TERMINAL_SCREEN_DPI" in src          # High-DPI HUD scaling
    assert "CHART_FOREGROUND, false" in src      # Candles never obscure HUD
    assert "OnChartEvent(" in src and 'HUD_PREFIX + "TOGGLE"' in src and "g_hudCollapsed" in src
    assert "EventKillTimer()" in src and "IndicatorRelease(" in src and "ClearVisualObjects()" in src
    # v1.21/v1.22 hardening: Turbo runner protection, OrderCalcProfit in OpenRisk, AI Vision real-time hook
    assert "InpAllowAiEarlyClose" in src
    assert "(InpAllowAiEarlyClose || g_aiSig.news_blackout)" in src
    assert "double lossPerLot = ComputeLossPerLot(dir, openPx, exposedDist);" in src
    assert "InpAiEvalTf" in src and "VISION+NUM" in src and "g_lastBridgeBarTime" in src
    assert "InpTurboBreak8MinAdx" in src and "h1Adx >= InpTurboBreak8MinAdx" in src

    vision_preset = (ROOT / "mql5" / "AuraQuant_SMC_AI_BTCUSDm_AI_Vision.set").read_text(encoding="utf-8")
    assert re.search(r"InpHardDemoLock=true", vision_preset)
    assert re.search(r"InpMagicNumber=202653", vision_preset)
    assert re.search(r"InpEnableTurboM5=false", vision_preset)
    assert re.search(r"InpAiEvalTf=5", vision_preset)

    xau_turbo_preset = (ROOT / "mql5" / "AuraQuant_SMC_AI_XAUUSDm_TURBO_X4.set").read_text(encoding="utf-8")
    assert re.search(r"InpHardDemoLock=true", xau_turbo_preset)
    assert re.search(r"InpMagicNumber=202655", xau_turbo_preset)
    assert re.search(r"InpEnableTurboM5=true", xau_turbo_preset)
    assert re.search(r"InpTurboBreak8MinAdx=22\.0", xau_turbo_preset)

    # v1.24 Prop-Firm Hard Account DD Lock & v1.25 3-Step Profit Lock Ladder (AI Vision only)
    assert "InpMaxAccountDdPct" in src and "InpHardCloseOnBreaker" in src
    assert "AQ_SMCAI_%I64d_PEAKEQ" in src and "g_accountDdHalted" in src
    assert "InpEnableProfitSteps" in src and "InpStep1TriggerR" in src and "InpStep3LockR" in src
    assert "InpTurboSoftH4" in src
    # v1.27 Institutional SMC v2 parity + v1.28 accurate Win/Loss Push Notification
    assert "InpMinDispAtr" in src and "g_liqSweep" in src and "g_pdPos" in src and "CHoCH" in src
    assert "GetClosedPositionNetProfit(" in src and "HistorySelectByPosition(" in src and "ปิดกำไร" in src
    t4_preset = (ROOT / "mql5" / "AuraQuant_SMC_AI_BTCUSDm_TURBO_T4.set").read_text(encoding="utf-8")
    assert re.search(r"InpTurboSoftH4=true", t4_preset)
    assert re.search(r"InpEnableProfitSteps=true", vision_preset)
    assert re.search(r"InpEnableProfitSteps=true", xau)
    assert "InpEnableProfitSteps=true" not in xau_turbo_preset
    for prop_fn, prop_magic in [
        ("AuraQuant_SMC_AI_BTCUSDm_PROP.set", "202662"),
        ("AuraQuant_SMC_AI_XAUUSDm_PROP.set", "202665"),
    ]:
        p_txt = (ROOT / "mql5" / prop_fn).read_text(encoding="utf-8")
        assert re.search(r"InpHardDemoLock=true", p_txt)
        assert re.search(rf"InpMagicNumber={prop_magic}", p_txt)
        assert re.search(r"InpMaxAccountDdPct=6\.50", p_txt)
        assert re.search(r"InpHardCloseOnBreaker=true", p_txt)

    assert re.search(r"InpHardDemoLock=true", xau) and re.search(r"InpMagicNumber=202651", xau) and re.search(r"InpMaxOpenPositions=0", xau)
    assert re.search(r"InpHardDemoLock=true", btc) and re.search(r"InpMagicNumber=202652", btc) and re.search(r"InpMaxOpenPositions=0", btc)


def test_failsafe_zero_price_and_atomic_bridge_writer(tmp_path: Path):
    from run_smc_ai_brain import _write_signal_atomic

    df = _make_synthetic_ohlc(250, base=85000.0)
    snap = extract_latest_smc_snapshot(df, "BTCUSDm", "M15")
    brain = AutonomousSMCBrain(gemini_api_key="")
    ml_buy = CalibratedPrediction(0.10, 0.25, 0.65, "BUY", 0.65, [("h1_ema_bias", 0.30)])

    dec_zero = brain.decide(
        symbol="BTCUSDm", price=0.0, spread_px=15.0, atr_m15=250.0,
        smc_m15=snap, h1_bias=1, d1_bias=1, ml_pred=ml_buy,
        news_state=NewsGuardState(False, 0, "", []),
    )
    assert dec_zero.action == "SKIP" and dec_zero.engine_used == "FAILSAFE_GUARD"

    dirty_dec = brain.decide(
        symbol="BTCUSDm", price=85000.0, spread_px=15.0, atr_m15=250.0,
        smc_m15=snap, h1_bias=1, d1_bias=1, ml_pred=ml_buy,
        news_state=NewsGuardState(True, 9999999999, "Line1\nLine2\tTab", []),
    )
    out = _write_signal_atomic(tmp_path, "BTCUSDm", dirty_dec)
    assert out.exists() and not out.with_suffix(".tmp").exists()
    content = out.read_text(encoding="utf-8")
    assert "\t" not in content and "news_reason=Line1 Line2 Tab" in content


def test_v121_gemini_cache_pyramiding_hold_and_undated_rss():
    """Verify v1.21 fixes: Gemini verdict caching, HOLD on pyramid SKIP, and undated RSS non-blackout."""
    # 1. Undated RSS (pub_ts=0) must NOT trigger false 45-min blackout
    guard = BreakingNewsGuard(blackout_minutes=45)
    st = guard.evaluate_headlines([("FOMC emergency rate cut", 0)], now_utc=1_780_000_000)
    assert st.blackout_active is False

    # 2. Gemini cache deduplicates repeated calls on same (symbol, bar_time, mode, r_bucket)
    #    and returns HOLD (not SKIP) when holding a position and Gemini rejects pyramiding.
    df = _make_synthetic_ohlc(250, base=2650.0)
    snap = extract_latest_smc_snapshot(df, "XAUUSDm", "M15")
    # Force bullish BOS so BUY candidate passes deterministic check
    from dataclasses import replace
    snap = replace(snap, state=replace(snap.state, bos_dir=1))

    brain = AutonomousSMCBrain(gemini_api_key="dummy-test-key")
    calls: list[str] = []

    def _fake_gemini(payload):
        calls.append(payload["mode"])
        if payload["mode"] == "MANAGE_OPEN_POSITION":
            return {"action": "HOLD", "risk_pct": 0.0, "reason_th": "ถือต่อ"}
        return {"action": "SKIP", "risk_pct": 0.0, "reason_th": "งดซ้อนไม้"}

    brain._call_gemini_verdict = _fake_gemini  # type: ignore[method-assign]
    ml_buy = CalibratedPrediction(0.10, 0.25, 0.65, "BUY", 0.65, [("h1_ema_bias", 0.30)])
    pos = LivePositionState(202, "BUY", 2640.0, 2655.0, 2630.0, 2670.0, 150.0, 1.50, 4)

    dec1 = brain.decide(
        symbol="XAUUSDm", price=2655.0, spread_px=0.20, atr_m15=5.0,
        smc_m15=snap, h1_bias=1, d1_bias=1, ml_pred=ml_buy,
        news_state=NewsGuardState(False, 0, "", []),
        open_position=pos, allow_pyramiding=True, allow_gemini=True,
    )
    dec2 = brain.decide(
        symbol="XAUUSDm", price=2655.0, spread_px=0.20, atr_m15=5.0,
        smc_m15=snap, h1_bias=1, d1_bias=1, ml_pred=ml_buy,
        news_state=NewsGuardState(False, 0, "", []),
        open_position=pos, allow_pyramiding=True, allow_gemini=True,
    )
    assert dec1.action == "HOLD" and dec2.action == "HOLD"
    assert calls == ["MANAGE_OPEN_POSITION", "FLAT_ENTRY_DECISION"]  # second poll hit cache (0 extra calls)


def test_v122_chart_vision_renderer_numeric_packet_and_risk_cage(tmp_path: Path):
    """Verify v1.22 AI Vision+Numeric: PNG renderer, zero-lookahead packet, weekend/news/SL/anti-martingale guards."""
    from src.ai.chart_vision import build_numeric_market_packet, render_dual_pane_chart_png

    m5 = _make_synthetic_ohlc(300, base=85000.0)
    m15 = _make_synthetic_ohlc(120, base=85000.0)
    h1 = _make_synthetic_ohlc(100, base=85000.0)
    snap = extract_latest_smc_snapshot(m15, "BTCUSDm", "M15")

    # 1. Numeric packet + dual-pane PNG chart render cleanly and atomically
    packet = build_numeric_market_packet(
        symbol="BTCUSDm", m5_df=m5, m15_df=m15, h1_df=h1, d1_bias=1, smc_m15=snap, spread_px=12.0,
    )
    assert len(packet["m5_recent_closed"]) == 16
    assert len(packet["m15_recent_closed"]) == 12
    assert "h1_adx14" in packet["indicators"] and "smc_m15" in packet

    chart_path = tmp_path / "latest_BTCUSDm.png"
    png_bytes = render_dual_pane_chart_png(
        symbol="BTCUSDm", m5_df=m5, m15_df=m15, smc_m15=snap, save_path=chart_path,
    )
    assert png_bytes[:8] == b"\x89PNG\r\n\x1a\n" and len(png_bytes) > 2000
    assert chart_path.exists() and not chart_path.with_suffix(".tmp.png").exists()

    # 2. Autonomous Vision + Numeric Risk Cage checks
    brain = AutonomousSMCBrain(gemini_api_key="dummy-vision-key")
    ml_pred = CalibratedPrediction(0.20, 0.30, 0.50, "BUY", 0.50, [("h1_adx14", 0.15)])
    weekday_ts = 1799071200  # Monday 2027-01-04 14:00 UTC
    saturday_ts = 1798898400  # Saturday 2027-01-02 14:00 UTC

    # 2a. BTC Weekend hard block (cannot be bypassed by AI)
    dec_wknd = brain.decide_autonomous_vision(
        symbol="BTCUSDm", price=85000.0, spread_px=12.0, atr_m15=160.0, atr_h1=400.0,
        bar_time=saturday_ts, smc_m15=snap, numeric_packet=packet, chart_png=png_bytes,
        ml_pred=ml_pred, news_state=NewsGuardState(False, 0, "", []),
        block_btc_weekend=True,
    )
    assert dec_wknd.action == "SKIP" and dec_wknd.engine_used == "HARD_GUARD"

    # 2b. Mock Gemini Multimodal Vision returning aggressive BUY with tiny SL & huge risk -> Risk Cage clamps!
    calls = []

    def _fake_multimodal(payload, *, chart_png=None, system_inst=None):
        calls.append((payload["mode"], chart_png is not None))
        if payload["mode"] == "MANAGE_OPEN_POSITION":
            return {"action": "PYRAMID", "risk_pct": 5.0, "sl_atr_mult": 0.2, "rr": 0.5, "setup": "PULL", "reason_th": "ซ้อนไม้"}
        return {"action": "BUY", "risk_pct": 5.0, "sl_atr_mult": 0.3, "rr": 0.8, "setup": "OB_BOUNCE", "reason_th": "แท่งเขียวเด้ง OB"}

    brain._call_gemini_verdict = _fake_multimodal  # type: ignore[method-assign]

    dec_buy = brain.decide_autonomous_vision(
        symbol="BTCUSDm", price=85000.0, spread_px=12.0, atr_m15=160.0, atr_h1=400.0,
        bar_time=weekday_ts, smc_m15=snap, numeric_packet=packet, chart_png=png_bytes,
        ml_pred=ml_pred, news_state=NewsGuardState(False, 0, "", []),
        block_btc_weekend=True,
    )
    assert dec_buy.action == "BUY" and dec_buy.engine_used == "GEMINI_VISION+NUM"
    assert dec_buy.risk_pct == 1.00  # clamped from 5.0% -> max allowed tier 1.00%
    assert (dec_buy.entry_ref - dec_buy.stop_loss) >= 480.0 - 0.1  # >= 1.2 * H1 ATR (400)
    assert dec_buy.rr_ratio >= 1.50  # clamped from 0.8 -> >= 1.50

    # Second poll on same bar_time hits cache (0 extra Gemini calls)
    dec_buy2 = brain.decide_autonomous_vision(
        symbol="BTCUSDm", price=85000.0, spread_px=12.0, atr_m15=160.0, atr_h1=400.0,
        bar_time=weekday_ts, smc_m15=snap, numeric_packet=packet, chart_png=png_bytes,
        ml_pred=ml_pred, news_state=NewsGuardState(False, 0, "", []),
        block_btc_weekend=True,
    )
    assert dec_buy2.action == "BUY" and len(calls) == 1 and calls[0][1] is True

    # 2c. Anti-Martingale: Gemini asks to PYRAMID on losing position (-0.30R) -> downgraded to HOLD!
    losing_pos = LivePositionState(303, "BUY", 85000.0, 84850.0, 84500.0, 86000.0, -50.0, -0.30, 2)
    dec_nomart = brain.decide_autonomous_vision(
        symbol="BTCUSDm", price=84850.0, spread_px=12.0, atr_m15=160.0, atr_h1=400.0,
        bar_time=weekday_ts, smc_m15=snap, numeric_packet=packet, chart_png=png_bytes,
        ml_pred=ml_pred, news_state=NewsGuardState(False, 0, "", []),
        open_position=losing_pos, allow_pyramiding=True,
    )
    assert dec_nomart.action == "HOLD" and dec_nomart.risk_pct == 0.0

    # 2d. Active Safe Pyramiding: profitable position (+0.20R >= +0.15R) IS allowed to PYRAMID!
    win_pos = LivePositionState(304, "BUY", 85000.0, 85100.0, 84500.0, 86000.0, 100.0, 0.20, 2)
    dec_pyr = brain.decide_autonomous_vision(
        symbol="BTCUSDm", price=85100.0, spread_px=12.0, atr_m15=160.0, atr_h1=400.0,
        bar_time=weekday_ts, smc_m15=snap, numeric_packet=packet, chart_png=png_bytes,
        ml_pred=ml_pred, news_state=NewsGuardState(False, 0, "", []),
        open_position=win_pos, allow_pyramiding=True,
    )
    assert dec_pyr.action == "BUY" and dec_pyr.risk_pct == 1.00 and dec_pyr.rr_ratio >= 1.50


def test_layer3_forexfactory_usd_calendar_backup_blackout():
    """Verify Layer 3 ForexFactory JSON calendar enforces USD High (+-30m) and Med (+-15m) blackouts."""
    raw = [
        {"title": "FOMC Rate Decision", "country": "USD", "impact": "High", "date": "2027-01-06T14:00:00-05:00"},
        {"title": "ISM Services PMI", "country": "USD", "impact": "Medium", "date": "2027-01-06T10:00:00-05:00"},
        {"title": "ECB Press Conference", "country": "EUR", "impact": "High", "date": "2027-01-06T14:00:00-05:00"},
        {"title": "Minor Bond Auction", "country": "USD", "impact": "Low", "date": "2027-01-06T14:00:00-05:00"},
    ]
    guard = BreakingNewsGuard(high_cal_window_min=30, med_cal_window_min=15)
    events = guard.parse_ff_calendar_json(raw)
    assert len(events) == 2  # Strictly USD High & Medium only

    # 14:00 EST == 19:00 UTC
    fomc_utc = events[1].event_utc
    ism_utc = events[0].event_utc

    # 20 min before FOMC High -> MUST blackout
    active, until_ts, reason, _ = guard.evaluate_calendar_events(events, now_utc=fomc_utc - 20 * 60)
    assert active is True and "USD HIGH" in reason and until_ts == fomc_utc + 30 * 60

    # 45 min before FOMC High -> NOT blackout yet, but surfaced as upcoming calendar note for Gemini
    active2, _, _, notes = guard.evaluate_calendar_events(events, now_utc=fomc_utc - 45 * 60)
    assert active2 is False and any("FOMC Rate Decision" in n for n in notes)

    # 10 min after ISM Medium -> MUST blackout (+-15m); 20 min after -> clear
    active3, _, reason3, _ = guard.evaluate_calendar_events(events, now_utc=ism_utc + 10 * 60)
    assert active3 is True and "USD MEDIUM" in reason3
    active4, _, _, _ = guard.evaluate_calendar_events(events, now_utc=ism_utc + 20 * 60)
    assert active4 is False
