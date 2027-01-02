"""Autonomous SMC + Calibrated ML (TreeSHAP) + Optional Gemini Decision Engine.

Supports BOTH states cleanly with hard mathematical guardrails:
1. Flat portfolio -> decides BUY / SELL / SKIP, anchors SL/TP strictly to real SMC OB/ATR
   levels (guaranteed R:R >= 1.5), and selects conviction risk tier (0.25% / 0.50% / 1.00%,
   hard-capped at <= 1.50%).
2. Active open position -> sees live PnL, R-multiple, and closed-bar structure to decide
   HOLD or CLOSE (early profit lock or emergency escape before SL/TP).

If `GEMINI_API_KEY` is present in environment/`.env`, invokes Gemini (`gemini-2.5-flash`
JSON mode) with strictly verified real numbers (zero invented prices). Otherwise runs
100% deterministically on Calibrated LightGBM + TreeSHAP + SMC rules with identical schema.
"""

from __future__ import annotations

import json
import os
import urllib.request
from dataclasses import dataclass
from typing import Any

import numpy as np

from src.ai.news_guard import NewsGuardState
from src.ml.smc_calibrated_ml import CalibratedPrediction
from src.smc.detector import SMCSnapshot


@dataclass(frozen=True)
class LivePositionState:
    ticket: int
    side: str          # BUY or SELL
    open_price: float
    current_price: float
    sl: float
    tp: float
    floating_pnl: float
    r_multiple: float
    held_bars: int


@dataclass(frozen=True)
class AutonomousDecision:
    symbol: str
    bar_time: int
    action: str               # Flat: BUY / SELL / SKIP | Open: HOLD / CLOSE
    risk_pct: float           # 0.25 / 0.50 / 1.00 (hard-capped <= 1.50)
    risk_tier_label: str      # PROBE_025 / NORMAL_050 / HIGH_100 / NONE
    entry_ref: float
    stop_loss: float
    take_profit: float
    rr_ratio: float
    prob_buy: float
    prob_sell: float
    prob_hold: float
    top_shap_summary: str
    news_blackout: bool
    news_reason: str
    engine_used: str          # GEMINI+ML_SHAP or CALIBRATED_ML_SHAP
    reason_th: str


