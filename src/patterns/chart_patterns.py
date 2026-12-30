"""Causal geometric chart pattern recognizer (Double Top/Bottom, H&S, Triangles, Wedges, Flags)."""

from __future__ import annotations

import numpy as np

from src.models import DetectedPattern, PatternLine, PatternPoint
from src.patterns.pivots import Pivot


def _fit_line(pts: list[Pivot]) -> tuple[float, float]:
    """Fit linear line y = slope * idx + intercept over pivots."""
    xs = np.array([float(p.idx) for p in pts], dtype=np.float64)
    ys = np.array([float(p.price) for p in pts], dtype=np.float64)
    if len(xs) < 2 or np.allclose(xs, xs[0]):
        return 0.0, float(ys[-1])
    slope, intercept = np.polyfit(xs, ys, 1)
    return float(slope), float(intercept)


def _line_val(slope: float, intercept: float, idx: int) -> float:
    return slope * float(idx) + intercept


def _detect_double_top_bottom(
    pivots: list[Pivot],
    closes: np.ndarray,
    highs: np.ndarray,
    lows: np.ndarray,
    times: np.ndarray,
    atr_val: float,
    end_idx: int,
) -> list[DetectedPattern]:
    out: list[DetectedPattern] = []
    if len(pivots) < 3:
        return out

    close_now = float(closes[end_idx])
    prev_close = float(closes[end_idx - 1]) if end_idx > 0 else close_now
    t_now = int(times[end_idx])

    # Search recent triplets of alternating pivots: H-L-H (Double Top) or L-H-L (Double Bottom)
    recent = [p for p in pivots[-10:] if end_idx - p.idx <= 85]
    for k in range(len(recent) - 2):
        p1, mid, p2 = recent[k], recent[k + 1], recent[k + 2]
        sep = p2.idx - p1.idx
        if not (4 <= sep <= 50):
            continue
        if end_idx - p2.idx > 14:
            continue

        # Double Top: H - L - H
        if p1.kind == "H" and mid.kind == "L" and p2.kind == "H":
            top_diff = abs(p1.price - p2.price)
            height = max(p1.price, p2.price) - mid.price
            if top_diff <= max(0.75 * atr_val, 0.005 * p1.price) and height >= 1.15 * atr_val:
                neckline = mid.price
                peak = max(p1.price, p2.price)
                broke_neck = close_now <= neckline + 0.15 * atr_val and prev_close >= neckline - 0.15 * atr_val
                dropping_from_p2 = (
                    end_idx - p2.idx <= 8
                    and close_now < p2.price - 0.35 * height
                    and close_now < float(closes[max(0, end_idx - 2)])
                )
                if broke_neck or dropping_from_p2:
                    symmetry = max(0.0, 1.0 - top_diff / max(atr_val, 1e-9))
                    conf = 0.58 + 0.16 * symmetry + (0.12 if close_now < neckline else 0.04)
                    inval = peak + 0.35 * atr_val
                    target = neckline - height
                    out.append(
                        DetectedPattern(
                            id=f"double_top_{p1.idx}_{p2.idx}_{end_idx}",
                            name="Double Top",
                            thai_name="ดับเบิ้ลท็อป (Double Top)",
                            category="chart",
                            direction="SELL",
                            confidence=round(min(0.95, conf), 3),
                            detected_at_idx=end_idx,
                            detected_time=t_now,
                            entry_price=close_now,
                            invalidation_price=inval,
                            target_price=target,
                            lines=[
                                PatternLine(
                                    label="Neckline",
                                    style="dashed",
                                    color="#EF4444",
                                    points=[(p1.time, neckline), (t_now, neckline)],
                                ),
                                PatternLine(
                                    label="Double Top W",
                                    style="solid",
                                    color="#38BDF8",
                                    points=[
                                        (p1.time, p1.price),
                                        (mid.time, mid.price),
                                        (p2.time, p2.price),
                                        (t_now, close_now),
                                    ],
                                ),
                            ],
                            points=[
                                PatternPoint(label="Top 1", time=p1.time, price=p1.price),
                                PatternPoint(label="Neck", time=mid.time, price=mid.price),
                                PatternPoint(label="Top 2", time=p2.time, price=p2.price),
                            ],
                            reason_th=(
                                f"เกิดจุดสูงสุดคู่ (Double Top) ใกล้ระดับเดียวกัน {peak:.2f} "
                                f"และราคาหลุด/กดดันแนวรับ Neckline {neckline:.2f}"
                            ),
                        )
                    )

        # Double Bottom: L - H - L
        if p1.kind == "L" and mid.kind == "H" and p2.kind == "L":
            bot_diff = abs(p1.price - p2.price)
            height = mid.price - min(p1.price, p2.price)
            if bot_diff <= max(0.75 * atr_val, 0.005 * p1.price) and height >= 1.15 * atr_val:
                neckline = mid.price
                trough = min(p1.price, p2.price)
                broke_neck = close_now >= neckline - 0.15 * atr_val and prev_close <= neckline + 0.15 * atr_val
                bouncing_from_p2 = (
                    end_idx - p2.idx <= 8
                    and close_now > p2.price + 0.35 * height
                    and close_now > float(closes[max(0, end_idx - 2)])
                )
                if broke_neck or bouncing_from_p2:
                    symmetry = max(0.0, 1.0 - bot_diff / max(atr_val, 1e-9))
                    conf = 0.58 + 0.16 * symmetry + (0.12 if close_now > neckline else 0.04)
                    inval = trough - 0.35 * atr_val
                    target = neckline + height
                    out.append(
                        DetectedPattern(
                            id=f"double_bottom_{p1.idx}_{p2.idx}_{end_idx}",
                            name="Double Bottom",
                            thai_name="ดับเบิ้ลบอตทอม (Double Bottom)",
                            category="chart",
                            direction="BUY",
                            confidence=round(min(0.95, conf), 3),
                            detected_at_idx=end_idx,
                            detected_time=t_now,
                            entry_price=close_now,
                            invalidation_price=inval,
                            target_price=target,
                            lines=[
                                PatternLine(
                                    label="Neckline",
                                    style="dashed",
                                    color="#10B981",
                                    points=[(p1.time, neckline), (t_now, neckline)],
                                ),
                                PatternLine(
                                    label="Double Bottom W",
                                    style="solid",
                                    color="#38BDF8",
                                    points=[
                                        (p1.time, p1.price),
                                        (mid.time, mid.price),
                                        (p2.time, p2.price),
                                        (t_now, close_now),
                                    ],
                                ),
                            ],
                            points=[
                                PatternPoint(label="Bot 1", time=p1.time, price=p1.price),
                                PatternPoint(label="Neck", time=mid.time, price=mid.price),
                                PatternPoint(label="Bot 2", time=p2.time, price=p2.price),
                            ],
                            reason_th=(
                                f"เกิดจุดต่ำสุดคู่ (Double Bottom) บริเวณ {trough:.2f} "
                                f"และราคาดีดทะลุ/จ่อทะลุ Neckline {neckline:.2f}"
                            ),
                        )
                    )
    return out


