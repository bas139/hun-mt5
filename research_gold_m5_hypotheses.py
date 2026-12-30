"""Verify ATR-adaptive M5 Relick RSI Grid & M5 Donchian Chandelier Burst on 14M Train vs Blind OOS."""

from __future__ import annotations

from dataclasses import dataclass

import MetaTrader5 as mt5
import numpy as np
import pandas as pd

from research_gold_relick_scalper import CachedBars, SimResult, fetch_rates, print_pair_table, summarize


@dataclass(frozen=True)
class AdaptiveGridM5:
    name: str
    rsi_period: int = 14
    rsi_buy: float = 40.0
    rsi_sell: float = 60.0
    macro_ema: int = 600
    fast_ema: int = 200
    max_levels: int = 3
    base_lot: float = 0.01
    mult: float = 2.0
    step_atr: float = 1.0        # Step = k * ATR14
    l1_tp_atr: float = 3.5       # L1 TP = k * ATR14 * base_lot * 100
    l1_tr_start_atr: float = 1.6
    l1_tr_dist_atr: float = 0.9
    rec_tp_atr: float = 0.5      # Recovery TP = k * ATR14 * base_lot * 100
    sl_atr_unit: float = 10.0    # Hard Basket SL = k * ATR14 * base_lot * 100 (e.g. 10 * $5 = $50)
    max_atr_pct: float = 0.0030  # Volatility cap as % of Gold price (regime-invariant!)
    max_sl_day: int = 1
    skip_monday: bool = True
    sess_start: int = 0
    sess_end: int = 23
    spread_usd: float = 0.20


@dataclass(frozen=True)
class DonchianBurstM5:
    name: str
    orders: int = 5
    lot_each: float = 0.01
    lookback: int = 24
    macro_ema: int = 600
    mid_ema: int = 60
    fast_ema: int = 15
    tp_atr: float = 5.0          # Wide TP or 99 for pure trail
    sl_atr: float = 2.0
    trail_start_atr: float = 1.5
    trail_dist_atr: float = 1.0
    max_sl_day: int = 2
    skip_monday: bool = True
    sess_start: int = 0
    sess_end: int = 23
    cooldown: int = 3
    max_atr_pct: float = 0.0035
    spread_usd: float = 0.20


