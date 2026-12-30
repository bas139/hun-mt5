"""Backtest & calibration script for AuraQuant Gold Dobby/Relick RSI Grid & IG Scalp Burst.

Pulls real Exness Gold (`XAUUSDc`) historical M15 & M5 bars from the local MT5 terminal
and evaluates realistic bar-by-bar execution (conservative worst-case SL before TP,
Exness spread, zero repaint on closed bars, Train vs Blind OOS stability check) on a
Standard-lot XAUUSD/XAUUSDm scale (100 oz/lot -> 0.01 lot = $1.00 per $1.00 price move).
"""

from __future__ import annotations

import argparse
from dataclasses import dataclass
from datetime import datetime, timezone
from typing import Literal

import MetaTrader5 as mt5
import numpy as np
import pandas as pd


@dataclass(frozen=True)
class GridConfig:
    name: str
    tf: Literal["M15", "M5"] = "M15"
    rsi_period: int = 14
    rsi_buy: float = 38.0
    rsi_sell: float = 62.0
    confirm_crossback: bool = True
    trend_ema_period: int = 200      # 0=off, >0 only trade with EMA trend
    max_atr_usd: float = 11.0        # 0=off, skip entry when ATR > cap
    base_lot: float = 0.01
    martingale_mult: float = 2.0
    max_levels: int = 4
    step_usd: float = 5.0            # Minimum adverse distance ($) from last entry
    add_on_bar_close_only: bool = True
    l1_tp_usd: float = 18.0
    l1_trail_start_usd: float = 8.0
    l1_trail_dist_usd: float = 3.5
    recovery_tp_usd: float = 2.0
    hard_basket_sl_usd: float = 55.0
    max_sl_per_day: int = 1
    skip_monday: bool = True
    session_start: int = 0           # Server/UTC hour inclusive (0..23)
    session_end: int = 23            # Server/UTC hour inclusive
    spread_usd: float = 0.20


@dataclass(frozen=True)
class BurstConfig:
    name: str
    tf: Literal["M5", "M15"] = "M15"
    burst_orders: int = 5
    lot_per_order: float = 0.01
    fast_ema: int = 9
    slow_ema: int = 21
    trend_ema: int = 50
    entry_style: Literal["breakout", "ema_impulse", "ema_pullback"] = "breakout"
    lookback: int = 16
    impulse_atr_mult: float = 0.60
    tp_atr_mult: float = 2.8
    sl_atr_mult: float = 1.2
    trail_start_atr: float = 1.1
    trail_dist_atr: float = 0.7
    max_sl_per_day: int = 1
    skip_monday: bool = True
    session_start: int = 7
    session_end: int = 19
    cooldown_bars: int = 6
    spread_usd: float = 0.20


@dataclass
class SimResult:
    name: str
    baskets: int
    baskets_per_day: float
    wins: int
    losses: int
    winrate_pct: float
    net_usd: float
    h1_usd: float
    h2_usd: float
    max_dd_usd: float
    worst_day_usd: float
    profit_factor: float
    l4_hits: int


def fetch_rates(symbol: str, tf: int, count: int) -> pd.DataFrame:
    rates = mt5.copy_rates_from_pos(symbol, tf, 0, count)
    if rates is None or len(rates) == 0:
        raise RuntimeError(f"Failed to load rates for {symbol} tf={tf}")
    df = pd.DataFrame(rates)
    df["dt"] = pd.to_datetime(df["time"], unit="s", utc=True)
    return df