def _detect_head_and_shoulders(
    pivots: list[Pivot],
    closes: np.ndarray,
    times: np.ndarray,
    atr_val: float,
    end_idx: int,
) -> list[DetectedPattern]:
    out: list[DetectedPattern] = []
    recent = [p for p in pivots[-12:] if end_idx - p.idx <= 110]
    if len(recent) < 5:
        return out

    close_now = float(closes[end_idx])
    t_now = int(times[end_idx])

    for k in range(len(recent) - 4):
        p1, p2, p3, p4, p5 = recent[k : k + 5]
        if end_idx - p5.idx > 14:
            continue

        # Standard Head & Shoulders: H - L - H - L - H
        if [p.kind for p in (p1, p2, p3, p4, p5)] == ["H", "L", "H", "L", "H"]:
            ls, v1, head, v2, rs = p1, p2, p3, p4, p5
            if head.price > ls.price + 0.45 * atr_val and head.price > rs.price + 0.45 * atr_val:
                if abs(ls.price - rs.price) <= max(0.95 * atr_val, 0.007 * head.price):
                    slope, intercept = _fit_line([v1, v2])
                    neck_now = _line_val(slope, intercept, end_idx)
                    head_height = head.price - 0.5 * (v1.price + v2.price)
                    if head_height >= 1.2 * atr_val and close_now <= neck_now + 0.25 * atr_val:
                        conf = 0.64 + (0.14 if close_now < neck_now else 0.03)
                        inval = max(rs.price, head.price * 0.5 + rs.price * 0.5) + 0.35 * atr_val
                        target = neck_now - head_height
                        out.append(
                            DetectedPattern(
                                id=f"hs_{head.idx}_{end_idx}",
                                name="Head & Shoulders",
                                thai_name="เฮดแอนด์โชลเดอร์ (Head & Shoulders)",
                                category="chart",
                                direction="SELL",
                                confidence=round(min(0.95, conf), 3),
                                detected_at_idx=end_idx,
                                detected_time=t_now,
                                entry_price=close_now,
                                invalidation_price=inval,
                                target_price=target,
                                lines=[
                                    PatternLine(
                                        label="Neckline",
                                        style="dashed",
                                        color="#EF4444",
                                        points=[(v1.time, v1.price), (t_now, neck_now)],
                                    ),
                                    PatternLine(
                                        label="H&S Structure",
                                        style="solid",
                                        color="#38BDF8",
                                        points=[
                                            (ls.time, ls.price),
                                            (v1.time, v1.price),
                                            (head.time, head.price),
                                            (v2.time, v2.price),
                                            (rs.time, rs.price),
                                            (t_now, close_now),
                                        ],
                                    ),
                                ],
                                points=[
                                    PatternPoint(label="LS", time=ls.time, price=ls.price),
                                    PatternPoint(label="Head", time=head.time, price=head.price),
                                    PatternPoint(label="RS", time=rs.time, price=rs.price),
                                ],
                                reason_th="พบโครงสร้างกลับตัว Head & Shoulders ครบไหล่ซ้าย-หัว-ไหล่ขวา และราคากดดันแนว Neckline",
                            )
                        )

        # Inverse Head & Shoulders: L - H - L - H - L
        if [p.kind for p in (p1, p2, p3, p4, p5)] == ["L", "H", "L", "H", "L"]:
            ls, pk1, head, pk2, rs = p1, p2, p3, p4, p5
            if head.price < ls.price - 0.45 * atr_val and head.price < rs.price - 0.45 * atr_val:
                if abs(ls.price - rs.price) <= max(0.95 * atr_val, 0.007 * head.price):
                    slope, intercept = _fit_line([pk1, pk2])
                    neck_now = _line_val(slope, intercept, end_idx)
                    head_height = 0.5 * (pk1.price + pk2.price) - head.price
                    if head_height >= 1.2 * atr_val and close_now >= neck_now - 0.25 * atr_val:
                        conf = 0.64 + (0.14 if close_now > neck_now else 0.03)
                        inval = min(rs.price, head.price * 0.5 + rs.price * 0.5) - 0.35 * atr_val
                        target = neck_now + head_height
                        out.append(
                            DetectedPattern(
                                id=f"inv_hs_{head.idx}_{end_idx}",
                                name="Inverse Head & Shoulders",
                                thai_name="เฮดแอนด์โชลเดอร์กลับหัว (Inverse H&S)",
                                category="chart",
                                direction="BUY",
                                confidence=round(min(0.95, conf), 3),
                                detected_at_idx=end_idx,
                                detected_time=t_now,
                                entry_price=close_now,
                                invalidation_price=inval,
                                target_price=target,
                                lines=[
                                    PatternLine(
                                        label="Neckline",
                                        style="dashed",
                                        color="#10B981",
                                        points=[(pk1.time, pk1.price), (t_now, neck_now)],
                                    ),
                                    PatternLine(
                                        label="Inverse H&S",
                                        style="solid",
                                        color="#38BDF8",
                                        points=[
                                            (ls.time, ls.price),
                                            (pk1.time, pk1.price),
                                            (head.time, head.price),
                                            (pk2.time, pk2.price),
                                            (rs.time, rs.price),
                                            (t_now, close_now),
                                        ],
                                    ),
                                ],
                                points=[
                                    PatternPoint(label="LS", time=ls.time, price=ls.price),
                                    PatternPoint(label="Head", time=head.time, price=head.price),
                                    PatternPoint(label="RS", time=rs.time, price=rs.price),
                                ],
                                reason_th="พบโครงสร้างกลับตัวขาขึ้น Inverse Head & Shoulders และราคากำลังเบรก Neckline",
                            )
                        )
    return out