def sim_adaptive_grid(b: CachedBars, cfg: AdaptiveGridM5) -> SimResult:
    rsi = b.rsi(cfg.rsi_period)
    atr = b.atr14
    ema_m = b.ema(cfg.macro_ema) if cfg.macro_ema > 0 else None
    ema_f = b.ema(cfg.fast_ema) if cfg.fast_ema > 0 else None

    direction = 0
    entries: list[tuple[float, float]] = []
    last_ref = 0.0
    step_u = l1_tp = l1_ts = l1_td = rec_tp = sl_u = 0.0
    l1_peak = 0.0
    l1_floor = -1e9
    day_cur = -1
    sl_today = 0
    trades: list[tuple[int, float, int]] = []

    def bpnl(bid: float, side: int, legs: list[tuple[float, float]]) -> float:
        cpx = bid if side > 0 else (bid + cfg.spread_usd)
        return sum((cpx - px) * side * lot * 100.0 for px, lot in legs)

    n = len(b.times)
    start_idx = max(cfg.macro_ema + 5, 50)
    split_ts = int(b.times[start_idx + (n - start_idx) // 2])

    for i in range(start_idx, n):
        d_id = int(b.day_ids[i])
        if d_id != day_cur:
            day_cur = d_id
            sl_today = 0

        if direction != 0:
            if len(entries) < cfg.max_levels:
                adv = (last_ref - b.opens[i]) if direction > 0 else (b.opens[i] - last_ref)
                if adv >= step_u:
                    if bpnl(b.opens[i], direction, entries) > -(sl_u * 0.88):
                        nlot = cfg.base_lot * (cfg.mult ** len(entries))
                        epx = (b.opens[i] + cfg.spread_usd) if direction > 0 else b.opens[i]
                        entries.append((epx, nlot))
                        last_ref = b.opens[i]
                        l1_floor = -1e9

            if direction > 0:
                w = bpnl(b.lows[i], direction, entries)
                best = bpnl(b.highs[i], direction, entries)
            else:
                w = bpnl(b.highs[i], direction, entries)
                best = bpnl(b.lows[i], direction, entries)

            if w <= -sl_u:
                trades.append((int(b.times[i]), -sl_u, len(entries)))
                sl_today += 1
                direction = 0
                entries = []
                continue

            if len(entries) == 1 and l1_floor > -1e8 and w <= l1_floor:
                trades.append((int(b.times[i]), l1_floor, 1))
                direction = 0
                entries = []
                continue

            tp_t = l1_tp if len(entries) == 1 else rec_tp
            if best >= tp_t:
                trades.append((int(b.times[i]), tp_t, len(entries)))
                direction = 0
                entries = []
                continue

            if len(entries) == 1 and l1_ts > 0:
                cp = bpnl(b.closes[i], direction, entries)
                if cp > l1_peak:
                    l1_peak = cp
                if l1_peak >= l1_ts:
                    l1_floor = max(l1_floor, l1_peak - l1_td)
            continue

        if cfg.skip_monday and b.weekdays[i] == 0:
            continue
        if cfg.max_sl_day > 0 and sl_today >= cfg.max_sl_day:
            continue
        hr = int(b.hours[i])
        if hr < cfg.sess_start or hr > cfg.sess_end:
            continue

        r1, r2, a1 = rsi[i - 1], rsi[i - 2], atr[i - 1]
        c1 = b.closes[i - 1]
        if np.isnan(r1) or np.isnan(r2) or np.isnan(a1) or a1 <= 0.0:
            continue
        if cfg.max_atr_pct > 0 and (a1 / c1) > cfg.max_atr_pct:
            continue

        sig = 0
        if r2 <= cfg.rsi_buy and r1 > cfg.rsi_buy:
            sig = 1
        elif r2 >= cfg.rsi_sell and r1 < cfg.rsi_sell:
            sig = -1

        if sig != 0 and ema_m is not None:
            if sig == 1 and c1 < ema_m[i - 1]:
                sig = 0
            elif sig == -1 and c1 > ema_m[i - 1]:
                sig = 0
        if sig != 0 and ema_f is not None and ema_m is not None:
            if sig == 1 and ema_f[i - 1] < ema_m[i - 1]:
                sig = 0
            elif sig == -1 and ema_f[i - 1] > ema_m[i - 1]:
                sig = 0

        if sig != 0:
            direction = sig
            ref = b.opens[i]
            epx = (ref + cfg.spread_usd) if sig > 0 else ref
            entries = [(epx, cfg.base_lot)]
            last_ref = ref
            unit = a1 * cfg.base_lot * 100.0
            step_u = max(2.0, a1 * cfg.step_atr)
            l1_tp = max(6.0, unit * cfg.l1_tp_atr)
            l1_ts = unit * cfg.l1_tr_start_atr
            l1_td = unit * cfg.l1_tr_dist_atr
            rec_tp = max(1.0, unit * cfg.rec_tp_atr)
            sl_u = max(20.0, unit * cfg.sl_atr_unit)
            l1_peak = 0.0
            l1_floor = -1e9

    return summarize(cfg.name, trades, split_ts, b.trading_days)


def sim_donchian_burst(b: CachedBars, cfg: DonchianBurstM5) -> SimResult:
    atr = b.atr14
    ema_m = b.ema(cfg.macro_ema) if cfg.macro_ema > 0 else None
    ema_mid = b.ema(cfg.mid_ema)
    ema_f = b.ema(cfg.fast_ema)

    direction = 0
    entries: list[tuple[float, float]] = []
    tp_u = sl_u = tr_s = tr_d = 0.0
    peak = 0.0
    floor = -1e9
    last_close = -999
    day_cur = -1
    sl_today = 0
    trades: list[tuple[int, float, int]] = []

    def bpnl(bid: float, side: int, legs: list[tuple[float, float]]) -> float:
        cpx = bid if side > 0 else (bid + cfg.spread_usd)
        return sum((cpx - px) * side * lot * 100.0 for px, lot in legs)

    n = len(b.times)
    start_idx = max(cfg.macro_ema + 5, cfg.lookback + 5, 60)
    split_ts = int(b.times[start_idx + (n - start_idx) // 2])

    # Precompute rolling max/min for speed
    hi_s = pd.Series(b.highs).shift(2).rolling(cfg.lookback).max().to_numpy()
    lo_s = pd.Series(b.lows).shift(2).rolling(cfg.lookback).min().to_numpy()

    for i in range(start_idx, n):
        d_id = int(b.day_ids[i])
        if d_id != day_cur:
            day_cur = d_id
            sl_today = 0

        if direction != 0:
            if direction > 0:
                w = bpnl(b.lows[i], direction, entries)
                best = bpnl(b.highs[i], direction, entries)
            else:
                w = bpnl(b.highs[i], direction, entries)
                best = bpnl(b.lows[i], direction, entries)

            astop = max(-sl_u, floor)
            if w <= astop:
                trades.append((int(b.times[i]), astop, len(entries)))
                if astop < 0:
                    sl_today += 1
                direction = 0
                entries = []
                last_close = i
                continue

            if best >= tp_u:
                trades.append((int(b.times[i]), tp_u, len(entries)))
                direction = 0
                entries = []
                last_close = i
                continue

            cp = bpnl(b.closes[i], direction, entries)
            if cp > peak:
                peak = cp
            if tr_s > 0 and peak >= tr_s:
                floor = max(floor, peak - tr_d)
            continue

        if cfg.skip_monday and b.weekdays[i] == 0:
            continue
        if cfg.max_sl_day > 0 and sl_today >= cfg.max_sl_day:
            continue
        if i - last_close < cfg.cooldown:
            continue
        hr = int(b.hours[i])
        if hr < cfg.sess_start or hr > cfg.sess_end:
            continue

        a1 = atr[i - 1]
        c1 = b.closes[i - 1]
        if np.isnan(a1) or a1 <= 0.0 or np.isnan(hi_s[i]):
            continue
        if cfg.max_atr_pct > 0 and (a1 / c1) > cfg.max_atr_pct:
            continue

        up = (ema_m is None or c1 > ema_m[i - 1]) and ema_f[i - 1] > ema_mid[i - 1]
        dn = (ema_m is None or c1 < ema_m[i - 1]) and ema_f[i - 1] < ema_mid[i - 1]
        sig = 0
        if up and c1 > hi_s[i]:
            sig = 1
        elif dn and c1 < lo_s[i]:
            sig = -1

        if sig != 0:
            direction = sig
            ref = b.opens[i]
            entries = [((ref + cfg.spread_usd + k * 0.04) if sig > 0 else (ref - k * 0.04), cfg.lot_each) for k in range(cfg.orders)]
            tot = cfg.orders * cfg.lot_each
            tp_u = max(5.0, a1 * cfg.tp_atr * tot * 100.0)
            sl_u = max(7.0, a1 * cfg.sl_atr * tot * 100.0)
            tr_s = a1 * cfg.trail_start_atr * tot * 100.0
            tr_d = a1 * cfg.trail_dist_atr * tot * 100.0
            peak = 0.0
            floor = -1e9

    return summarize(cfg.name, trades, split_ts, b.trading_days)


def main() -> None:
    if not mt5.initialize():
        raise RuntimeError("MT5 init failed")
    try:
        df_m5 = fetch_rates("XAUUSDc", mt5.TIMEFRAME_M5, 80000)
    finally:
        mt5.shutdown()

    split_dt = pd.Timestamp("2026-07-01", tz="UTC")
    b_tr = CachedBars(df_m5[df_m5["dt"] < split_dt].reset_index(drop=True))
    b_oos = CachedBars(df_m5[df_m5["dt"] >= split_dt].reset_index(drop=True))

    # 1) Regime-Invariant ATR-Adaptive M5 Relick RSI Grid
    g_cfgs: list[AdaptiveGridM5] = []
    for sess_name, s0, s1 in [("All", 0, 23), ("LDNY", 7, 19), ("AsLD", 0, 15)]:
        for rsi_p, rb in [(10, 38), (14, 40), (14, 42)]:
            for max_lvl, sl_a, st_a, l1_tp in [
                (4, 12.0, 1.0, 4.0),
                (3, 8.5, 1.0, 4.0),
                (2, 5.5, 1.1, 4.5),
                (1, 2.5, 1.0, 5.0),  # 1-level (no martingale control!)
            ]:
                name = f"AG_{sess_name}_R{rsi_p}_{rb}_L{max_lvl}_SL{sl_a}_TP{l1_tp}"
                g_cfgs.append(
                    AdaptiveGridM5(
                        name=name,
                        rsi_period=rsi_p,
                        rsi_buy=float(rb),
                        rsi_sell=float(100 - rb),
                        macro_ema=600,
                        fast_ema=200,
                        max_levels=max_lvl,
                        step_atr=st_a,
                        l1_tp_atr=l1_tp,
                        l1_tr_start_atr=1.8,
                        l1_tr_dist_atr=1.0,
                        rec_tp_atr=0.45,
                        sl_atr_unit=sl_a,
                        max_atr_pct=0.0022,
                        max_sl_day=1,
                        skip_monday=True,
                        sess_start=s0,
                        sess_end=s1,
                    )
                )

    g_tr = [(sim_adaptive_grid(b_tr, c), c) for c in g_cfgs]
    g_tr.sort(key=lambda x: (x[0].profit_factor if x[0].baskets_per_day >= 1.0 else 0.0), reverse=True)
    print_pair_table("ADAPTIVE-ATR M5 RELICK GRID (TOP 14 ON TRAIN -> BLIND OOS)", [(r, sim_adaptive_grid(b_oos, c)) for r, c in g_tr[:14]])

    # 2) M5 Donchian Trend Multi-Order Burst (3x0.01 = 0.03 lot for clean Demo DD)
    d_cfgs: list[DonchianBurstM5] = []
    for lb in [12, 18, 24, 32]:
        for sess_name, s0, s1 in [("All", 0, 23), ("LDNY", 7, 19), ("AsLD", 0, 18)]:
            for tp_a, sl_a, ts_a, td_a in [
                (4.0, 1.8, 1.5, 0.9),
                (5.0, 2.0, 1.6, 1.0),
                (6.0, 2.2, 1.8, 1.1),
                (99.0, 2.0, 1.5, 1.1),  # Pure Chandelier Trail!
                (99.0, 2.2, 1.8, 1.3),  # Pure Chandelier Trail wide!
            ]:
                for skip_m in [True, False]:
                    tag_tp = "Trl" if tp_a > 50 else f"TP{tp_a:.0f}"
                    tag_m = "NoM" if skip_m else "5d"
                    name = f"DB_{sess_name}_LB{lb}_{tag_tp}_SL{sl_a}_{tag_m}"
                    d_cfgs.append(
                        DonchianBurstM5(
                            name=name,
                            orders=3,
                            lot_each=0.01,
                            lookback=lb,
                            macro_ema=600,
                            mid_ema=60,
                            fast_ema=15,
                            tp_atr=tp_a,
                            sl_atr=sl_a,
                            trail_start_atr=ts_a,
                            trail_dist_atr=td_a,
                            max_sl_day=2,
                            skip_monday=skip_m,
                            sess_start=s0,
                            sess_end=s1,
                            cooldown=3,
                            max_atr_pct=0.0035,
                        )
                    )

    d_tr = [(sim_donchian_burst(b_tr, c), c) for c in d_cfgs]
    d_tr.sort(key=lambda x: (x[0].profit_factor if x[0].baskets_per_day >= 1.5 else 0.0), reverse=True)
    print_pair_table("M5 DONCHIAN BURST 3x0.01 (TOP 16 ON TRAIN -> BLIND OOS)", [(r, sim_donchian_burst(b_oos, c)) for r, c in d_tr[:16]])


if __name__ == "__main__":
    main()
