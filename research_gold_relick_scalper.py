"""Backtest & calibration script for AuraQuant Gold Dobby/Relick RSI Grid & IG Scalp Burst.

Pulls real Exness Gold (`XAUUSDc`) historical M15 & M5 bars from the local MT5 terminal
and evaluates realistic bar-by-bar execution (conservative worst-case SL before TP,
Exness spread, zero repaint on closed bars, split-half H1/H2 stability check) on a
Standard-lot XAUUSD/XAUUSDm scale (100 oz/lot -> 0.01 lot = $1.00 per $1.00 price move).
"""

from __future__ import annotations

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
    rsi_buy: float = 30.0
    rsi_sell: float = 70.0
    confirm_crossback: bool = True
    trend_ema_period: int = 0        # 0=off, >0 only trade with EMA trend
    max_atr_usd: float = 0.0         # 0=off, skip entry when ATR > cap
    base_lot: float = 0.01
    martingale_mult: float = 2.0
    max_levels: int = 4
    step_usd: float = 6.0            # Minimum distance ($) from last entry to add next recovery leg
    add_on_bar_close_only: bool = True  # Max 1 recovery add per closed bar (prevents flash-crash stacking)
    l1_tp_usd: float = 12.0          # Level-1 runner TP ($)
    l1_trail_start_usd: float = 6.0  # Level-1 trailing activation ($) (0=off)
    l1_trail_dist_usd: float = 3.0   # Level-1 trailing lock distance ($)
    recovery_tp_usd: float = 2.00    # Level-2+ quick basket exit TP ($)
    hard_basket_sl_usd: float = 55.0 # Hard basket SL ($)
    max_sl_per_day: int = 1          # Relick 1-and-done circuit breaker
    skip_monday: bool = True         # Relick No-Monday filter
    spread_usd: float = 0.20         # Exness typical 200 pts on 3-digit XAUUSDm


@dataclass(frozen=True)
class BurstConfig:
    name: str
    tf: Literal["M5", "M15"] = "M15"
    burst_orders: int = 5            # Stacked micro-orders (IG reel style)
    lot_per_order: float = 0.01
    fast_ema: int = 9
    slow_ema: int = 21
    trend_ema: int = 50
    entry_style: Literal["breakout", "asian_orb", "ema_impulse"] = "breakout"
    lookback: int = 12
    tp_atr_mult: float = 2.2
    sl_atr_mult: float = 1.2
    trail_start_atr: float = 1.0
    trail_dist_atr: float = 0.7
    max_sl_per_day: int = 1
    skip_monday: bool = True
    cooldown_bars: int = 6
    spread_usd: float = 0.20


@dataclass
class SimResult:
    name: str
    baskets: int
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


def summarize(name: str, trades: list[tuple[int, float, int]], split_ts: int) -> SimResult:
    if not trades:
        return SimResult(name, 0, 0, 0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0)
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
    return SimResult(name, len(trades), wins, losses, 100.0 * wins / len(trades), net, h1, h2, max_dd, worst_day, pf, l4_hits)


