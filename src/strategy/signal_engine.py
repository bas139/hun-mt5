"""Hybrid Signal Engine combining causal Chart Patterns, Candlesticks, and LightGBM ML probabilities."""

from __future__ import annotations

import uuid
import numpy as np
import pandas as pd

from src.data.symbols import get_symbol_spec, normalize_symbol
from src.ml.indicators import atr_series
from src.ml.model import PatternMLModel
from src.models import BotConfig, DetectedPattern, MLPrediction, SRZone, TradeSignal
from src.patterns.detector import PatternDetector


class SignalEngine:
    """Evaluates closed candles to produce deterministic, non-repainting trade signals."""

    def __init__(self, pattern_detector: PatternDetector | None = None) -> None:
        self.pattern_detector = pattern_detector or PatternDetector()

    def evaluate(
        self,
        *,
        symbol: str,
        timeframe: str,
        df: pd.DataFrame,
        ml_prediction: MLPrediction,
        config: BotConfig,
        exclude_forming_bar: bool = False,
    ) -> tuple[TradeSignal, list[DetectedPattern], list[SRZone]]:
        sym = normalize_symbol(symbol)
        spec = get_symbol_spec(sym)

        eval_df = df.iloc[:-1].reset_index(drop=True) if (exclude_forming_bar and len(df) > 40) else df
        if len(eval_df) < 30:
            sig = TradeSignal(
                id=str(uuid.uuid4())[:12],
                timestamp=int(eval_df["time"].iloc[-1]) if not eval_df.empty else 0,
                symbol=sym,
                timeframe=timeframe,
                action="HOLD",
                composite_score=0.0,
                entry_price=float(eval_df["close"].iloc[-1]) if not eval_df.empty else 0.0,
                stop_loss=0.0,
                take_profit=0.0,
                risk_reward=0.0,
                ml_prediction=ml_prediction,
                status="FILTERED",
                filter_reason="ข้อมูลกราฟยังไม่เพียงพอ (< 30 แท่ง)",
                reason_th="รอข้อมูลแท่งเทียนเพิ่มเติมก่อนวิเคราะห์สัญญาณ",
            )
            return sig, [], []

        patterns, sr_zones, _ = self.pattern_detector.scan_latest(eval_df)
        last_bar = eval_df.iloc[-1]
        ts = int(last_bar["time"])
        close_price = float(last_bar["close"])
        bar_range = float(last_bar["high"]) - float(last_bar["low"])
        atr_val = float(atr_series(eval_df["high"], eval_df["low"], eval_df["close"], 14).iloc[-1])
        atr_val = max(atr_val, spec.point * 10)

        # Anomaly / news spike guard
        if bar_range > 4.5 * atr_val:
            sig = TradeSignal(
                id=str(uuid.uuid4())[:12],
                timestamp=ts,
                symbol=sym,
                timeframe=timeframe,
                action="HOLD",
                composite_score=0.0,
                entry_price=close_price,
                stop_loss=0.0,
                take_profit=0.0,
                risk_reward=0.0,
                patterns=patterns,
                ml_prediction=ml_prediction,
                status="FILTERED",
                filter_reason="ความผันผวนแท่งล่าสุดสูงผิดปกติ (> 4.5x ATR)",
                reason_th="ข้ามแท่งผันผวนรุนแรง (ข่าว/Spike) เพื่อป้องกัน Slippage",
            )
            return sig, patterns, sr_zones

        buy_pats = [p for p in patterns if p.direction == "BUY"]
        sell_pats = [p for p in patterns if p.direction == "SELL"]
        top_buy = max((p.confidence for p in buy_pats), default=0.0)
        top_sell = max((p.confidence for p in sell_pats), default=0.0)

        # Conflict guard: simultaneous strong opposing chart patterns
        buy_chart = max((p.confidence for p in buy_pats if p.category == "chart"), default=0.0)
        sell_chart = max((p.confidence for p in sell_pats if p.category == "chart"), default=0.0)
        if buy_chart >= config.min_pattern_confidence and sell_chart >= config.min_pattern_confidence:
            sig = TradeSignal(
                id=str(uuid.uuid4())[:12],
                timestamp=ts,
                symbol=sym,
                timeframe=timeframe,
                action="HOLD",
                composite_score=0.0,
                entry_price=close_price,
                stop_loss=0.0,
                take_profit=0.0,
                risk_reward=0.0,
                patterns=patterns,
                ml_prediction=ml_prediction,
                status="FILTERED",
                filter_reason="พบรูปแบบกราฟฝั่ง BUY และ SELL ขัดแย้งกันพร้อมกัน",
                reason_th="สัญญาณโครงสร้างกราฟขัดแย้งกัน จึงรอให้เลือกทางชัดเจน",
            )
            return sig, patterns, sr_zones

        # Determine dominant candidate direction
        candidate_dir: str = "HOLD"
        relevant_pats: list[DetectedPattern] = []
        pattern_score = 0.0
        ml_dir_prob = ml_prediction.prob_hold

        buy_ml = ml_prediction.prob_buy
        sell_ml = ml_prediction.prob_sell

        if top_buy > top_sell and (top_buy > 0 or not config.require_pattern_confirmation):
            candidate_dir = "BUY"
            relevant_pats = buy_pats
            pattern_score = top_buy
            ml_dir_prob = buy_ml
        elif top_sell > top_buy and (top_sell > 0 or not config.require_pattern_confirmation):
            candidate_dir = "SELL"
            relevant_pats = sell_pats
            pattern_score = top_sell
            ml_dir_prob = sell_ml
        elif not config.require_pattern_confirmation and ml_prediction.model_ready:
            if buy_ml >= config.min_ml_confidence and buy_ml > sell_ml:
                candidate_dir = "BUY"
                ml_dir_prob = buy_ml
            elif sell_ml >= config.min_ml_confidence and sell_ml > buy_ml:
                candidate_dir = "SELL"
                ml_dir_prob = sell_ml

        if candidate_dir == "HOLD":
            sig = TradeSignal(
                id=str(uuid.uuid4())[:12],
                timestamp=ts,
                symbol=sym,
                timeframe=timeframe,
                action="HOLD",
                composite_score=round(max(buy_ml, sell_ml) * 0.5, 3),
                entry_price=close_price,
                stop_loss=0.0,
                take_profit=0.0,
                risk_reward=0.0,
                patterns=patterns,
                ml_prediction=ml_prediction,
                status="SIGNAL_ONLY",
                reason_th="ยังไม่พบรูปแบบกราฟที่ยืนยันทิศทางชัดเจน (HOLD)",
            )
            return sig, patterns, sr_zones

        # Confluence boost when multiple patterns align in same direction
        if len(relevant_pats) >= 2:
            pattern_score = min(0.96, pattern_score + 0.05)

        if ml_prediction.model_ready:
            composite = 0.52 * pattern_score + 0.48 * ml_dir_prob
        else:
            composite = pattern_score

        # Validate thresholds
        filter_reasons: list[str] = []
        if config.require_pattern_confirmation and pattern_score < config.min_pattern_confidence:
            filter_reasons.append(
                f"ความเชื่อมั่นรูปแบบกราฟต่ำ ({pattern_score:.0%} < {config.min_pattern_confidence:.0%})"
            )
        if ml_prediction.model_ready and ml_dir_prob < config.min_ml_confidence:
            filter_reasons.append(
                f"ความน่าจะเป็น ML {candidate_dir} ต่ำ ({ml_dir_prob:.0%} < {config.min_ml_confidence:.0%})"
            )
        if ml_prediction.model_ready:
            opposing_ml = sell_ml if candidate_dir == "BUY" else buy_ml
            if opposing_ml > ml_dir_prob + 0.08:
                filter_reasons.append(
                    f"ML ให้ความน่าจะเป็นฝั่งตรงข้ามสูงกว่า ({opposing_ml:.0%} vs {ml_dir_prob:.0%})"
                )

        # Compute SL / TP from pattern invalidation & target, clamped by ATR safety envelope
        primary_pat = relevant_pats[0] if relevant_pats else None
        default_sl_dist = config.sl_atr_mult * atr_val
        min_sl_dist = 0.8 * atr_val
        max_sl_dist = 2.8 * atr_val

        if candidate_dir == "BUY":
            raw_sl_dist = (close_price - primary_pat.invalidation_price) if primary_pat else default_sl_dist
            sl_dist = float(np.clip(raw_sl_dist, min_sl_dist, max_sl_dist))
            stop_loss = round(close_price - sl_dist, spec.digits)

            min_tp_dist = max(config.min_rr_ratio * sl_dist, config.tp_atr_mult * atr_val)
            pat_tp_dist = (primary_pat.target_price - close_price) if primary_pat else min_tp_dist
            tp_dist = max(min_tp_dist, min(pat_tp_dist, 4.5 * sl_dist))
            take_profit = round(close_price + tp_dist, spec.digits)
        else:
            raw_sl_dist = (primary_pat.invalidation_price - close_price) if primary_pat else default_sl_dist
            sl_dist = float(np.clip(raw_sl_dist, min_sl_dist, max_sl_dist))
            stop_loss = round(close_price + sl_dist, spec.digits)

            min_tp_dist = max(config.min_rr_ratio * sl_dist, config.tp_atr_mult * atr_val)
            pat_tp_dist = (close_price - primary_pat.target_price) if primary_pat else min_tp_dist
            tp_dist = max(min_tp_dist, min(pat_tp_dist, 4.5 * sl_dist))
            take_profit = round(close_price - tp_dist, spec.digits)

        rr_ratio = round(tp_dist / max(sl_dist, 1e-9), 2)
        if rr_ratio < config.min_rr_ratio:
            filter_reasons.append(f"Risk:Reward ต่ำกว่าเกณฑ์ ({rr_ratio:.2f} < {config.min_rr_ratio:.2f})")

        pat_names = ", ".join(p.name for p in relevant_pats[:2]) if relevant_pats else "ML Structure"
        ml_text = f"ML {candidate_dir} {ml_dir_prob:.0%}" if ml_prediction.model_ready else "ML ยังไม่เทรน"
        reason_th = (
            f"สัญญาณ {candidate_dir} จาก {pat_names} (Pattern {pattern_score:.0%}, {ml_text}) "
            f"Entry {close_price:.{spec.digits}f} | SL {stop_loss:.{spec.digits}f} | "
            f"TP {take_profit:.{spec.digits}f} (R:R 1:{rr_ratio:.2f})"
        )

        if filter_reasons:
            sig = TradeSignal(
                id=str(uuid.uuid4())[:12],
                timestamp=ts,
                symbol=sym,
                timeframe=timeframe,
                action="HOLD",
                composite_score=round(composite, 3),
                entry_price=close_price,
                stop_loss=stop_loss,
                take_profit=take_profit,
                risk_reward=rr_ratio,
                patterns=patterns,
                ml_prediction=ml_prediction,
                status="FILTERED",
                filter_reason=" | ".join(filter_reasons),
                reason_th=f"{reason_th} — ถูกกรอง: {' ; '.join(filter_reasons)}",
            )
            return sig, patterns, sr_zones

        sig = TradeSignal(
            id=str(uuid.uuid4())[:12],
            timestamp=ts,
            symbol=sym,
            timeframe=timeframe,
            action=candidate_dir,  # type: ignore[arg-type]
            composite_score=round(composite, 3),
            entry_price=close_price,
            stop_loss=stop_loss,
            take_profit=take_profit,
            risk_reward=rr_ratio,
            patterns=patterns,
            ml_prediction=ml_prediction,
            status="SIGNAL_ONLY",
            reason_th=reason_th,
        )
        return sig, patterns, sr_zones