def _detect_triangles_and_wedges(
    pivots: list[Pivot],
    closes: np.ndarray,
    times: np.ndarray,
    atr_val: float,
    end_idx: int,
) -> list[DetectedPattern]:
    out: list[DetectedPattern] = []
    recent = [p for p in pivots if end_idx - p.idx <= 80]
    highs_p = [p for p in recent if p.kind == "H"][-4:]
    lows_p = [p for p in recent if p.kind == "L"][-4:]
    if len(highs_p) < 2 or len(lows_p) < 2:
        return out

    # Use last 2-3 swing highs and lows for clean trendlines
    uh = highs_p[-3:] if len(highs_p) >= 3 else highs_p[-2:]
    ll = lows_p[-3:] if len(lows_p) >= 3 else lows_p[-2:]
    start_idx = min(uh[0].idx, ll[0].idx)
    if end_idx - start_idx < 10:
        return out

    su, iu = _fit_line(uh)
    sl, il = _fit_line(ll)

    u_start = _line_val(su, iu, start_idx)
    l_start = _line_val(sl, il, start_idx)
    u_now = _line_val(su, iu, end_idx)
    l_now = _line_val(sl, il, end_idx)

    width_start = u_start - l_start
    width_now = u_now - l_now
    if width_start <= 0.8 * atr_val:
        return out
    # Must be converging (not widening megaphone) and not deeply inverted
    if width_now >= width_start * 0.92 or width_now < -0.5 * atr_val:
        return out

    close_now = float(closes[end_idx])
    prev_close = float(closes[end_idx - 1]) if end_idx > 0 else close_now
    t_start = int(times[start_idx])
    t_now = int(times[end_idx])

    flat_tol = 0.035 * atr_val
    broke_up = close_now > u_now and prev_close <= _line_val(su, iu, end_idx - 1) + 0.25 * atr_val
    broke_dn = close_now < l_now and prev_close >= _line_val(sl, il, end_idx - 1) - 0.25 * atr_val

    # 1. Ascending Triangle (flat top, rising bottom -> BUY)
    if abs(su) <= flat_tol and sl > flat_tol * 0.7 and broke_up:
        target = u_now + width_start * 0.85
        inval = min(l_now, ll[-1].price) - 0.3 * atr_val
        out.append(
            DetectedPattern(
                id=f"asc_tri_{start_idx}_{end_idx}",
                name="Ascending Triangle",
                thai_name="สามเหลี่ยมขาขึ้น (Ascending Triangle)",
                category="chart",
                direction="BUY",
                confidence=0.72,
                detected_at_idx=end_idx,
                detected_time=t_now,
                entry_price=close_now,
                invalidation_price=inval,
                target_price=target,
                lines=[
                    PatternLine(label="Resistance", style="dashed", color="#10B981", points=[(t_start, u_start), (t_now, u_now)]),
                    PatternLine(label="Rising Support", style="solid", color="#38BDF8", points=[(t_start, l_start), (t_now, l_now)]),
                ],
                reason_th="รูปแบบสามเหลี่ยมขาขึ้น (Ascending Triangle) ยก Low สูงขึ้นต่อเนื่องและเบรกแนวต้านสำเร็จ",
            )
        )
    # 2. Descending Triangle (falling top, flat bottom -> SELL)
    elif abs(sl) <= flat_tol and su < -flat_tol * 0.7 and broke_dn:
        target = l_now - width_start * 0.85
        inval = max(u_now, uh[-1].price) + 0.3 * atr_val
        out.append(
            DetectedPattern(
                id=f"desc_tri_{start_idx}_{end_idx}",
                name="Descending Triangle",
                thai_name="สามเหลี่ยมขาลง (Descending Triangle)",
                category="chart",
                direction="SELL",
                confidence=0.72,
                detected_at_idx=end_idx,
                detected_time=t_now,
                entry_price=close_now,
                invalidation_price=inval,
                target_price=target,
                lines=[
                    PatternLine(label="Falling Resistance", style="solid", color="#38BDF8", points=[(t_start, u_start), (t_now, u_now)]),
                    PatternLine(label="Support", style="dashed", color="#EF4444", points=[(t_start, l_start), (t_now, l_now)]),
                ],
                reason_th="รูปแบบสามเหลี่ยมขาลง (Descending Triangle) กด High ต่ำลงและหลุดแนวรับสำคัญ",
            )
        )
    # 3. Rising Wedge (both rising & converging -> SELL breakdown)
    elif su > flat_tol * 0.5 and sl > su * 1.12 and broke_dn:
        target = l_now - width_start * 0.85
        inval = max(u_now, uh[-1].price) + 0.3 * atr_val
        out.append(
            DetectedPattern(
                id=f"rising_wedge_{start_idx}_{end_idx}",
                name="Rising Wedge",
                thai_name="ลิ่มขาขึ้นกลับตัวลง (Rising Wedge)",
                category="chart",
                direction="SELL",
                confidence=0.69,
                detected_at_idx=end_idx,
                detected_time=t_now,
                entry_price=close_now,
                invalidation_price=inval,
                target_price=target,
                lines=[
                    PatternLine(label="Upper Wedge", style="solid", color="#38BDF8", points=[(t_start, u_start), (t_now, u_now)]),
                    PatternLine(label="Lower Wedge", style="dashed", color="#EF4444", points=[(t_start, l_start), (t_now, l_now)]),
                ],
                reason_th="เกิดรูปลิ่มบีบตัวขึ้น (Rising Wedge) แรงซื้อแผ่วและราคาหลุดกรอบล่าง",
            )
        )
    # 4. Falling Wedge (both falling & converging -> BUY breakout)
    elif sl < -flat_tol * 0.5 and su < sl * 1.12 and broke_up:
        target = u_now + width_start * 0.85
        inval = min(l_now, ll[-1].price) - 0.3 * atr_val
        out.append(
            DetectedPattern(
                id=f"falling_wedge_{start_idx}_{end_idx}",
                name="Falling Wedge",
                thai_name="ลิ่มขาลงกลับตัวขึ้น (Falling Wedge)",
                category="chart",
                direction="BUY",
                confidence=0.69,
                detected_at_idx=end_idx,
                detected_time=t_now,
                entry_price=close_now,
                invalidation_price=inval,
                target_price=target,
                lines=[
                    PatternLine(label="Upper Wedge", style="dashed", color="#10B981", points=[(t_start, u_start), (t_now, u_now)]),
                    PatternLine(label="Lower Wedge", style="solid", color="#38BDF8", points=[(t_start, l_start), (t_now, l_now)]),
                ],
                reason_th="เกิดรูปลิ่มบีบตัวลง (Falling Wedge) แรงขายอ่อนตัวและเบรกกรอบบนขึ้น",
            )
        )
    # 5. Symmetrical Triangle (falling upper, rising lower -> breakout direction)
    elif su < -flat_tol * 0.6 and sl > flat_tol * 0.6 and (broke_up or broke_dn):
        direction = "BUY" if broke_up else "SELL"
        target = (u_now + width_start * 0.8) if direction == "BUY" else (l_now - width_start * 0.8)
        inval = (l_now - 0.35 * atr_val) if direction == "BUY" else (u_now + 0.35 * atr_val)
        out.append(
            DetectedPattern(
                id=f"sym_tri_{start_idx}_{end_idx}",
                name="Symmetrical Triangle",
                thai_name="สามเหลี่ยมสมมาตร (Symmetrical Triangle)",
                category="chart",
                direction=direction,  # type: ignore[arg-type]
                confidence=0.67,
                detected_at_idx=end_idx,
                detected_time=t_now,
                entry_price=close_now,
                invalidation_price=inval,
                target_price=target,
                lines=[
                    PatternLine(label="Upper Triangle", style="solid", color="#38BDF8", points=[(t_start, u_start), (t_now, u_now)]),
                    PatternLine(label="Lower Triangle", style="solid", color="#38BDF8", points=[(t_start, l_start), (t_now, l_now)]),
                ],
                reason_th=f"ราคาบีบตัวในกรอบ Symmetrical Triangle และเบรกเลือกทางฝั่ง {direction}",
            )
        )
    return out


