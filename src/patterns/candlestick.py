"""Context-aware Japanese candlestick pattern recognizer."""

from __future__ import annotations

import numpy as np

from src.models import DetectedPattern, PatternPoint, SRZone


def detect_candlestick_patterns(
    opens: np.ndarray,
    highs: np.ndarray,
    lows: np.ndarray,
    closes: np.ndarray,
    times: np.ndarray,
    atr: np.ndarray,
    end_idx: int,
    sr_zones: list[SRZone] | None = None,
) -> list[DetectedPattern]:
    """Detect high-signal candlestick patterns strictly at bar `end_idx`."""
    if end_idx < 3:
        return []

    patterns: list[DetectedPattern] = []
    cur_atr = max(float(atr[end_idx]), 1e-9)

    o0, h0, l0, c0 = float(opens[end_idx]), float(highs[end_idx]), float(lows[end_idx]), float(closes[end_idx])
    o1, h1, l1, c1 = float(opens[end_idx - 1]), float(highs[end_idx - 1]), float(lows[end_idx - 1]), float(closes[end_idx - 1])
    o2, h2, l2, c2 = float(opens[end_idx - 2]), float(highs[end_idx - 2]), float(lows[end_idx - 2]), float(closes[end_idx - 2])

    t0 = int(times[end_idx])
    rng0 = max(h0 - l0, 1e-9)
    rng1 = max(h1 - l1, 1e-9)
    body0 = abs(c0 - o0)
    body1 = abs(c1 - o1)
    body2 = abs(c2 - o2)
    upper_wick0 = h0 - max(o0, c0)
    lower_wick0 = min(o0, c0) - l0

    near_support = False
    near_resistance = False
    if sr_zones:
        for z in sr_zones:
            if z.kind == "support" and abs(l0 - z.level) <= 0.75 * cur_atr:
                near_support = True
            if z.kind == "resistance" and abs(h0 - z.level) <= 0.75 * cur_atr:
                near_resistance = True

    def _add(
        name: str,
        thai_name: str,
        direction: str,
        conf: float,
        inval: float,
        target: float,
        reason_th: str,
    ) -> None:
        patterns.append(
            DetectedPattern(
                id=f"candle_{name.lower().replace(' ', '_')}_{end_idx}",
                name=name,
                thai_name=thai_name,
                category="candlestick",
                direction=direction,  # type: ignore[arg-type]
                confidence=round(min(0.95, max(0.35, conf)), 3),
                detected_at_idx=end_idx,
                detected_time=t0,
                entry_price=c0,
                invalidation_price=inval,
                target_price=target,
                points=[PatternPoint(label=name, time=t0, price=l0 if direction == "BUY" else h0)],
                reason_th=reason_th,
            )
        )

    # 1. Bullish / Bearish Engulfing
    if c1 < o1 and c0 > o0 and body0 >= 0.45 * cur_atr and o0 <= c1 + 0.1 * cur_atr and c0 >= o1 and body0 > body1 * 1.1:
        conf = 0.62 + (0.10 if near_support else 0.0) + min(0.12, (body0 / cur_atr - 0.5) * 0.12)
        sl = min(l0, l1) - 0.35 * cur_atr
        tp = c0 + 2.0 * max(c0 - sl, cur_atr)
        _add(
            "Bullish Engulfing",
            "แท่งเทียนกลืนกินขาขึ้น (Bullish Engulfing)",
            "BUY",
            conf,
            sl,
            tp,
            f"แท่งเขียวปิดกลืนกินแท่งแดงก่อนหน้าเต็มลำ{ ' บริเวณแนวรับสำคัญ' if near_support else '' }",
        )
    elif c1 > o1 and c0 < o0 and body0 >= 0.45 * cur_atr and o0 >= c1 - 0.1 * cur_atr and c0 <= o1 and body0 > body1 * 1.1:
        conf = 0.62 + (0.10 if near_resistance else 0.0) + min(0.12, (body0 / cur_atr - 0.5) * 0.12)
        sl = max(h0, h1) + 0.35 * cur_atr
        tp = c0 - 2.0 * max(sl - c0, cur_atr)
        _add(
            "Bearish Engulfing",
            "แท่งเทียนกลืนกินขาลง (Bearish Engulfing)",
            "SELL",
            conf,
            sl,
            tp,
            f"แท่งแดงปิดกลืนกินแท่งเขียวก่อนหน้าเต็มลำ{ ' บริเวณแนวต้านสำคัญ' if near_resistance else '' }",
        )

    # 2. Bullish Hammer / Bearish Shooting Star (Pin Bar)
    if rng0 >= 0.65 * cur_atr and lower_wick0 >= max(2.0 * max(body0, 1e-6), 0.55 * rng0) and upper_wick0 <= 0.25 * rng0 and c0 >= l0 + 0.60 * rng0:
        conf = 0.60 + (0.12 if near_support else 0.0) + min(0.12, (lower_wick0 / rng0 - 0.55) * 0.3)
        sl = l0 - 0.3 * cur_atr
        tp = c0 + 2.0 * max(c0 - sl, cur_atr)
        _add(
            "Bullish Pin Bar",
            "พินบาร์กลับตัวขาขึ้น (Hammer / Pin Bar)",
            "BUY",
            conf,
            sl,
            tp,
            f"เกิดไส้เทียนด้านล่างยาวปฏิเสธการลงแรง{ ' ที่แนวรับ' if near_support else '' }",
        )
    elif rng0 >= 0.65 * cur_atr and upper_wick0 >= max(2.0 * max(body0, 1e-6), 0.55 * rng0) and lower_wick0 <= 0.25 * rng0 and c0 <= h0 - 0.60 * rng0:
        conf = 0.60 + (0.12 if near_resistance else 0.0) + min(0.12, (upper_wick0 / rng0 - 0.55) * 0.3)
        sl = h0 + 0.3 * cur_atr
        tp = c0 - 2.0 * max(sl - c0, cur_atr)
        _add(
            "Bearish Pin Bar",
            "พินบาร์กลับตัวขาลง (Shooting Star / Pin Bar)",
            "SELL",
            conf,
            sl,
            tp,
            f"เกิดไส้เทียนด้านบนยาวปฏิเสธการขึ้นแรง{ ' ที่แนวต้าน' if near_resistance else '' }",
        )

    # 3. Morning Star / Evening Star (3-bar reversal)
    if c2 < o2 and body2 >= 0.45 * cur_atr and body1 <= 0.45 * body2 and c0 > o0 and c0 >= (o2 + c2) * 0.5:
        conf = 0.65 + (0.10 if near_support else 0.0)
        sl = min(l0, l1, l2) - 0.35 * cur_atr
        tp = c0 + 2.0 * max(c0 - sl, cur_atr)
        _add(
            "Morning Star",
            "มอร์นิ่งสตาร์กลับตัวขาขึ้น (Morning Star)",
            "BUY",
            conf,
            sl,
            tp,
            "โครงสร้างแท่งเทียน 3 แท่งกลับตัวจากแรงขายเป็นแรงซื้อ (Morning Star)",
        )
    elif c2 > o2 and body2 >= 0.45 * cur_atr and body1 <= 0.45 * body2 and c0 < o0 and c0 <= (o2 + c2) * 0.5:
        conf = 0.65 + (0.10 if near_resistance else 0.0)
        sl = max(h0, h1, h2) + 0.35 * cur_atr
        tp = c0 - 2.0 * max(sl - c0, cur_atr)
        _add(
            "Evening Star",
            "อีฟนิ่งสตาร์กลับตัวขาลง (Evening Star)",
            "SELL",
            conf,
            sl,
            tp,
            "โครงสร้างแท่งเทียน 3 แท่งกลับตัวจากแรงซื้อเป็นแรงขาย (Evening Star)",
        )

    # 4. Inside Bar Breakout
    is_inside = h1 <= h2 and l1 >= l2 and rng1 <= 0.85 * max(h2 - l2, 1e-9)
    if is_inside and c0 > h2 and body0 >= 0.35 * cur_atr:
        sl = l1 - 0.3 * cur_atr
        tp = c0 + 1.8 * max(c0 - sl, cur_atr)
        _add(
            "Inside Bar Breakout Bull",
            "เบรกเอาต์ Inside Bar ขาขึ้น",
            "BUY",
            0.59,
            sl,
            tp,
            "ราคาบีบตัวแบบ Inside Bar แล้วทะลุกรอบบนด้วยแท่งเทียนแข็งแรง",
        )
    elif is_inside and c0 < l2 and body0 >= 0.35 * cur_atr:
        sl = h1 + 0.3 * cur_atr
        tp = c0 - 1.8 * max(sl - c0, cur_atr)
        _add(
            "Inside Bar Breakout Bear",
            "เบรกเอาต์ Inside Bar ขาลง",
            "SELL",
            0.59,
            sl,
            tp,
            "ราคาบีบตัวแบบ Inside Bar แล้วหลุดกรอบล่างด้วยแท่งเทียนแข็งแรง",
        )

    return patterns
