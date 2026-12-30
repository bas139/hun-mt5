"""Unified PatternDetector combining geometric chart patterns, candlestick patterns, and S/R zones."""

from __future__ import annotations

import numpy as np
import pandas as pd

from src.models import DetectedPattern, SRZone
from src.patterns.candlestick import detect_candlestick_patterns
from src.patterns.chart_patterns import detect_chart_patterns
from src.patterns.pivots import (
    Pivot,
    compute_atr_array,
    detect_causal_pivots,
    detect_support_resistance,
)


class PatternDetector:
    """Strictly causal chart + candlestick + support/resistance detector."""

    def __init__(self, pivot_left: int = 3, pivot_right: int = 2) -> None:
        self.pivot_left = pivot_left
        self.pivot_right = pivot_right

    def scan_at_index(
        self,
        opens: np.ndarray,
        highs: np.ndarray,
        lows: np.ndarray,
        closes: np.ndarray,
        times: np.ndarray,
        atr: np.ndarray,
        end_idx: int,
        all_pivots: list[Pivot] | None = None,
    ) -> tuple[list[DetectedPattern], list[SRZone], list[Pivot]]:
        if end_idx < 10:
            return [], [], []

        if all_pivots is None:
            pivots = detect_causal_pivots(
                highs,
                lows,
                times,
                left=self.pivot_left,
                right=self.pivot_right,
                max_bar_idx=end_idx,
            )
        else:
            pivots = [p for p in all_pivots if p.confirm_idx <= end_idx]

        atr_val = float(atr[end_idx])
        price = float(closes[end_idx])
        sr_zones = detect_support_resistance(pivots, atr_val, price)

        chart_pats = detect_chart_patterns(
            opens, highs, lows, closes, times, atr, pivots, end_idx
        )
        candle_pats = detect_candlestick_patterns(
            opens, highs, lows, closes, times, atr, end_idx, sr_zones=sr_zones
        )
        combined = sorted(chart_pats + candle_pats, key=lambda x: x.confidence, reverse=True)
        return combined, sr_zones, pivots

    def scan_latest(
        self, df: pd.DataFrame
    ) -> tuple[list[DetectedPattern], list[SRZone], list[Pivot]]:
        if df.empty or len(df) < 20:
            return [], [], []
        opens = df["open"].to_numpy(dtype=np.float64)
        highs = df["high"].to_numpy(dtype=np.float64)
        lows = df["low"].to_numpy(dtype=np.float64)
        closes = df["close"].to_numpy(dtype=np.float64)
        times = df["time"].to_numpy(dtype=np.int64)
        atr = compute_atr_array(highs, lows, closes, period=14)
        return self.scan_at_index(opens, highs, lows, closes, times, atr, len(df) - 1)

    def compute_historical_pattern_features(self, df: pd.DataFrame) -> pd.DataFrame:
        """
        Compute causal pattern & S/R numerical features for every bar in `df`.
        Uses `detect_causal_pivots` and filters `confirm_idx <= t` at each bar `t`
        so there is zero future data leakage.
        """
        n = len(df)
        cols = [
            "chart_bull_score",
            "chart_bear_score",
            "candle_bull_score",
            "candle_bear_score",
            "pattern_net_bias",
            "pattern_rr_potential",
            "dist_to_support_atr",
            "dist_to_resistance_atr",
            "sr_support_strength",
            "sr_resistance_strength",
        ]
        mat = np.zeros((n, len(cols)), dtype=np.float64)
        if n < 25:
            return pd.DataFrame(mat, columns=cols, index=df.index)

        opens = df["open"].to_numpy(dtype=np.float64)
        highs = df["high"].to_numpy(dtype=np.float64)
        lows = df["low"].to_numpy(dtype=np.float64)
        closes = df["close"].to_numpy(dtype=np.float64)
        times = df["time"].to_numpy(dtype=np.int64)
        atr = compute_atr_array(highs, lows, closes, period=14)

        # Compute raw confirmed pivots once, then maintain causal pointer `p_ptr`
        # Note: we do NOT pre-run ZigZag across future bars; we build causal alternating pivots online!
        raw_high = np.zeros(n, dtype=bool)
        raw_low = np.zeros(n, dtype=bool)
        left, right = self.pivot_left, self.pivot_right
        for i in range(left, n - right):
            win_h = highs[i - left : i + right + 1]
            win_l = lows[i - left : i + right + 1]
            if highs[i] >= np.max(win_h) and highs[i] > np.min(win_h) and highs[i] > highs[i - 1] and highs[i] >= highs[i + 1]:
                raw_high[i] = True
            elif lows[i] <= np.min(win_l) and lows[i] < np.max(win_l) and lows[i] < lows[i - 1] and lows[i] <= lows[i + 1]:
                raw_low[i] = True

        causal_pivots: list[Pivot] = []

        for t in range(25, n):
            src_idx = t - right
            if src_idx >= left:
                new_p: Pivot | None = None
                if raw_high[src_idx]:
                    new_p = Pivot(idx=src_idx, confirm_idx=t, time=int(times[src_idx]), price=float(highs[src_idx]), kind="H")
                elif raw_low[src_idx]:
                    new_p = Pivot(idx=src_idx, confirm_idx=t, time=int(times[src_idx]), price=float(lows[src_idx]), kind="L")
                if new_p is not None:
                    if not causal_pivots or causal_pivots[-1].kind != new_p.kind:
                        causal_pivots.append(new_p)
                    else:
                        if new_p.kind == "H" and new_p.price >= causal_pivots[-1].price:
                            causal_pivots[-1] = new_p
                        elif new_p.kind == "L" and new_p.price <= causal_pivots[-1].price:
                            causal_pivots[-1] = new_p

            atr_val = max(float(atr[t]), 1e-9)
            price = float(closes[t])
            recent_pivots = causal_pivots[-24:]
            sr_zones = detect_support_resistance(recent_pivots, atr_val, price, max_zones=4)

            chart_pats = detect_chart_patterns(opens, highs, lows, closes, times, atr, recent_pivots, t)
            candle_pats = detect_candlestick_patterns(opens, highs, lows, closes, times, atr, t, sr_zones=sr_zones)

            chart_bull = max([p.confidence for p in chart_pats if p.direction == "BUY"], default=0.0)
            chart_bear = max([p.confidence for p in chart_pats if p.direction == "SELL"], default=0.0)
            candle_bull = max([p.confidence for p in candle_pats if p.direction == "BUY"], default=0.0)
            candle_bear = max([p.confidence for p in candle_pats if p.direction == "SELL"], default=0.0)
            net_bias = (chart_bull * 0.7 + candle_bull * 0.3) - (chart_bear * 0.7 + candle_bear * 0.3)

            all_pats = chart_pats + candle_pats
            best_rr = 0.0
            if all_pats:
                top_p = max(all_pats, key=lambda x: x.confidence)
                risk = abs(top_p.entry_price - top_p.invalidation_price)
                reward = abs(top_p.target_price - top_p.entry_price)
                if risk > 1e-9:
                    best_rr = min(6.0, reward / risk)

            sup_zones = [z for z in sr_zones if z.kind == "support"]
            res_zones = [z for z in sr_zones if z.kind == "resistance"]
            dist_sup = min([abs(price - z.level) / atr_val for z in sup_zones], default=5.0)
            dist_res = min([abs(z.level - price) / atr_val for z in res_zones], default=5.0)
            sup_str = max([z.strength for z in sup_zones], default=0.0)
            res_str = max([z.strength for z in res_zones], default=0.0)

            mat[t, 0] = chart_bull
            mat[t, 1] = chart_bear
            mat[t, 2] = candle_bull
            mat[t, 3] = candle_bear
            mat[t, 4] = net_bias
            mat[t, 5] = best_rr
            mat[t, 6] = min(10.0, dist_sup)
            mat[t, 7] = min(10.0, dist_res)
            mat[t, 8] = sup_str
            mat[t, 9] = res_str

        return pd.DataFrame(mat, columns=cols, index=df.index)