def compute_rsi_wilder(close: np.ndarray, period: int = 14) -> np.ndarray:
    n = len(close)
    rsi = np.full(n, np.nan, dtype=np.float64)
    if n <= period:
        return rsi
    delta = np.diff(close)
    gains = np.where(delta > 0.0, delta, 0.0)
    losses = np.where(delta < 0.0, -delta, 0.0)
    avg_gain = np.mean(gains[:period])
    avg_loss = np.mean(losses[:period])
    rsi[period] = 100.0 if avg_loss == 0.0 else 100.0 - (100.0 / (1.0 + avg_gain / avg_loss))
    for i in range(period + 1, n):
        avg_gain = (avg_gain * (period - 1) + gains[i - 1]) / period
        avg_loss = (avg_loss * (period - 1) + losses[i - 1]) / period
        rsi[i] = 100.0 if avg_loss == 0.0 else 100.0 - (100.0 / (1.0 + avg_gain / avg_loss))
    return rsi


def compute_atr(high: np.ndarray, low: np.ndarray, close: np.ndarray, period: int = 14) -> np.ndarray:
    n = len(close)
    tr = np.zeros(n, dtype=np.float64)
    tr[0] = high[0] - low[0]
    for i in range(1, n):
        tr[i] = max(high[i] - low[i], abs(high[i] - close[i - 1]), abs(low[i] - close[i - 1]))
    atr = np.full(n, np.nan, dtype=np.float64)
    if n <= period:
        return atr
    atr[period] = np.mean(tr[1 : period + 1])
    for i in range(period + 1, n):
        atr[i] = (atr[i - 1] * (period - 1) + tr[i]) / period
    return atr


def compute_ema(close: np.ndarray, period: int) -> np.ndarray:
    out = np.empty(len(close), dtype=np.float64)
    alpha = 2.0 / (period + 1.0)
    out[0] = close[0]
    for i in range(1, len(close)):
        out[i] = alpha * close[i] + (1.0 - alpha) * out[i - 1]
    return out


def summarize(name: str, trades: list[tuple[int, float, int]], split_ts: int, trading_days: int) -> SimResult:
    if not trades:
        return SimResult(name, 0, 0.0, 0, 0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0)
    pnls = [t[1] for t in trades]
    wins = sum(1 for p in pnls if p > 0)
    losses = sum(1 for p in pnls if p <= 0)
    gw = sum(p for p in pnls if p > 0)
    gl = abs(sum(p for p in pnls if p <= 0))
    pf = (gw / gl) if gl > 1e-9 else 99.0
    net = sum(pnls)
    h1 = sum(p for ts, p, _ in trades if ts < split_ts)
    h2 = sum(p for ts, p, _ in trades if ts >= split_ts)

    eq = 0.0
    peak = 0.0
    max_dd = 0.0
    daily: dict[str, float] = {}
    for ts, p, _ in trades:
        eq += p
        if eq > peak:
            peak = eq
        dd = peak - eq
        if dd > max_dd:
            max_dd = dd
        day_key = datetime.fromtimestamp(ts, tz=timezone.utc).strftime("%Y-%m-%d")
        daily[day_key] = daily.get(day_key, 0.0) + p
    worst_day = min(daily.values()) if daily else 0.0
    l4_hits = sum(1 for _, _, lvl in trades if lvl >= 4)
    bpd = len(trades) / max(trading_days, 1)
    return SimResult(name, len(trades), bpd, wins, losses, 100.0 * wins / len(trades), net, h1, h2, max_dd, worst_day, pf, l4_hits)


class CachedBars:
    """Precomputed arrays & indicator cache so multi-config M5 sweeps run in seconds."""

    def __init__(self, df: pd.DataFrame) -> None:
        self.times = df["time"].to_numpy(dtype=np.int64)
        self.opens = df["open"].to_numpy(dtype=np.float64)
        self.highs = df["high"].to_numpy(dtype=np.float64)
        self.lows = df["low"].to_numpy(dtype=np.float64)
        self.closes = df["close"].to_numpy(dtype=np.float64)
        self.weekdays = df["dt"].dt.day_of_week.to_numpy()
        self.hours = df["dt"].dt.hour.to_numpy()
        self.day_ids = self.times // 86400
        self.trading_days = int(len(np.unique(self.day_ids)))
        self.atr14 = compute_atr(self.highs, self.lows, self.closes, 14)
        self._rsi: dict[int, np.ndarray] = {}
        self._ema: dict[int, np.ndarray] = {}

    def rsi(self, period: int) -> np.ndarray:
        if period not in self._rsi:
            self._rsi[period] = compute_rsi_wilder(self.closes, period)
        return self._rsi[period]

    def ema(self, period: int) -> np.ndarray:
        if period not in self._ema:
            self._ema[period] = compute_ema(self.closes, period)
        return self._ema[period]