def _detect_flags(
    opens: np.ndarray,
    highs: np.ndarray,
    lows: np.ndarray,
    closes: np.ndarray,
    times: np.ndarray,
    atr_val: float,
    end_idx: int,
) -> list[DetectedPattern]:
    """Detect Bullish Flag and Bearish Flag continuation breakouts."""
    out: list[DetectedPattern] = []
    if end_idx < 25:
        return out

    close_now = float(closes[end_idx])
    t_now = int(times[end_idx])

    for flag_len in (7, 11, 15):
        pole_end = end_idx - flag_len
        if pole_end < 12:
            continue
        pole_start = max(0, pole_end - 10)
        pole_move = float(closes[pole_end] - closes[pole_start])
        if abs(pole_move) < 2.2 * atr_val:
            continue

        seg_h = highs[pole_end:end_idx]
        seg_l = lows[pole_end:end_idx]
        seg_c = closes[pole_end:end_idx]
        if len(seg_c) < 4:
            continue

        xs = np.arange(len(seg_c), dtype=np.float64)
        slope, _ = np.polyfit(xs, seg_c, 1)
        chan_high = float(np.max(seg_h))
        chan_low = float(np.min(seg_l))
        chan_height = chan_high - chan_low

        # Bullish Flag: strong up pole -> orderly downward/flat drift -> upside break
        if pole_move > 0:
            retrace = (float(highs[pole_end]) - chan_low) / max(pole_move, 1e-9)
            if slope <= 0.08 * atr_val and 0.12 <= retrace <= 0.62 and chan_height <= 0.65 * pole_move:
                prev_high = float(np.max(highs[pole_end : end_idx]))
                if close_now > prev_high * 0.999 and close_now > float(opens[end_idx]):
                    inval = chan_low - 0.35 * atr_val
                    target = close_now + 0.85 * pole_move
                    out.append(
                        DetectedPattern(
                            id=f"bull_flag_{pole_start}_{end_idx}",
                            name="Bullish Flag",
                            thai_name="ธงขาขึ้น (Bullish Flag)",
                            category="chart",
                            direction="BUY",
                            confidence=0.71,
                            detected_at_idx=end_idx,
                            detected_time=t_now,
                            entry_price=close_now,
                            invalidation_price=inval,
                            target_price=target,
                            lines=[
                                PatternLine(
                                    label="Flagpole",
                                    style="solid",
                                    color="#10B981",
                                    points=[(int(times[pole_start]), float(closes[pole_start])), (int(times[pole_end]), float(closes[pole_end]))],
                                ),
                                PatternLine(
                                    label="Flag Upper",
                                    style="dashed",
                                    color="#38BDF8",
                                    points=[(int(times[pole_end]), chan_high), (t_now, close_now)],
                                ),
                            ],
                            reason_th="เกิดเสาธงขาขึ้นแล้วพักตัวแคบในกรอบธง (Bullish Flag) ก่อนเบรกขึ้นต่อ",
                        )
                    )
                    break

        # Bearish Flag: strong down pole -> orderly upward/flat drift -> downside break
        elif pole_move < 0:
            abs_pole = abs(pole_move)
            retrace = (chan_high - float(lows[pole_end])) / max(abs_pole, 1e-9)
            if slope >= -0.08 * atr_val and 0.12 <= retrace <= 0.62 and chan_height <= 0.65 * abs_pole:
                prev_low = float(np.min(lows[pole_end : end_idx]))
                if close_now < prev_low * 1.001 and close_now < float(opens[end_idx]):
                    inval = chan_high + 0.35 * atr_val
                    target = close_now - 0.85 * abs_pole
                    out.append(
                        DetectedPattern(
                            id=f"bear_flag_{pole_start}_{end_idx}",
                            name="Bearish Flag",
                            thai_name="ธงขาลง (Bearish Flag)",
                            category="chart",
                            direction="SELL",
                            confidence=0.71,
                            detected_at_idx=end_idx,
                            detected_time=t_now,
                            entry_price=close_now,
                            invalidation_price=inval,
                            target_price=target,
                            lines=[
                                PatternLine(
                                    label="Flagpole",
                                    style="solid",
                                    color="#EF4444",
                                    points=[(int(times[pole_start]), float(closes[pole_start])), (int(times[pole_end]), float(closes[pole_end]))],
                                ),
                                PatternLine(
                                    label="Flag Lower",
                                    style="dashed",
                                    color="#38BDF8",
                                    points=[(int(times[pole_end]), chan_low), (t_now, close_now)],
                                ),
                            ],
                            reason_th="เกิดเสาธงขาลงแล้วรีบาวด์พักตัวในกรอบธง (Bearish Flag) ก่อนหลุดลงต่อ",
                        )
                    )
                    break
    return out