class AutonomousSMCBrain:
    """Combines SMC, Calibrated ML/TreeSHAP, Breaking News, and optional Gemini API."""

    def __init__(
        self,
        *,
        gemini_api_key: str | None = None,
        gemini_model: str = "gemini-3.5-flash-lite",
        max_spread_atr_ratio: float = 0.15,
        min_rr: float = 1.50,
        max_risk_cap_pct: float = 1.50,
    ) -> None:
        self.gemini_api_key = (gemini_api_key if gemini_api_key is not None else os.getenv("GEMINI_API_KEY", "")).strip()
        self.gemini_model = (os.getenv("GEMINI_MODEL", "") or gemini_model).strip()
        self.max_spread_atr_ratio = float(max_spread_atr_ratio)
        self.min_rr = float(min_rr)
        self.max_risk_cap_pct = float(max_risk_cap_pct)
        # Cache Gemini verdicts per (symbol, bar_time, mode, r_bucket, news_blackout)
        # to avoid redundant API calls during 10-second live polling on the same closed bar.
        self._gemini_cache: dict[tuple[Any, ...], dict[str, Any] | None] = {}

    @staticmethod
    def _format_shap(top_shap: list[tuple[str, float]]) -> str:
        if not top_shap:
            return "none"
        return ", ".join(f"{name}:{val:+.3f}" for name, val in top_shap[:3])

    def _compute_structural_sl_tp(
        self,
        *,
        side: str,
        price: float,
        atr_m15: float,
        smc: SMCSnapshot,
    ) -> tuple[float, float, float]:
        """Anchor Hard SL & TP strictly to real SMC OB/ATR levels with R:R >= 1.50."""
        a = max(float(atr_m15), 1e-4)
        st = smc.state
        if side == "BUY":
            raw_sl = (st.ob_low - 0.25 * a) if (st.ob_dir == 1 and st.ob_low > 0 and st.ob_low < price) else (price - 1.5 * a)
            sl_dist = float(np.clip(price - raw_sl, 1.2 * a, 2.5 * a))
            sl_px = price - sl_dist
            tp_px = price + max(1.8, self.min_rr) * sl_dist
        else:
            raw_sl = (st.ob_high + 0.25 * a) if (st.ob_dir == -1 and st.ob_high > price) else (price + 1.5 * a)
            sl_dist = float(np.clip(raw_sl - price, 1.2 * a, 2.5 * a))
            sl_px = price + sl_dist
            tp_px = price - max(1.8, self.min_rr) * sl_dist
        rr = round(abs(tp_px - price) / max(sl_dist, 1e-6), 2)
        return round(sl_px, 4), round(tp_px, 4), rr

    def _call_gemini_cached(self, cache_key: tuple[Any, ...], prompt_payload: dict[str, Any]) -> dict[str, Any] | None:
        if cache_key in self._gemini_cache:
            return self._gemini_cache[cache_key]
        res = self._call_gemini_verdict(prompt_payload)
        if len(self._gemini_cache) > 64:
            self._gemini_cache.clear()
        self._gemini_cache[cache_key] = res
        return res

    def _call_gemini_verdict(self, prompt_payload: dict[str, Any]) -> dict[str, Any] | None:
        """Optional Gemini structured JSON decision (strictly grounded in provided real numbers)."""
        if not self.gemini_api_key:
            return None
        url = (
            f"https://generativelanguage.googleapis.com/v1beta/models/"
            f"{self.gemini_model}:generateContent"
        )
        system_inst = (
            "You are a strict risk-first quantitative trading risk committee. "
            "Use ONLY the real MT5 Spot prices, SMC zones, Calibrated ML probabilities, TreeSHAP drivers, "
            "and news headlines provided in JSON. NEVER invent prices. "
            "If flat, return JSON: {\"action\":\"BUY\"|\"SELL\"|\"SKIP\",\"risk_pct\":0.25|0.5|1.0,\"reason_th\":\"short Thai reason\"}. "
            "If holding a position, return JSON: {\"action\":\"HOLD\"|\"CLOSE\",\"risk_pct\":0.0,\"reason_th\":\"short Thai reason\"}."
        )
        body = {
            "system_instruction": {"parts": [{"text": system_inst}]},
            "contents": [{"role": "user", "parts": [{"text": json.dumps(prompt_payload, ensure_ascii=False)}]}],
            "generationConfig": {
                "temperature": 0.1,
                "responseMimeType": "application/json",
            },
        }
        try:
            req = urllib.request.Request(
                url,
                data=json.dumps(body).encode("utf-8"),
                headers={
                    "Content-Type": "application/json",
                    "x-goog-api-key": self.gemini_api_key,
                },
                method="POST",
            )
            with urllib.request.urlopen(req, timeout=6.0) as resp:
                data = json.loads(resp.read().decode("utf-8"))
            text = data["candidates"][0]["content"]["parts"][0]["text"]
            parsed = json.loads(text)
            if isinstance(parsed, dict) and "action" in parsed:
                return parsed
        except Exception:
            return None
        return None

    def decide(
        self,
        *,
        symbol: str,
        price: float,
        spread_px: float,
        atr_m15: float,
        smc_m15: SMCSnapshot,
        h1_bias: int,
        d1_bias: int,
        ml_pred: CalibratedPrediction,
        news_state: NewsGuardState,
        open_position: LivePositionState | None = None,
        allow_pyramiding: bool = True,
        allow_gemini: bool = True,
    ) -> AutonomousDecision:
        """Produce a guardrail-verified AutonomousDecision (flat or open-position)."""
        shap_str = self._format_shap(ml_pred.top_shap)
        if not np.isfinite(price) or price <= 0.0 or not np.isfinite(atr_m15) or atr_m15 <= 0.0:
            return AutonomousDecision(
                symbol=symbol,
                bar_time=smc_m15.bar_time,
                action="HOLD" if open_position is not None else "SKIP",
                risk_pct=0.0,
                risk_tier_label="NONE",
                entry_ref=0.0,
                stop_loss=round(open_position.sl, 4) if open_position is not None else 0.0,
                take_profit=round(open_position.tp, 4) if open_position is not None else 0.0,
                rr_ratio=0.0,
                prob_buy=ml_pred.prob_buy,
                prob_sell=ml_pred.prob_sell,
                prob_hold=ml_pred.prob_hold,
                top_shap_summary=shap_str,
                news_blackout=news_state.blackout_active,
                news_reason=news_state.trigger_headline,
                engine_used="FAILSAFE_GUARD",
                reason_th="พักปลอดภัย: ราคาหรือ ATR เป็น 0 / ตลาดยังไม่พร้อม",
            )
        sp_atr = (spread_px / max(atr_m15, 1e-6)) if atr_m15 > 0 else 1.0
        st = smc_m15.state

        # --- CASE A: HOLDING AN OPEN POSITION (Decide HOLD vs CLOSE) ---
        if open_position is not None:
            op_dir = 1 if open_position.side.upper() == "BUY" else -1
            opposing_bos = (st.bos_dir == -op_dir)
            strong_counter_ml = (
                (op_dir == 1 and ml_pred.prob_sell >= 0.58)
                or (op_dir == -1 and ml_pred.prob_buy >= 0.58)
            )
            det_action = "HOLD"
            det_reason = f"ถือต่อ ({open_position.r_multiple:+.2f}R) โครงสร้างยังตามหน้า {open_position.side}"

            if news_state.blackout_active and open_position.r_multiple >= 0.50:
                det_action = "CLOSE"
                det_reason = f"ล็อกกำไรหนีข่าวด่วน ({open_position.r_multiple:+.2f}R): {news_state.trigger_headline[:48]}"
            elif opposing_bos and strong_counter_ml and open_position.r_multiple <= -0.35:
                det_action = "CLOSE"
                det_reason = f"หนีตายก่อนชน SL: เกิด BOS สวนทาง + ML สวน {max(ml_pred.prob_buy, ml_pred.prob_sell)*100:.0f}%"
            elif opposing_bos and open_position.r_multiple >= 0.80:
                det_action = "CLOSE"
                det_reason = f"เก็บกำไรก่อนกลับตัว ({open_position.r_multiple:+.2f}R): เกิด BOS สวนทางบน M15"

            engine_used = "CALIBRATED_ML_SHAP"
            final_action, final_reason = det_action, det_reason

            if allow_gemini and self.gemini_api_key:
                r_bucket = int(round(open_position.r_multiple * 4.0))  # 0.25R buckets
                cache_key = (
                    symbol,
                    smc_m15.bar_time,
                    "MANAGE",
                    open_position.ticket,
                    r_bucket,
                    bool(news_state.blackout_active),
                )
                gem = self._call_gemini_cached(
                    cache_key,
                    {
                        "mode": "MANAGE_OPEN_POSITION",
                        "symbol": symbol,
                        "position": open_position.__dict__,
                        "smc_m15": {
                            "bos_dir": st.bos_dir,
                            "ob_dir": st.ob_dir,
                            "fvg_dir": st.fvg_dir,
                        },
                        "h1_bias": h1_bias,
                        "d1_bias": d1_bias,
                        "calibrated_ml": {
                            "prob_buy": ml_pred.prob_buy,
                            "prob_sell": ml_pred.prob_sell,
                            "prob_hold": ml_pred.prob_hold,
                            "top_shap": ml_pred.top_shap,
                        },
                        "news_blackout": news_state.blackout_active,
                        "headlines": news_state.recent_headlines[:4],
                    },
                )
                if gem and str(gem.get("action", "")).upper() in ("HOLD", "CLOSE"):
                    engine_used = "GEMINI+ML_SHAP"
                    final_action = str(gem["action"]).upper()
                    final_reason = str(gem.get("reason_th") or det_reason)[:140]

            if final_action == "CLOSE" or not allow_pyramiding or open_position.r_multiple < 0.25 or news_state.blackout_active:
                return AutonomousDecision(
                    symbol=symbol,
                    bar_time=smc_m15.bar_time,
                    action=final_action,
                    risk_pct=0.0,
                    risk_tier_label="MANAGE",
                    entry_ref=round(price, 4),
                    stop_loss=round(open_position.sl, 4),
                    take_profit=round(open_position.tp, 4),
                    rr_ratio=0.0,
                    prob_buy=ml_pred.prob_buy,
                    prob_sell=ml_pred.prob_sell,
                    prob_hold=ml_pred.prob_hold,
                    top_shap_summary=shap_str,
                    news_blackout=news_state.blackout_active,
                    news_reason=news_state.trigger_headline,
                    engine_used=engine_used,
                    reason_th=final_reason,
                )
            # Safe Anti-Martingale Pyramiding: open position is healthy & profitable, allow checking same-side add-on!

        # --- CASE B: FLAT PORTFOLIO (Hard Blackout / Spread Guards FIRST — AI CANNOT OVERRIDE!) ---
        if news_state.blackout_active:
            return AutonomousDecision(
                symbol=symbol,
                bar_time=smc_m15.bar_time,
                action="SKIP",
                risk_pct=0.0,
                risk_tier_label="NONE",
                entry_ref=round(price, 4),
                stop_loss=0.0,
                take_profit=0.0,
                rr_ratio=0.0,
                prob_buy=ml_pred.prob_buy,
                prob_sell=ml_pred.prob_sell,
                prob_hold=ml_pred.prob_hold,
                top_shap_summary=shap_str,
                news_blackout=True,
                news_reason=news_state.trigger_headline,
                engine_used="HARD_GUARD",
                reason_th=f"ล็อกหยุดเทรดข่าวด่วน 45 นาที: {news_state.trigger_headline[:55]}",
            )

        if sp_atr > self.max_spread_atr_ratio:
            return AutonomousDecision(
                symbol=symbol,
                bar_time=smc_m15.bar_time,
                action="SKIP",
                risk_pct=0.0,
                risk_tier_label="NONE",
                entry_ref=round(price, 4),
                stop_loss=0.0,
                take_profit=0.0,
                rr_ratio=0.0,
                prob_buy=ml_pred.prob_buy,
                prob_sell=ml_pred.prob_sell,
                prob_hold=ml_pred.prob_hold,
                top_shap_summary=shap_str,
                news_blackout=False,
                news_reason="",
                engine_used="HARD_GUARD",
                reason_th=f"งดยิง: Spread/ATR = {sp_atr:.2f} > {self.max_spread_atr_ratio:.2f}",
            )

        # Deterministic Calibrated ML + SMC Confluence Engine
        cand_side = "SKIP"
        dir_prob = 0.0
        if ml_pred.prob_buy >= 0.42 and ml_pred.prob_buy > ml_pred.prob_sell + 0.06 and h1_bias > 0 and st.bos_dir >= 0:
            cand_side = "BUY"
            dir_prob = ml_pred.prob_buy
        elif ml_pred.prob_sell >= 0.42 and ml_pred.prob_sell > ml_pred.prob_buy + 0.06 and h1_bias < 0 and st.bos_dir <= 0:
            cand_side = "SELL"
            dir_prob = ml_pred.prob_sell

        # Never pyramid against an existing open position's direction
        if open_position is not None and cand_side != open_position.side.upper():
            cand_side = "SKIP"

        if cand_side == "SKIP":
            return AutonomousDecision(
                symbol=symbol,
                bar_time=smc_m15.bar_time,
                action="HOLD" if open_position is not None else "SKIP",
                risk_pct=0.0,
                risk_tier_label="MANAGE" if open_position is not None else "NONE",
                entry_ref=round(price, 4),
                stop_loss=round(open_position.sl, 4) if open_position is not None else 0.0,
                take_profit=round(open_position.tp, 4) if open_position is not None else 0.0,
                rr_ratio=0.0,
                prob_buy=ml_pred.prob_buy,
                prob_sell=ml_pred.prob_sell,
                prob_hold=ml_pred.prob_hold,
                top_shap_summary=shap_str,
                news_blackout=False,
                news_reason="",
                engine_used="CALIBRATED_ML_SHAP",
                reason_th=(
                    f"ถือต่อ ({open_position.r_multiple:+.2f}R) + รอจังหวะซ้อนไม้เพิ่ม"
                    if open_position is not None
                    else f"รอจังหวะชัด (ML BUY {ml_pred.prob_buy*100:.0f}% / SELL {ml_pred.prob_sell*100:.0f}% | H1={h1_bias:+d} BOS={st.bos_dir:+d})"
                ),
            )

        # Dynamic Risk Tiering (0.25% Probe / 0.50% Normal / 1.00% High Conviction)
        d_sign = 1 if cand_side == "BUY" else -1
        smc_confirm_hit = (st.ob_confirm and st.ob_dir == d_sign) or (st.fvg_in_zone and st.fvg_dir == d_sign)
        d1_aligned = (d1_bias == d_sign)

        if dir_prob >= 0.56 and smc_confirm_hit and d1_aligned:
            risk_pct, tier_lbl = 1.00, "HIGH_100"
        elif dir_prob >= 0.48 and (smc_confirm_hit or d1_aligned):
            risk_pct, tier_lbl = 0.50, "NORMAL_050"
        else:
            risk_pct, tier_lbl = 0.25, "PROBE_025"

        sl_px, tp_px, rr = self._compute_structural_sl_tp(side=cand_side, price=price, atr_m15=atr_m15, smc=smc_m15)
        reason_th = (
            f"SMC+ML {cand_side} ({dir_prob*100:.0f}%) | Risk {risk_pct:.2f}% ({tier_lbl}) | "
            f"BOS={st.bos_dir:+d} OB={st.ob_dir:+d} FVG={st.fvg_dir:+d}"
        )
        engine_used = "CALIBRATED_ML_SHAP"

        # Optional Gemini Autonomous Review (can confirm, downsize/upsize within 0.25/0.50/1.00, or SKIP)
        if allow_gemini and self.gemini_api_key:
            cache_key = (
                symbol,
                smc_m15.bar_time,
                "ENTRY",
                cand_side,
                open_position.ticket if open_position is not None else 0,
            )
            gem = self._call_gemini_cached(
                cache_key,
                {
                    "mode": "FLAT_ENTRY_DECISION",
                    "symbol": symbol,
                    "spot_price": price,
                    "spread_atr_ratio": round(sp_atr, 4),
                    "candidate": {"side": cand_side, "sl": sl_px, "tp": tp_px, "rr": rr, "default_risk_pct": risk_pct},
                    "smc_m15": {
                        "bos_dir": st.bos_dir,
                        "ob_dir": st.ob_dir,
                        "ob_retest": st.ob_retest,
                        "ob_confirm": st.ob_confirm,
                        "fvg_dir": st.fvg_dir,
                        "fvg_in_zone": st.fvg_in_zone,
                    },
                    "htf_bias": {"h1": h1_bias, "d1": d1_bias},
                    "calibrated_ml": {
                        "prob_buy": ml_pred.prob_buy,
                        "prob_sell": ml_pred.prob_sell,
                        "prob_hold": ml_pred.prob_hold,
                        "top_shap": ml_pred.top_shap,
                    },
                    "headlines": news_state.recent_headlines[:5],
                },
            )
            if gem:
                g_act = str(gem.get("action", "")).upper()
                if g_act == "SKIP":
                    return AutonomousDecision(
                        symbol=symbol,
                        bar_time=smc_m15.bar_time,
                        action="HOLD" if open_position is not None else "SKIP",
                        risk_pct=0.0,
                        risk_tier_label="MANAGE" if open_position is not None else "NONE",
                        entry_ref=round(price, 4),
                        stop_loss=round(open_position.sl, 4) if open_position is not None else 0.0,
                        take_profit=round(open_position.tp, 4) if open_position is not None else 0.0,
                        rr_ratio=0.0,
                        prob_buy=ml_pred.prob_buy,
                        prob_sell=ml_pred.prob_sell,
                        prob_hold=ml_pred.prob_hold,
                        top_shap_summary=shap_str,
                        news_blackout=False,
                        news_reason="",
                        engine_used="GEMINI+ML_SHAP",
                        reason_th=str(
                            gem.get("reason_th")
                            or ("ถือต่อ: Gemini งดซ้อนไม้เพิ่ม" if open_position is not None else "Gemini สั่งข้ามเพื่อความปลอดภัย")
                        )[:140],
                    )
                if g_act == cand_side:
                    engine_used = "GEMINI+ML_SHAP"
                    try:
                        g_risk = float(gem.get("risk_pct", risk_pct))
                        # Snap to strict allowed tiers (0.25 / 0.50 / 1.00) and enforce hard cap <= 1.50%
                        allowed = [0.25, 0.50, 1.00]
                        risk_pct = min(self.max_risk_cap_pct, min(allowed, key=lambda x: abs(x - g_risk)))
                        tier_lbl = {0.25: "PROBE_025", 0.50: "NORMAL_050", 1.00: "HIGH_100"}[risk_pct]
                    except Exception:
                        pass
                    reason_th = str(gem.get("reason_th") or reason_th)[:140]

        risk_pct = min(risk_pct, self.max_risk_cap_pct)
        return AutonomousDecision(
            symbol=symbol,
            bar_time=smc_m15.bar_time,
            action=cand_side,
            risk_pct=risk_pct,
            risk_tier_label=tier_lbl,
            entry_ref=round(price, 4),
            stop_loss=sl_px,
            take_profit=tp_px,
            rr_ratio=rr,
            prob_buy=ml_pred.prob_buy,
            prob_sell=ml_pred.prob_sell,
            prob_hold=ml_pred.prob_hold,
            top_shap_summary=shap_str,
            news_blackout=False,
            news_reason="",
            engine_used=engine_used,
            reason_th=reason_th,
        )