def simulate_relick_grid(df: pd.DataFrame, cfg: GridConfig) -> SimResult:
    times = df["time"].to_numpy(dtype=np.int64)
    opens = df["open"].to_numpy(dtype=np.float64)
    highs = df["high"].to_numpy(dtype=np.float64)
    lows = df["low"].to_numpy(dtype=np.float64)
    closes = df["close"].to_numpy(dtype=np.float64)
    weekdays = df["dt"].dt.day_of_week.to_numpy()

    rsi = compute_rsi_wilder(closes, cfg.rsi_period)
    atr = compute_atr(highs, lows, closes, 14)
    ema = compute_ema(closes, cfg.trend_ema_period) if cfg.trend_ema_period > 0 else None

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

    n = len(df)
    start_idx = max(cfg.rsi_period + 5, cfg.trend_ema_period + 5, 30)
    split_ts = int(times[start_idx + (n - start_idx) // 2])

    for i in range(start_idx, n):
        day_id = int(times[i] // 86400)
        if day_id != day_key_cur:
            day_key_cur = day_id
            sl_today = 0

        if direction != 0:
            # 1) Check bar open for bar-close-confirmed recovery grid add (max 1 per bar)
            if cfg.add_on_bar_close_only and len(entries) < cfg.max_levels:
                adverse = (last_entry_ref - opens[i]) if direction > 0 else (opens[i] - last_entry_ref)
                if adverse >= cfg.step_usd:
                    open_pnl = basket_pnl(opens[i], direction, entries)
                    if open_pnl > -cfg.hard_basket_sl_usd:
                        new_lot = cfg.base_lot * (cfg.martingale_mult ** len(entries))
                        exec_px = (opens[i] + cfg.spread_usd) if direction > 0 else opens[i]
                        entries.append((exec_px, new_lot))
                        last_entry_ref = opens[i]
                        l1_trail_floor = -1e9  # Recovery mode disables L1 trail

            # 2) Intra-bar PnL bounds
            if direction > 0:
                worst_pnl = basket_pnl(lows[i], direction, entries)
                best_pnl = basket_pnl(highs[i], direction, entries)
            else:
                worst_pnl = basket_pnl(highs[i], direction, entries)
                best_pnl = basket_pnl(lows[i], direction, entries)

            # Hard Basket SL checked first (conservative)
            if worst_pnl <= -cfg.hard_basket_sl_usd:
                trades.append((int(times[i]), -cfg.hard_basket_sl_usd, len(entries)))
                sl_today += 1
                direction = 0
                entries = []
                continue

            # Level-1 trailing stop check (from prior bar's locked floor)
            if len(entries) == 1 and l1_trail_floor > -1e8 and worst_pnl <= l1_trail_floor:
                trades.append((int(times[i]), l1_trail_floor, 1))
                direction = 0
                entries = []
                continue

            # TP check (2-level exit: wider L1 TP vs quick Recovery TP)
            tp_target = cfg.l1_tp_usd if len(entries) == 1 else cfg.recovery_tp_usd
            if best_pnl >= tp_target:
                trades.append((int(times[i]), tp_target, len(entries)))
                direction = 0
                entries = []
                continue

            # Update L1 trailing floor using bar close (causal, no lookahead)
            if len(entries) == 1 and cfg.l1_trail_start_usd > 0.0:
                close_pnl = basket_pnl(closes[i], direction, entries)
                if close_pnl > l1_peak_pnl:
                    l1_peak_pnl = close_pnl
                if l1_peak_pnl >= cfg.l1_trail_start_usd:
                    l1_trail_floor = max(l1_trail_floor, l1_peak_pnl - cfg.l1_trail_dist_usd)

            continue

        if cfg.skip_monday and weekdays[i] == 0:
            continue
        if cfg.max_sl_per_day > 0 and sl_today >= cfg.max_sl_per_day:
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
            if sig == 1 and closes[i - 1] < ema[i - 1]:
                sig = 0
            elif sig == -1 and closes[i - 1] > ema[i - 1]:
                sig = 0

        if sig != 0:
            direction = sig
            ref_px = opens[i]
            exec_px = (ref_px + cfg.spread_usd) if sig > 0 else ref_px
            entries = [(exec_px, cfg.base_lot)]
            last_entry_ref = ref_px
            l1_peak_pnl = 0.0
            l1_trail_floor = -1e9

    return summarize(cfg.name, trades, split_ts)


def simulate_ig_burst(df: pd.DataFrame, cfg: BurstConfig) -> SimResult:
    times = df["time"].to_numpy(dtype=np.int64)
    opens = df["open"].to_numpy(dtype=np.float64)
    highs = df["high"].to_numpy(dtype=np.float64)
    lows = df["low"].to_numpy(dtype=np.float64)
    closes = df["close"].to_numpy(dtype=np.float64)
    weekdays = df["dt"].dt.day_of_week.to_numpy()
    hours = df["dt"].dt.hour.to_numpy()

    ema_f = compute_ema(closes, cfg.fast_ema)
    ema_s = compute_ema(closes, cfg.slow_ema)
    ema_t = compute_ema(closes, cfg.trend_ema)
    atr = compute_atr(highs, lows, closes, 14)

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

    n = len(df)
    start_idx = max(cfg.trend_ema + 5, cfg.lookback + 5, 60)
    split_ts = int(times[start_idx + (n - start_idx) // 2])

    for i in range(start_idx, n):
        day_id = int(times[i] // 86400)
        if day_id != day_key_cur:
            day_key_cur = day_id
            sl_today = 0

        if direction != 0:
            if direction > 0:
                worst_pnl = basket_pnl(lows[i], direction, entries)
                best_pnl = basket_pnl(highs[i], direction, entries)
            else:
                worst_pnl = basket_pnl(highs[i], direction, entries)
                best_pnl = basket_pnl(lows[i], direction, entries)

            active_sl = max(-sl_usd, trail_floor)
            if worst_pnl <= active_sl:
                trades.append((int(times[i]), active_sl, len(entries)))
                if active_sl < 0:
                    sl_today += 1
                direction = 0
                entries = []
                last_close_bar = i
                continue

            if best_pnl >= tp_usd:
                trades.append((int(times[i]), tp_usd, len(entries)))
                direction = 0
                entries = []
                last_close_bar = i
                continue

            close_pnl = basket_pnl(closes[i], direction, entries)
            if close_pnl > peak_pnl:
                peak_pnl = close_pnl
            if peak_pnl >= trail_start_usd:
                trail_floor = max(trail_floor, peak_pnl - trail_dist_usd)
            continue

        if cfg.skip_monday and weekdays[i] == 0:
            continue
        if cfg.max_sl_per_day > 0 and sl_today >= cfg.max_sl_per_day:
            continue
        if i - last_close_bar < cfg.cooldown_bars:
            continue
        # Active London/NY session window for clean momentum scalping
        if hours[i] < 7 or hours[i] > 19:
            continue

        a1 = atr[i - 1]
        if np.isnan(a1) or a1 <= 0.0:
            continue

        sig = 0
        if cfg.entry_style == "breakout":
            hi_prev = np.max(highs[i - cfg.lookback - 1 : i - 1])
            lo_prev = np.min(lows[i - cfg.lookback - 1 : i - 1])
            if closes[i - 1] > hi_prev and ema_f[i - 1] > ema_s[i - 1] > ema_t[i - 1]:
                sig = 1
            elif closes[i - 1] < lo_prev and ema_f[i - 1] < ema_s[i - 1] < ema_t[i - 1]:
                sig = -1
        elif cfg.entry_style == "ema_impulse":
            body = closes[i - 1] - opens[i - 1]
            if body > 0.6 * a1 and closes[i - 1] > ema_f[i - 1] > ema_s[i - 1] > ema_t[i - 1]:
                sig = 1
            elif body < -0.6 * a1 and closes[i - 1] < ema_f[i - 1] < ema_s[i - 1] < ema_t[i - 1]:
                sig = -1

        if sig != 0:
            direction = sig
            ref_px = opens[i]
            entries = []
            for k in range(cfg.burst_orders):
                stagger = k * 0.05 * sig
                exec_px = (ref_px + cfg.spread_usd + stagger) if sig > 0 else (ref_px + stagger)
                entries.append((exec_px, cfg.lot_per_order))
            total_lots = cfg.burst_orders * cfg.lot_per_order
            tp_usd = max(5.0, a1 * cfg.tp_atr_mult * total_lots * 100.0)
            sl_usd = max(8.0, a1 * cfg.sl_atr_mult * total_lots * 100.0)
            trail_start_usd = a1 * cfg.trail_start_atr * total_lots * 100.0
            trail_dist_usd = a1 * cfg.trail_dist_atr * total_lots * 100.0
            peak_pnl = 0.0
            trail_floor = -1e9

    return summarize(cfg.name, trades, split_ts)


def print_table(title: str, results: list[SimResult]) -> None:
    print(f"\n=== {title} ===")
    header = f"{'Config':<40} {'Bskt':>4} {'WR%':>6} {'Net$':>8} {'H1$':>8} {'H2$':>8} {'MaxDD$':>7} {'WDay$':>7} {'PF':>5} {'L4':>3}"
    print(header)
    print("-" * len(header))
    for r in results:
        print(
            f"{r.name:<40} {r.baskets:>4} {r.winrate_pct:>5.1f}% {r.net_usd:>+8.1f} "
            f"{r.h1_usd:>+8.1f} {r.h2_usd:>+8.1f} {r.max_dd_usd:>7.1f} {r.worst_day_usd:>+7.1f} "
            f"{r.profit_factor:>5.2f} {r.l4_hits:>3}"
        )


def main() -> None:
    if not mt5.initialize():
        raise RuntimeError("Could not initialize MT5")
    try:
        df_m15_all = fetch_rates("XAUUSDc", mt5.TIMEFRAME_M15, 20000)
        df_m5_all = fetch_rates("XAUUSDc", mt5.TIMEFRAME_M5, 20000)
    finally:
        mt5.shutdown()

    cut_3m = pd.Timestamp("2026-09-20", tz="UTC")
    cut_6m = pd.Timestamp("2026-07-01", tz="UTC")
    df_m15_3m = df_m15_all[df_m15_all["dt"] >= cut_3m].reset_index(drop=True)
    df_m15_6m = df_m15_all[df_m15_all["dt"] >= cut_6m].reset_index(drop=True)
    df_m5_3m = df_m5_all[df_m5_all["dt"] >= cut_3m].reset_index(drop=True)

    # Test Bar-Close-Confirmed Recovery + Level-1 Runner/Trailing TP!
    grid_cfgs = [
        GridConfig("M15_Pure_RSI30_70_S4_L1TP12_SL55", "M15", 14, 30, 70, False, 0, 0, 0.01, 2.0, 4, 4.0, True, 12.0, 6.0, 3.0, 2.0, 55.0, 1, True),
        GridConfig("M15_Hook_RSI30_70_S4_L1TP14_SL55", "M15", 14, 30, 70, True, 0, 0, 0.01, 2.0, 4, 4.0, True, 14.0, 7.0, 3.0, 2.0, 55.0, 1, True),
        GridConfig("M15_Hook_RSI28_72_S5_L1TP16_SL65", "M15", 14, 28, 72, True, 0, 0, 0.01, 2.0, 4, 5.0, True, 16.0, 8.0, 3.5, 2.5, 65.0, 1, True),
        GridConfig("M15_EMA200_RSI38_62_S4_L1TP15_SL55", "M15", 14, 38, 62, True, 200, 12.0, 0.01, 2.0, 4, 4.0, True, 15.0, 7.0, 3.0, 2.0, 55.0, 1, True),
        GridConfig("M15_EMA200_RSI42_58_S5_L1TP18_SL55", "M15", 14, 42, 58, True, 200, 12.0, 0.01, 2.0, 4, 5.0, True, 18.0, 8.0, 3.5, 2.5, 55.0, 1, True),
        GridConfig("M15_EMA200_RSI45_55_S6_L1TP20_SL55", "M15", 14, 45, 55, True, 200, 14.0, 0.01, 2.0, 4, 6.0, True, 20.0, 9.0, 4.0, 2.5, 55.0, 1, True),
        GridConfig("M5_Pure_RSI25_75_S4_L1TP10_SL55", "M5", 14, 25, 75, False, 0, 0, 0.01, 2.0, 4, 4.0, True, 10.0, 5.0, 2.5, 2.0, 55.0, 1, True),
        GridConfig("M5_Hook_RSI25_75_S4_L1TP12_SL55", "M5", 14, 25, 75, True, 0, 0, 0.01, 2.0, 4, 4.0, True, 12.0, 6.0, 2.5, 2.0, 55.0, 1, True),
        GridConfig("M5_EMA200_RSI35_65_S4_L1TP12_SL55", "M5", 14, 35, 65, True, 200, 8.0, 0.01, 2.0, 4, 4.0, True, 12.0, 6.0, 2.5, 2.0, 55.0, 1, True),
        GridConfig("M5_EMA200_RSI40_60_S5_L1TP15_SL55", "M5", 14, 40, 60, True, 200, 9.0, 0.01, 2.0, 4, 5.0, True, 15.0, 7.0, 3.0, 2.0, 55.0, 1, True),
    ]

    res_3m = [simulate_relick_grid(df_m15_3m if c.tf == "M15" else df_m5_3m, c) for c in grid_cfgs]
    print_table("[3-MONTH] BAR-CONFIRMED RELICK RSI GRID + L1 RUNNER TRAIL", res_3m)

    res_6m = [simulate_relick_grid(df_m15_6m, c) for c in grid_cfgs if c.tf == "M15"]
    print_table("[6-MONTH M15] BAR-CONFIRMED RELICK RSI GRID + L1 RUNNER TRAIL", res_6m)

    burst_cfgs = [
        BurstConfig("IGBurst_M15_5x0.01_BO12_TP2.4_SL1.2", "M15", 5, 0.01, 9, 21, 50, "breakout", 12, 2.4, 1.2, 1.0, 0.7),
        BurstConfig("IGBurst_M15_5x0.01_BO16_TP2.8_SL1.2", "M15", 5, 0.01, 9, 21, 50, "breakout", 16, 2.8, 1.2, 1.1, 0.7),
        BurstConfig("IGBurst_M15_5x0.01_Imp_TP2.4_SL1.2", "M15", 5, 0.01, 9, 21, 50, "ema_impulse", 12, 2.4, 1.2, 1.0, 0.7),
        BurstConfig("IGBurst_M5_5x0.01_BO16_TP2.6_SL1.2", "M5", 5, 0.01, 9, 21, 50, "breakout", 16, 2.6, 1.2, 1.0, 0.7),
        BurstConfig("IGBurst_M5_5x0.01_Imp_TP2.4_SL1.2", "M5", 5, 0.01, 9, 21, 50, "ema_impulse", 12, 2.4, 1.2, 1.0, 0.7),
    ]
    res_b3 = [simulate_ig_burst(df_m15_3m if c.tf == "M15" else df_m5_3m, c) for c in burst_cfgs]
    print_table("[3-MONTH] IG REEL-STYLE MULTI-ORDER SCALP BURST (5 x 0.01)", res_b3)
    res_b6 = [simulate_ig_burst(df_m15_6m, c) for c in burst_cfgs if c.tf == "M15"]
    print_table("[6-MONTH M15] IG REEL-STYLE MULTI-ORDER SCALP BURST (5 x 0.01)", res_b6)


if __name__ == "__main__":
    main()
