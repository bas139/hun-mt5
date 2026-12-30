"""Causal swing pivot detection, ATR calculation, and Support/Resistance zone clustering."""

from __future__ import annotations

from dataclasses import dataclass
from typing import Literal
import numpy as np

from src.models import SRZone


@dataclass(frozen=True, slots=True)
class Pivot:
    idx: int
    confirm_idx: int
    time: int
    price: float
    kind: Literal["H", "L"]


def compute_atr_array(
    high: np.ndarray,
    low: np.ndarray,
    close: np.ndarray,
    period: int = 14,
) -> np.ndarray:
    """Compute causal Wilder-style ATR array."""
    n = len(close)
    if n == 0:
        return np.array([], dtype=np.float64)
    tr = np.empty(n, dtype=np.float64)
    tr[0] = max(float(high[0] - low[0]), 1e-9)
    if n > 1:
        hl = high[1:] - low[1:]
        hc = np.abs(high[1:] - close[:-1])
        lc = np.abs(low[1:] - close[:-1])
        tr[1:] = np.maximum(hl, np.maximum(hc, lc))

    atr = np.empty(n, dtype=np.float64)
    alpha = 1.0 / max(1, period)
    atr[0] = tr[0]
    for i in range(1, n):
        atr[i] = (1.0 - alpha) * atr[i - 1] + alpha * tr[i]
    return np.maximum(atr, 1e-9)


def detect_causal_pivots(
    high: np.ndarray,
    low: np.ndarray,
    times: np.ndarray,
    left: int = 3,
    right: int = 2,
    max_bar_idx: int | None = None,
) -> list[Pivot]:
    """
    Detect swing highs and swing lows with strict causality.

    A pivot at bar `i` is only confirmed once `i + right <= end_idx`,
    so appending future bars beyond `end_idx` NEVER alters pivots confirmed at `<= end_idx`.
    """
    n = len(high)
    end_idx = (n - 1) if max_bar_idx is None else min(n - 1, max_bar_idx)
    if end_idx < left + right:
        return []

    raw: list[Pivot] = []
    max_i = end_idx - right
    for i in range(left, max_i + 1):
        win_h = high[i - left : i + right + 1]
        win_l = low[i - left : i + right + 1]
        h_val = float(high[i])
        l_val = float(low[i])

        is_high = (
            h_val >= float(np.max(win_h))
            and h_val > float(np.min(win_h))
            and h_val > float(high[i - 1])
            and h_val >= float(high[i + 1])
        )
        is_low = (
            l_val <= float(np.min(win_l))
            and l_val < float(np.max(win_l))
            and l_val < float(low[i - 1])
            and l_val <= float(low[i + 1])
        )

        if is_high and not is_low:
            raw.append(
                Pivot(
                    idx=i,
                    confirm_idx=i + right,
                    time=int(times[i]),
                    price=h_val,
                    kind="H",
                )
            )
        elif is_low and not is_high:
            raw.append(
                Pivot(
                    idx=i,
                    confirm_idx=i + right,
                    time=int(times[i]),
                    price=l_val,
                    kind="L",
                )
            )
        elif is_high and is_low:
            # Outside bar extreme: pick relative dominance
            mid = 0.5 * (h_val + l_val)
            prev_mid = 0.5 * (float(high[i - 1]) + float(low[i - 1]))
            kind: Literal["H", "L"] = "H" if mid >= prev_mid else "L"
            raw.append(
                Pivot(
                    idx=i,
                    confirm_idx=i + right,
                    time=int(times[i]),
                    price=h_val if kind == "H" else l_val,
                    kind=kind,
                )
            )

    if not raw:
        return []

    # Causal ZigZag alternation cleanup: only merges consecutive same-kind pivots
    # strictly in chronological order (no future revision when future bars arrive later).
    cleaned: list[Pivot] = [raw[0]]
    for p in raw[1:]:
        last = cleaned[-1]
        if p.kind != last.kind:
            cleaned.append(p)
        else:
            if p.kind == "H" and p.price >= last.price:
                cleaned[-1] = p
            elif p.kind == "L" and p.price <= last.price:
                cleaned[-1] = p
    return cleaned


def detect_support_resistance(
    pivots: list[Pivot],
    atr_value: float,
    current_price: float,
    zone_atr_tol: float = 0.45,
    max_zones: int = 6,
) -> list[SRZone]:
    """Cluster confirmed pivots into nearby horizontal Support and Resistance levels."""
    if not pivots:
        return []
    tol = max(atr_value * zone_atr_tol, current_price * 0.0005, 1e-6)
    recent = pivots[-30:]

    clusters: list[list[Pivot]] = []
    for p in sorted(recent, key=lambda x: x.price):
        placed = False
        for cl in clusters:
            mean_price = sum(item.price for item in cl) / len(cl)
            if abs(p.price - mean_price) <= tol:
                cl.append(p)
                placed = True
                break
        if not placed:
            clusters.append([p])

    zones: list[SRZone] = []
    for cl in clusters:
        if len(cl) < 2:
            continue
        level = float(sum(item.price for item in cl) / len(cl))
        touches = len(cl)
        kind: Literal["support", "resistance"] = "support" if level <= current_price else "resistance"
        strength = min(1.0, 0.35 + 0.18 * touches)
        zones.append(
            SRZone(
                level=level,
                kind=kind,
                touches=touches,
                strength=round(strength, 3),
            )
        )

    # Sort by closeness to current price while keeping strong zones
    zones.sort(key=lambda z: (abs(z.level - current_price), -z.touches))
    return zones[:max_zones]