def detect_chart_patterns(
    opens: np.ndarray,
    highs: np.ndarray,
    lows: np.ndarray,
    closes: np.ndarray,
    times: np.ndarray,
    atr: np.ndarray,
    pivots: list[Pivot],
    end_idx: int,
) -> list[DetectedPattern]:
    """Run all geometric chart pattern detectors strictly up to bar `end_idx`."""
    if end_idx < 20:
        return []
    atr_val = max(float(atr[end_idx]), 1e-9)
    causal_pivots = [p for p in pivots if p.confirm_idx <= end_idx]

    found: list[DetectedPattern] = []
    found.extend(_detect_double_top_bottom(causal_pivots, closes, highs, lows, times, atr_val, end_idx))
    found.extend(_detect_head_and_shoulders(causal_pivots, closes, times, atr_val, end_idx))
    found.extend(_detect_triangles_and_wedges(causal_pivots, closes, times, atr_val, end_idx))
    found.extend(_detect_flags(opens, highs, lows, closes, times, atr_val, end_idx))

    # Deduplicate by pattern name keeping highest confidence
    best_by_name: dict[str, DetectedPattern] = {}
    for p in found:
        prev = best_by_name.get(p.name)
        if prev is None or p.confidence > prev.confidence:
            best_by_name[p.name] = p
    return sorted(best_by_name.values(), key=lambda x: x.confidence, reverse=True)