def simulate_relick_grid_fast(b: CachedBars, cfg: GridConfig) -> SimResult:
    rsi = b.rsi(cfg.rsi_period)
    atr = b.atr14
    ema = b.ema(cfg.trend_ema_period) if cfg.trend_ema_period > 0 else None

    direction = 0
    entries: list[tuple[float, float]] = []
    last_entry_ref = 0.0
    l1_peak_pnl = 0.0
    l1_trail_floor = -1e9

    day_key_cur = -1
    sl_today = 0
    trades: list[tuple[int, float, int]] = []

    def basket_pnl(mark_bid: float, side: int, legs: list[tuple[float, float]]) -> float:
        close_px = mark_bid if side > 0 else (mark_bid + cfg.spread_usd)
        return sum((close_px - px) * side * lot * 100.0 for px, lot in legs)

    n = len(b.times)
    start_idx = max(cfg.rsi_period + 5, cfg.trend_ema_period + 5, 30)
    split_ts = int(b.times[start_idx + (n - start_idx) // 2])

    for i in range(start_idx, n):
        day_id = int(b.day_ids[i])
        if day_id != day_key_cur:
            day_key_cur = day_id
            sl_today = 0

        if direction != 0:
            if cfg.add_on_bar_close_only and len(entries) < cfg.max_levels:
                adverse = (last_entry_ref - b.opens[i]) if direction > 0 else (b.opens[i] - last_entry_ref)
                if adverse >= cfg.step_usd:
                    open_pnl = basket_pnl(b.opens[i], direction, entries)
                    if open_pnl > -(cfg.hard_basket_sl_usd * 0.90):
                        new_lot = cfg.base_lot * (cfg.martingale_mult ** len(entries))
                        exec_px = (b.opens[i] + cfg.spread_usd) if direction > 0 else b.opens[i]
                        entries.append((exec_px, new_lot))
                        last_entry_ref = b.opens[i]
                        l1_trail_floor = -1e9

            if direction > 0:
                worst_pnl = basket_pnl(b.lows[i], direction, entries)
                best_pnl = basket_pnl(b.highs[i], direction, entries)
            else:
                worst_pnl = basket_pnl(b.highs[i], direction, entries)
                best_pnl = basket_pnl(b.lows[i], direction, entries)

            if worst_pnl <= -cfg.hard_basket_sl_usd:
                trades.append((int(b.times[i]), -cfg.hard_basket_sl_usd, len(entries)))
                sl_today += 1
                direction = 0
                entries = []
                continue

            if len(entries) == 1 and l1_trail_floor > -1e8 and worst_pnl <= l1_trail_floor:
                trades.append((int(b.times[i]), l1_trail_floor, 1))
                direction = 0
                entries = []
                continue

            tp_target = cfg.l1_tp_usd if len(entries) == 1 else cfg.recovery_tp_usd
            if best_pnl >= tp_target:
                trades.append((int(b.times[i]), tp_target, len(entries)))
                direction = 0
                entries = []
                continue

            if len(entries) == 1 and cfg.l1_trail_start_usd > 0.0:
                close_pnl = basket_pnl(b.closes[i], direction, entries)
                if close_pnl > l1_peak_pnl:
                    l1_peak_pnl = close_pnl
                if l1_peak_pnl >= cfg.l1_trail_start_usd:
                    l1_trail_floor = max(l1_trail_floor, l1_peak_pnl - cfg.l1_trail_dist_usd)
            continue

        if cfg.skip_monday and b.weekdays[i] == 0:
            continue
        if cfg.max_sl_per_day > 0 and sl_today >= cfg.max_sl_per_day:
            continue
        hr = int(b.hours[i])
        if hr < cfg.session_start or hr > cfg.session_end:
            continue

        r1, r2 = rsi[i - 1], rsi[i - 2]
        a1 = atr[i - 1]
        if np.isnan(r1) or np.isnan(r2) or np.isnan(a1) or a1 <= 0.0:
            continue
        if cfg.max_atr_usd > 0.0 and a1 > cfg.max_atr_usd:
            continue

        sig = 0
        if cfg.confirm_crossback:
            if r2 <= cfg.rsi_buy and r1 > cfg.rsi_buy:
                sig = 1
            elif r2 >= cfg.rsi_sell and r1 < cfg.rsi_sell:
                sig = -1
        else:
            if r1 <= cfg.rsi_buy:
                sig = 1
            elif r1 >= cfg.rsi_sell:
                sig = -1

        if sig != 0 and ema is not None:
            if sig == 1 and b.closes[i - 1] < ema[i - 1]:
                sig = 0
            elif sig == -1 and b.closes[i - 1] > ema[i - 1]:
                sig = 0

        if sig != 0:
            direction = sig
            ref_px = b.opens[i]
            exec_px = (ref_px + cfg.spread_usd) if sig > 0 else ref_px
            entries = [(exec_px, cfg.base_lot)]
            last_entry_ref = ref_px
            l1_peak_pnl = 0.0
            l1_trail_floor = -1e9

    return summarize(cfg.name, trades, split_ts, b.trading_days)


def simulate_ig_burst_fast(b: CachedBars, cfg: BurstConfig) -> SimResult:
    ema_f = b.ema(cfg.fast_ema)
    ema_s = b.ema(cfg.slow_ema)
    ema_t = b.ema(cfg.trend_ema)
    atr = b.atr14

    direction = 0
    entries: list[tuple[float, float]] = []
    tp_usd = 0.0
    sl_usd = 0.0
    peak_pnl = 0.0
    trail_floor = -1e9
    trail_start_usd = 0.0
    trail_dist_usd = 0.0
    last_close_bar = -999
    day_key_cur = -1
    sl_today = 0
    trades: list[tuple[int, float, int]] = []

    def basket_pnl(mark_bid: float, side: int, legs: list[tuple[float, float]]) -> float:
        close_px = mark_bid if side > 0 else (mark_bid + cfg.spread_usd)
        return sum((close_px - px) * side * lot * 100.0 for px, lot in legs)

    n = len(b.times)
    start_idx = max(cfg.trend_ema + 5, cfg.lookback + 5, 60)
    split_ts = int(b.times[start_idx + (n - start_idx) // 2])

    for i in range(start_idx, n):
        day_id = int(b.day_ids[i])
        if day_id != day_key_cur:
            day_key_cur = day_id
            sl_today = 0

        if direction != 0:
            if direction > 0:
                worst_pnl = basket_pnl(b.lows[i], direction, entries)
                best_pnl = basket_pnl(b.highs[i], direction, entries)
            else:
                worst_pnl = basket_pnl(b.highs[i], direction, entries)
                best_pnl = basket_pnl(b.lows[i], direction, entries)

            active_sl = max(-sl_usd, trail_floor)
            if worst_pnl <= active_sl:
                trades.append((int(b.times[i]), active_sl, len(entries)))
                if active_sl < 0:
                    sl_today += 1
                direction = 0
                entries = []
                last_close_bar = i
                continue

            if best_pnl >= tp_usd:
                trades.append((int(b.times[i]), tp_usd, len(entries)))
                direction = 0
                entries = []
                last_close_bar = i
                continue

            close_pnl = basket_pnl(b.closes[i], direction, entries)
            if close_pnl > peak_pnl:
                peak_pnl = close_pnl
            if peak_pnl >= trail_start_usd:
                trail_floor = max(trail_floor, peak_pnl - trail_dist_usd)
            continue

        if cfg.skip_monday and b.weekdays[i] == 0:
            continue
        if cfg.max_sl_per_day > 0 and sl_today >= cfg.max_sl_per_day:
            continue
        if i - last_close_bar < cfg.cooldown_bars:
            continue
        hr = int(b.hours[i])
        if hr < cfg.session_start or hr > cfg.session_end:
            continue

        a1 = atr[i - 1]
        if np.isnan(a1) or a1 <= 0.0:
            continue

        sig = 0
        if cfg.entry_style == "breakout":
            hi_prev = np.max(b.highs[i - cfg.lookback - 1 : i - 1])
            lo_prev = np.min(b.lows[i - cfg.lookback - 1 : i - 1])
            if b.closes[i - 1] > hi_prev and ema_f[i - 1] > ema_s[i - 1] > ema_t[i - 1]:
                sig = 1
            elif b.closes[i - 1] < lo_prev and ema_f[i - 1] < ema_s[i - 1] < ema_t[i - 1]:
                sig = -1
        elif cfg.entry_style == "ema_impulse":
            body = b.closes[i - 1] - b.opens[i - 1]
            if body > cfg.impulse_atr_mult * a1 and b.closes[i - 1] > ema_f[i - 1] > ema_s[i - 1] > ema_t[i - 1]:
                sig = 1
            elif body < -cfg.impulse_atr_mult * a1 and b.closes[i - 1] < ema_f[i - 1] < ema_s[i - 1] < ema_t[i - 1]:
                sig = -1
        elif cfg.entry_style == "ema_pullback":
            if ema_f[i - 1] > ema_s[i - 1] > ema_t[i - 1] and b.lows[i - 1] <= ema_f[i - 1] and b.closes[i - 1] > ema_f[i - 1] and b.closes[i - 1] > b.opens[i - 1]:
                sig = 1
            elif ema_f[i - 1] < ema_s[i - 1] < ema_t[i - 1] and b.highs[i - 1] >= ema_f[i - 1] and b.closes[i - 1] < ema_f[i - 1] and b.closes[i - 1] < b.opens[i - 1]:
                sig = -1

        if sig != 0:
            direction = sig
            ref_px = b.opens[i]
            entries = []
            for k in range(cfg.burst_orders):
                stagger = k * 0.05 * sig
                exec_px = (ref_px + cfg.spread_usd + stagger) if sig > 0 else (ref_px + stagger)
                entries.append((exec_px, cfg.lot_per_order))
            total_lots = cfg.burst_orders * cfg.lot_per_order
            tp_usd = max(4.0, a1 * cfg.tp_atr_mult * total_lots * 100.0)
            sl_usd = max(7.0, a1 * cfg.sl_atr_mult * total_lots * 100.0)
            trail_start_usd = a1 * cfg.trail_start_atr * total_lots * 100.0
            trail_dist_usd = a1 * cfg.trail_dist_atr * total_lots * 100.0
            peak_pnl = 0.0
            trail_floor = -1e9

    return summarize(cfg.name, trades, split_ts, b.trading_days)


def print_pair_table(title: str, rows: list[tuple[SimResult, SimResult]]) -> None:
    print(f"\n=== {title} ===")
    hdr = (
        f"{'Config':<38} | {'TrBskt':>6} {'/Day':>4} {'TrWR':>5} {'TrPF':>5} {'TrNet$':>8} {'TrDD$':>6} "
        f"| {'OOSBsk':>6} {'/Day':>4} {'OOSWR':>5} {'OOSPF':>5} {'OOSNet$':>8} {'OOSDD$':>6}"
    )
    print(hdr)
    print("-" * len(hdr))
    for tr, oos in rows:
        print(
            f"{tr.name:<38} | {tr.baskets:>6} {tr.baskets_per_day:>4.1f} {tr.winrate_pct:>4.1f}% {tr.profit_factor:>5.2f} {tr.net_usd:>+8.1f} {tr.max_dd_usd:>6.1f} "
            f"| {oos.baskets:>6} {oos.baskets_per_day:>4.1f} {oos.winrate_pct:>4.1f}% {oos.profit_factor:>5.2f} {oos.net_usd:>+8.1f} {oos.max_dd_usd:>6.1f}"
        )


def run_m5_tune() -> None:
    if not mt5.initialize():
        raise RuntimeError("Could not initialize MT5")
    try:
        df_m5 = fetch_rates("XAUUSDc", mt5.TIMEFRAME_M5, 80000)
    finally:
        mt5.shutdown()

    split_dt = pd.Timestamp("2026-07-01", tz="UTC")
    df_tr = df_m5[df_m5["dt"] < split_dt].reset_index(drop=True)
    df_oos = df_m5[df_m5["dt"] >= split_dt].reset_index(drop=True)

    b_tr = CachedBars(df_tr)
    b_oos = CachedBars(df_oos)
    atr_all = compute_atr(df_m5["high"].to_numpy(), df_m5["low"].to_numpy(), df_m5["close"].to_numpy(), 14)
    print(
        f"M5 Data: Train={len(df_tr)} bars ({df_tr['dt'].iloc[0].date()}..{df_tr['dt'].iloc[-1].date()}, {b_tr.trading_days}d) | "
        f"Blind OOS={len(df_oos)} bars ({df_oos['dt'].iloc[0].date()}..{df_oos['dt'].iloc[-1].date()}, {b_oos.trading_days}d)"
    )
    print(
        f"M5 ATR(14): p25=${np.nanpercentile(atr_all,25):.2f} median=${np.nanmedian(atr_all):.2f} "
        f"p75=${np.nanpercentile(atr_all,75):.2f} p90=${np.nanpercentile(atr_all,90):.2f}"
    )

    # 1) High-Frequency M5 Relick RSI Grid Sweep
    grid_candidates: list[GridConfig] = []
    for rsi_p, buy_lv, sell_lv in [(7, 30, 70), (7, 35, 65), (10, 35, 65), (10, 40, 60), (14, 38, 62), (14, 42, 58)]:
        for ema_p in [100, 200]:
            for step_u, l1_tp, tr_s, tr_d in [
                (3.0, 9.0, 4.5, 2.0),
                (3.5, 11.0, 5.5, 2.5),
                (4.0, 12.0, 6.0, 2.5),
                (4.5, 14.0, 6.5, 3.0),
            ]:
                for atr_cap in [6.5, 8.0]:
                    name = f"M5_R{rsi_p}_{buy_lv}_E{ema_p}_S{step_u}_TP{l1_tp:.0f}_A{atr_cap}"
                    grid_candidates.append(
                        GridConfig(
                            name=name,
                            tf="M5",
                            rsi_period=rsi_p,
                            rsi_buy=float(buy_lv),
                            rsi_sell=float(sell_lv),
                            confirm_crossback=True,
                            trend_ema_period=ema_p,
                            max_atr_usd=atr_cap,
                            base_lot=0.01,
                            martingale_mult=2.0,
                            max_levels=4,
                            step_usd=step_u,
                            add_on_bar_close_only=True,
                            l1_tp_usd=l1_tp,
                            l1_trail_start_usd=tr_s,
                            l1_trail_dist_usd=tr_d,
                            recovery_tp_usd=1.5,
                            hard_basket_sl_usd=55.0,
                            max_sl_per_day=1,
                            skip_monday=True,
                        )
                    )

    # Evaluate on Train first, sort by Train PF * sqrt(freq), then check Blind OOS!
    grid_scored: list[tuple[float, GridConfig, SimResult]] = []
    for cfg in grid_candidates:
        r_tr = simulate_relick_grid_fast(b_tr, cfg)
        if r_tr.baskets_per_day >= 1.2 and r_tr.net_usd > 0:
            score = r_tr.profit_factor * min(r_tr.baskets_per_day, 5.0) ** 0.35
            grid_scored.append((score, cfg, r_tr))
    grid_scored.sort(key=lambda x: x[0], reverse=True)

    # Show top 12 Train winners evaluated on Blind OOS (plus a few baseline high-freq configs if fewer than 12)
    top_grid = grid_scored[:14]
    if len(top_grid) < 8:
        all_tr = [(simulate_relick_grid_fast(b_tr, c), c) for c in grid_candidates]
        all_tr.sort(key=lambda x: x[0].profit_factor, reverse=True)
        top_grid = [(r.profit_factor, c, r) for r, c in all_tr[:14]]

    grid_rows = [(r_tr, simulate_relick_grid_fast(b_oos, cfg)) for _, cfg, r_tr in top_grid]
    print_pair_table("MODE 1 (M5 HIGH-FREQ RELICK RSI GRID): TRAIN vs BLIND OOS", grid_rows)

    # 2) High-Frequency M5 IG-Reel Multi-Order Burst Sweep (3x0.01 & 5x0.01)
    burst_candidates: list[BurstConfig] = []
    for style in ["ema_impulse", "breakout", "ema_pullback"]:
        for lb_or_imp in ([8, 12, 16] if style == "breakout" else [0.55, 0.75, 0.95] if style == "ema_impulse" else [0.0]):
            for tp_m, sl_m, ts_m, td_m in [
                (2.2, 1.1, 0.9, 0.6),
                (2.6, 1.2, 1.0, 0.65),
                (3.0, 1.2, 1.1, 0.7),
                (2.0, 1.0, 0.8, 0.5),
            ]:
                for cd in [3, 6]:
                    tag = f"L{lb_or_imp}" if style == "breakout" else (f"I{lb_or_imp}" if style == "ema_impulse" else "PB")
                    name = f"M5B_{style[:3]}_{tag}_TP{tp_m}_SL{sl_m}_CD{cd}"
                    burst_candidates.append(
                        BurstConfig(
                            name=name,
                            tf="M5",
                            burst_orders=5,
                            lot_per_order=0.01,
                            fast_ema=9,
                            slow_ema=21,
                            trend_ema=50,
                            entry_style=style,  # type: ignore[arg-type]
                            lookback=int(lb_or_imp) if style == "breakout" else 12,
                            impulse_atr_mult=float(lb_or_imp) if style == "ema_impulse" else 0.6,
                            tp_atr_mult=tp_m,
                            sl_atr_mult=sl_m,
                            trail_start_atr=ts_m,
                            trail_dist_atr=td_m,
                            max_sl_per_day=1,
                            skip_monday=True,
                            session_start=7,
                            session_end=19,
                            cooldown_bars=cd,
                        )
                    )

    burst_tr_all = [(simulate_ig_burst_fast(b_tr, c), c) for c in burst_candidates]
    burst_tr_all.sort(key=lambda x: (x[0].profit_factor if x[0].baskets_per_day >= 1.2 else 0.0), reverse=True)
    burst_rows = [(r_tr, simulate_ig_burst_fast(b_oos, cfg)) for r_tr, cfg in burst_tr_all[:14]]
    print_pair_table("MODE 2 (M5 HIGH-FREQ IG-REEL BURST 5x0.01): TRAIN vs BLIND OOS", burst_rows)


def main() -> None:
    parser = argparse.ArgumentParser()
    parser.add_argument("--mode", choices=["m5-tune"], default="m5-tune")
    args = parser.parse_args()
    if args.mode == "m5-tune":
        run_m5_tune()


if __name__ == "__main__":
    main()
