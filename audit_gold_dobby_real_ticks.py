"""Strict Real-Tick Audit of AuraQuant_GoldDobby_Scalper (commit e6975fa presets).

Read-only audit on 100% Real Exness Bid/Ask Ticks (`Common/Files/aq_ticks/XAUUSDc_*.bin`):
  - Warmup: 2025-11 (indicators only; zero entries)
  - Evaluation: 2025-12-01 00:00:00 UTC .. 2026-12-29 23:59:59 UTC (12.95 months)
  - H1: 2025-12-01 .. 2026-06-15 23:59:59 UTC
  - H2: 2026-06-16 .. 2026-12-29 23:59:59 UTC
  - Zero-Lookahead (`shift 1` closed M15 bars built directly from real Bid ticks)
  - Exact Real Bid/Ask spread + sequential execution delay (100ms & 250ms per order)
  - True tick-by-tick continuous mark-to-market Equity Drawdown (intra-bar floating DD)
  - Exact Hard Basket SL slippage blow-through measurement

DOES NOT connect to MT5, DOES NOT touch Live EA/account, DOES NOT modify `aq_ticks`.
"""

from __future__ import annotations

import math
import time
from dataclasses import dataclass, field
from datetime import datetime, timezone
from pathlib import Path

import numpy as np
import pandas as pd

COMMON_FILES = Path(r"C:\Users\Admin\AppData\Roaming\MetaQuotes\Terminal\Common\Files")
TICKS_DIR = COMMON_FILES / "aq_ticks"
NEWS_CSV = COMMON_FILES / "aq_usd_high_news_2024_2026.csv"
REPORT_PATH = Path(__file__).resolve().parent / "reports" / "gold_dobby_real_tick_audit.md"

TICK_DTYPE = np.dtype([("time_msc", "<i8"), ("bid", "<f8"), ("ask", "<f8")])

EVAL_START_TS = int(datetime(2025, 12, 1, 0, 0, 0, tzinfo=timezone.utc).timestamp())
H1_END_EXCL_TS = int(datetime(2026, 6, 16, 0, 0, 0, tzinfo=timezone.utc).timestamp())
EVAL_END_EXCL_TS = int(datetime(2026, 12, 30, 0, 0, 0, tzinfo=timezone.utc).timestamp())
EVAL_MONTHS = (EVAL_END_EXCL_TS - EVAL_START_TS) / (30.4375 * 86400.0)  # ~12.944 months

CAPITALS = (200.0, 500.0, 1000.0)


@dataclass
class TickStore:
    """Read-only memmap wrapper over monthly Exness tick .bin archives."""

    files: list[Path]
    mmaps: list[np.memmap]
    first_msc: list[int]
    last_msc: list[int]

    @classmethod
    def open_readonly(cls, ticks_dir: Path) -> "TickStore":
        manifest = ticks_dir / "manifest.txt"
        names = [ln.strip() for ln in manifest.read_text(encoding="utf-8").splitlines() if ln.strip()]
        files = [ticks_dir / name for name in names]
        mmaps: list[np.memmap] = []
        first_msc: list[int] = []
        last_msc: list[int] = []
        for p in files:
            mm = np.memmap(p, dtype=TICK_DTYPE, mode="r")
            mmaps.append(mm)
            first_msc.append(int(mm["time_msc"][0]))
            last_msc.append(int(mm["time_msc"][-1]))
        return cls(files=files, mmaps=mmaps, first_msc=first_msc, last_msc=last_msc)

    def total_ticks(self) -> int:
        return sum(len(mm) for mm in self.mmaps)

    def lookup_at_or_after(self, file_idx: int, start_hint: int, target_msc: int) -> tuple[int, int, int, float, float]:
        """Find exact first tick with time_msc >= target_msc, seamlessly crossing month boundaries."""
        fi = file_idx
        hint = start_hint
        while fi < len(self.mmaps):
            mm = self.mmaps[fi]
            if target_msc <= self.last_msc[fi]:
                t_arr = mm["time_msc"]
                idx = int(np.searchsorted(t_arr[hint:], target_msc, side="left")) + hint
                if idx >= len(mm):
                    idx = len(mm) - 1
                rec = mm[idx]
                return fi, idx, int(rec["time_msc"]), float(rec["bid"]), float(rec["ask"])
            fi += 1
            hint = 0
        # Fallback: very last tick in archive
        fi = len(self.mmaps) - 1
        idx = len(self.mmaps[fi]) - 1
        rec = self.mmaps[fi][idx]
        return fi, idx, int(rec["time_msc"]), float(rec["bid"]), float(rec["ask"])


@dataclass
class M15Dataset:
    bar_ts: np.ndarray          # UTC bar open seconds (int64)
    opens: np.ndarray
    highs: np.ndarray
    lows: np.ndarray
    closes: np.ndarray
    weekdays: np.ndarray        # 0=Mon .. 6=Sun
    hours: np.ndarray           # 0..23 UTC
    day_ids: np.ndarray
    # Tick slices for each M15 bar: list of [(file_idx, start_idx, end_idx_excl), ...]
    bar_slices: list[list[tuple[int, int, int]]]
    # Causal indicators aligned to bar index
    rsi14: np.ndarray
    atr14: np.ndarray
    ema200: np.ndarray
    ema9: np.ndarray
    ema21: np.ndarray
    ema50: np.ndarray
    hi16_prev: np.ndarray       # max(high[i-17 .. i-2]) matching MQL5 k=2..17
    lo16_prev: np.ndarray       # min(low[i-17 .. i-2])  matching MQL5 k=2..17


def compute_rsi_wilder(close: np.ndarray, period: int = 14) -> np.ndarray:
    n = len(close)
    rsi = np.full(n, np.nan, dtype=np.float64)
    if n <= period:
        return rsi
    delta = np.diff(close)
    gains = np.where(delta > 0.0, delta, 0.0)
    losses = np.where(delta < 0.0, -delta, 0.0)
    avg_g = float(np.mean(gains[:period]))
    avg_l = float(np.mean(losses[:period]))
    rsi[period] = 100.0 if avg_l == 0.0 else 100.0 - (100.0 / (1.0 + avg_g / avg_l))
    for i in range(period + 1, n):
        avg_g = (avg_g * (period - 1) + gains[i - 1]) / period
        avg_l = (avg_l * (period - 1) + losses[i - 1]) / period
        rsi[i] = 100.0 if avg_l == 0.0 else 100.0 - (100.0 / (1.0 + avg_g / avg_l))
    return rsi


def compute_atr_wilder(high: np.ndarray, low: np.ndarray, close: np.ndarray, period: int = 14) -> np.ndarray:
    n = len(close)
    tr = np.zeros(n, dtype=np.float64)
    tr[0] = high[0] - low[0]
    for i in range(1, n):
        tr[i] = max(high[i] - low[i], abs(high[i] - close[i - 1]), abs(low[i] - close[i - 1]))
    atr = np.full(n, np.nan, dtype=np.float64)
    if n <= period:
        return atr
    atr[period] = float(np.mean(tr[1 : period + 1]))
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


def build_m15_from_real_ticks(store: TickStore) -> M15Dataset:
    """Aggregate exact Bid M15 OHLC bars + exact tick-slice indices from all 14 monthly .bin files."""
    bar_ts_list: list[int] = []
    o_list: list[float] = []
    h_list: list[float] = []
    l_list: list[float] = []
    c_list: list[float] = []
    slices_list: list[list[tuple[int, int, int]]] = []

    for fi, mm in enumerate(store.mmaps):
        t_msc = mm["time_msc"]
        bid = mm["bid"]
        bar_ids = (t_msc // 900_000) * 900  # exact UTC M15 open second
        boundaries = np.flatnonzero(np.diff(bar_ids)) + 1
        starts = np.empty(len(boundaries) + 1, dtype=np.int64)
        ends = np.empty(len(boundaries) + 1, dtype=np.int64)
        starts[0] = 0
        starts[1:] = boundaries
        ends[:-1] = boundaries
        ends[-1] = len(mm)

        b_ts_arr = bar_ids[starts]
        b_open = bid[starts]
        b_close = bid[ends - 1]
        b_high = np.maximum.reduceat(bid, starts)
        b_low = np.minimum.reduceat(bid, starts)

        for j in range(len(starts)):
            ts = int(b_ts_arr[j])
            s_idx = int(starts[j])
            e_idx = int(ends[j])
            op = float(b_open[j])
            hi = float(b_high[j])
            lo = float(b_low[j])
            cl = float(b_close[j])
            if bar_ts_list and ts == bar_ts_list[-1]:
                # Rare cross-file boundary bar -> merge seamlessly
                if hi > h_list[-1]:
                    h_list[-1] = hi
                if lo < l_list[-1]:
                    l_list[-1] = lo
                c_list[-1] = cl
                slices_list[-1].append((fi, s_idx, e_idx))
            else:
                bar_ts_list.append(ts)
                o_list.append(op)
                h_list.append(hi)
                l_list.append(lo)
                c_list.append(cl)
                slices_list.append([(fi, s_idx, e_idx)])

    bar_ts = np.array(bar_ts_list, dtype=np.int64)
    opens = np.array(o_list, dtype=np.float64)
    highs = np.array(h_list, dtype=np.float64)
    lows = np.array(l_list, dtype=np.float64)
    closes = np.array(c_list, dtype=np.float64)

    dts = pd.to_datetime(bar_ts, unit="s", utc=True)
    weekdays = dts.day_of_week.to_numpy(dtype=np.int8)
    hours = dts.hour.to_numpy(dtype=np.int8)
    day_ids = bar_ts // 86400

    rsi14 = compute_rsi_wilder(closes, 14)
    atr14 = compute_atr_wilder(highs, lows, closes, 14)
    ema200 = compute_ema(closes, 200)
    ema9 = compute_ema(closes, 9)
    ema21 = compute_ema(closes, 21)
    ema50 = compute_ema(closes, 50)
    hi16_prev = pd.Series(highs).shift(2).rolling(16).max().to_numpy(dtype=np.float64)
    lo16_prev = pd.Series(lows).shift(2).rolling(16).min().to_numpy(dtype=np.float64)

    return M15Dataset(
        bar_ts=bar_ts,
        opens=opens,
        highs=highs,
        lows=lows,
        closes=closes,
        weekdays=weekdays,
        hours=hours,
        day_ids=day_ids,
        bar_slices=slices_list,
        rsi14=rsi14,
        atr14=atr14,
        ema200=ema200,
        ema9=ema9,
        ema21=ema21,
        ema50=ema50,
        hi16_prev=hi16_prev,
        lo16_prev=lo16_prev,
    )


def load_usd_news(news_csv: Path) -> tuple[np.ndarray, str, str]:
    ndf = pd.read_csv(news_csv)
    ts = np.sort(ndf["time_utc"].to_numpy(dtype=np.int64))
    dmin = datetime.fromtimestamp(int(ts[0]), tz=timezone.utc).strftime("%Y-%m-%d")
    dmax = datetime.fromtimestamp(int(ts[-1]), tz=timezone.utc).strftime("%Y-%m-%d")
    return ts, dmin, dmax


def is_news_blocked(news_ts: np.ndarray, ts_sec: int, before_min: int = 60, after_min: int = 60) -> bool:
    # Block if any event E satisfies: ts_sec - after_min*60 <= E <= ts_sec + before_min*60
    lo = ts_sec - after_min * 60
    hi = ts_sec + before_min * 60
    idx = int(np.searchsorted(news_ts, lo, side="left"))
    return idx < len(news_ts) and int(news_ts[idx]) <= hi


@dataclass
class BasketRecord:
    entry_ts: int
    exit_ts: int
    direction: int          # +1 BUY, -1 SELL
    levels: int             # 1..4 for Mode 1; 5 or 1 for Mode 2
    total_lots: float
    realized_pnl: float     # Exact USD PnL from real delayed Bid/Ask fills
    spread_cost: float      # Exact round-trip real spread paid (0.5*entry_spread + 0.5*exit_spread)
    exit_spread_usd: float  # Real Bid/Ask spread ($) at exit trigger tick
    delay_slip_cost: float  # Exact PnL difference vs 0ms instantaneous fills (positive = cost/loss)
    exit_reason: str        # L1_TP / L1_TRAIL / REC_TP / HARD_SL / BURST_TP / BURST_TRAIL / BURST_SL / EOD_END
    nominal_sl: float       # Nominal hard SL threshold (positive USD)
    min_floating_pnl: float # Worst tick-level floating PnL experienced while basket was open


@dataclass
class ContinuousDDTracker:
    """Tracks continuous mark-to-market tick-level equity drawdown for each starting capital."""

    realized_pnl: float = 0.0
    peaks: dict[float, float] = field(default_factory=lambda: {c: c for c in CAPITALS})
    max_dd_usd: dict[float, float] = field(default_factory=lambda: {c: 0.0 for c in CAPITALS})
    max_dd_pct: dict[float, float] = field(default_factory=lambda: {c: 0.0 for c in CAPITALS})
    min_eq: dict[float, float] = field(default_factory=lambda: {c: c for c in CAPITALS})
    blown_stopout20: dict[float, bool] = field(default_factory=lambda: {c: False for c in CAPITALS})

    def update_range(self, min_float: float, max_float: float) -> None:
        # Conservative order: update trough against existing peak, then update peak
        # Wait: within a slice where both rise and fall happen, the caller passes exact
        # tick-level worst DD if needed; we also support exact tick-array update below!
        for c in CAPITALS:
            eq_lo = c + self.realized_pnl + min_float
            eq_hi = c + self.realized_pnl + max_float
            if eq_lo < self.min_eq[c]:
                self.min_eq[c] = eq_lo
            if eq_lo <= c * 0.20:
                self.blown_stopout20[c] = True
            dd_u = self.peaks[c] - eq_lo
            if dd_u > self.max_dd_usd[c]:
                self.max_dd_usd[c] = dd_u
            if self.peaks[c] > 0.0:
                dd_p = (dd_u / self.peaks[c]) * 100.0
                if dd_p > self.max_dd_pct[c]:
                    self.max_dd_pct[c] = dd_p
            if eq_hi > self.peaks[c]:
                self.peaks[c] = eq_hi

    def update_tick_array(self, float_arr: np.ndarray) -> None:
        """Exact tick-by-tick continuous running-peak equity drawdown over a NumPy slice."""
        if len(float_arr) == 0:
            return
        min_f = float(np.min(float_arr))
        max_f = float(np.max(float_arr))
        base = self.realized_pnl
        # Fast path when no new peak is possible in this slice:
        # only need running peak when base + max_f > current min peak!
        need_exact = any((c + base + max_f) > self.peaks[c] for c in CAPITALS)
        if not need_exact:
            for c in CAPITALS:
                eq_lo = c + base + min_f
                if eq_lo < self.min_eq[c]:
                    self.min_eq[c] = eq_lo
                if eq_lo <= c * 0.20:
                    self.blown_stopout20[c] = True
                dd_u = self.peaks[c] - eq_lo
                if dd_u > self.max_dd_usd[c]:
                    self.max_dd_usd[c] = dd_u
                if self.peaks[c] > 0.0:
                    dd_p = (dd_u / self.peaks[c]) * 100.0
                    if dd_p > self.max_dd_pct[c]:
                        self.max_dd_pct[c] = dd_p
            return

        # Exact tick-by-tick running peak & drawdown (captures intra-bar peak -> trough!)
        run_max_f = np.maximum.accumulate(float_arr)
        for c in CAPITALS:
            eq_arr = (c + base) + float_arr
            pk_arr = np.maximum(self.peaks[c], (c + base) + run_max_f)
            dd_arr = pk_arr - eq_arr
            max_u = float(np.max(dd_arr))
            if max_u > self.max_dd_usd[c]:
                self.max_dd_usd[c] = max_u
            # Max % DD at each tick relative to running peak
            with np.errstate(divide="ignore", invalid="ignore"):
                dd_pct_arr = np.where(pk_arr > 0.0, (dd_arr / pk_arr) * 100.0, 0.0)
            max_p = float(np.max(dd_pct_arr))
            if max_p > self.max_dd_pct[c]:
                self.max_dd_pct[c] = max_p
            eq_lo = float(np.min(eq_arr))
            if eq_lo < self.min_eq[c]:
                self.min_eq[c] = eq_lo
            if eq_lo <= c * 0.20:
                self.blown_stopout20[c] = True
            self.peaks[c] = float(pk_arr[-1])

    def realize(self, pnl: float) -> None:
        self.realized_pnl += pnl
        for c in CAPITALS:
            eq = c + self.realized_pnl
            if eq < self.min_eq[c]:
                self.min_eq[c] = eq
            if eq <= c * 0.20:
                self.blown_stopout20[c] = True
            if eq > self.peaks[c]:
                self.peaks[c] = eq
            dd_u = self.peaks[c] - eq
            if dd_u > self.max_dd_usd[c]:
                self.max_dd_usd[c] = dd_u
            if self.peaks[c] > 0.0:
                dd_p = (dd_u / self.peaks[c]) * 100.0
                if dd_p > self.max_dd_pct[c]:
                    self.max_dd_pct[c] = dd_p


def close_legs_sequential(
    store: TickStore,
    trig_fi: int,
    trig_idx: int,
    trig_msc: int,
    trig_bid: float,
    trig_ask: float,
    direction: int,
    legs: list[tuple[float, float, float]],  # (exec_px, lot, zero_delay_px)
    delay_ms: int,
) -> tuple[float, float, int, float]:
    """Close all open legs sequentially (delay_ms per broker round-trip) and compute exact PnL + delay slip + exit spread cost."""
    cur_fi, cur_idx, cur_msc = trig_fi, trig_idx, trig_msc
    realized = 0.0
    zero_delay_pnl = 0.0
    exit_half_spread_cost = 0.0
    zd_exit_px = trig_bid if direction > 0 else trig_ask

    # Close LIFO matching MQL5 `for(int i = PositionsTotal() - 1; i >= 0; i--)`
    for exec_px, lot, zd_entry_px in reversed(legs):
        cur_fi, cur_idx, cur_msc, e_bid, e_ask = store.lookup_at_or_after(cur_fi, cur_idx, cur_msc + delay_ms)
        close_px = e_bid if direction > 0 else e_ask
        realized += (close_px - exec_px) * direction * lot * 100.0
        zero_delay_pnl += (zd_exit_px - zd_entry_px) * direction * lot * 100.0
        exit_half_spread_cost += 0.5 * max(0.0, e_ask - e_bid) * lot * 100.0

    delay_slip_cost = zero_delay_pnl - realized
    return realized, delay_slip_cost, cur_msc, exit_half_spread_cost


def run_mode1_relick_real_ticks(
    store: TickStore,
    ds: M15Dataset,
    news_ts: np.ndarray,
    delay_ms: int,
    use_news_filter: bool = True,
) -> tuple[list[BasketRecord], ContinuousDDTracker]:
    """Exact tick-by-tick simulation of Mode 1 (AuraQuant_GoldDobby_RelickM15_Demo.set, commit e6975fa)."""
    # Exact locked preset parameters (ZERO tuning)
    RSI_BUY = 38.0
    RSI_SELL = 62.0
    MAX_ATR = 11.0
    MAX_SPREAD_USD = 0.400  # 400 pts * 0.001
    BASE_LOT = 0.01
    MART_MULT = 2.0
    MAX_LEVELS = 4
    GRID_STEP = 5.0
    L1_TP = 18.0
    L1_TR_START = 8.0
    L1_TR_DIST = 3.5
    REC_TP = 2.0
    HARD_SL = 55.0
    MAX_SL_DAY = 1

    dd = ContinuousDDTracker()
    records: list[BasketRecord] = []

    # Open basket state
    direction = 0
    legs: list[tuple[float, float, float]] = []  # (exec_px, lot, zero_delay_px)
    entry_ts = 0
    spread_cost = 0.0
    last_open_px = 0.0
    l1_peak = 0.0
    l1_trail = -1e9
    basket_min_float = 0.0
    # Cursor tracking where the latest open fill landed so we don't evaluate ticks BEFORE fill!
    active_after_fi = -1
    active_after_idx = -1

    day_cur = -1
    sl_today = 0

    n_bars = len(ds.bar_ts)
    for i in range(205, n_bars):
        ts = int(ds.bar_ts[i])
        if ts < EVAL_START_TS:
            continue
        if ts >= EVAL_END_EXCL_TS:
            break

        d_id = int(ds.day_ids[i])
        if d_id != day_cur:
            day_cur = d_id
            sl_today = 0

        slices = ds.bar_slices[i]
        first_fi, first_s, _ = slices[0]
        first_rec = store.mmaps[first_fi][first_s]
        bar0_msc = int(first_rec["time_msc"])
        bar0_bid = float(first_rec["bid"])
        bar0_ask = float(first_rec["ask"])

        # --- If flat -> check entry strictly on new closed M15 bar (shift 1 / shift 2) ---
        if direction == 0:
            if ds.weekdays[i] == 0:  # Skip Monday
                continue
            if sl_today >= MAX_SL_DAY:
                continue
            if use_news_filter and is_news_blocked(news_ts, ts, 60, 60):
                continue
            if (bar0_ask - bar0_bid) > MAX_SPREAD_USD + 1e-9:
                continue

            r1 = ds.rsi14[i - 1]
            r2 = ds.rsi14[i - 2]
            a1 = ds.atr14[i - 1]
            e1 = ds.ema200[i - 1]
            c1 = ds.closes[i - 1]
            if math.isnan(r1) or math.isnan(r2) or math.isnan(a1) or math.isnan(e1):
                continue
            if a1 > MAX_ATR:
                continue

            sig = 0
            if r2 <= RSI_BUY and r1 > RSI_BUY and c1 >= e1:
                sig = 1
            elif r2 >= RSI_SELL and r1 < RSI_SELL and c1 <= e1:
                sig = -1

            if sig == 0:
                continue

            # Execute L1 order with exact delay_ms
            f_fi, f_idx, f_msc, f_bid, f_ask = store.lookup_at_or_after(first_fi, first_s, bar0_msc + delay_ms)
            exec_px = f_ask if sig > 0 else f_bid
            zd_px = bar0_ask if sig > 0 else bar0_bid
            direction = sig
            legs = [(exec_px, BASE_LOT, zd_px)]
            entry_ts = ts
            spread_cost = 0.5 * max(0.0, f_ask - f_bid) * BASE_LOT * 100.0
            last_open_px = exec_px
            l1_peak = 0.0
            l1_trail = -1e9
            basket_min_float = 0.0
            active_after_fi = f_fi
            active_after_idx = f_idx
            # Continue directly into tick scan for the rest of bar i after the entry fill!
        else:
            # --- Basket already open at new M15 bar open: check Hard SL / TP / Recovery Add on bar0 tick ---
            # Note: MQL5 OnTick checks SL/TP first, then checks Recovery Add if isNewBar!
            # We will handle bar0 tick naturally via the tick scan, EXCEPT recovery add happens ONLY on bar0 tick!
            # Let's check exact bar0 tick first if bar0 is after active_after cursor:
            if (first_fi > active_after_fi) or (first_fi == active_after_fi and first_s > active_after_idx):
                qty = sum(l[1] for l in legs) * 100.0
                basis = sum(l[0] * l[1] for l in legs) * 100.0
                close_px0 = bar0_bid if direction > 0 else bar0_ask
                fl0 = (close_px0 * qty - basis) if direction > 0 else (basis - close_px0 * qty)
                dd.update_range(fl0, fl0)
                if fl0 < basket_min_float:
                    basket_min_float = fl0

                # Check exit on bar0 tick
                exit_reason = ""
                if fl0 <= -HARD_SL:
                    exit_reason = "HARD_SL"
                elif len(legs) == 1:
                    if fl0 >= L1_TP:
                        exit_reason = "L1_TP"
                    else:
                        if fl0 > l1_peak:
                            l1_peak = fl0
                        if l1_peak >= L1_TR_START:
                            l1_trail = max(l1_trail, l1_peak - L1_TR_DIST)
                        if l1_trail > -1e8 and fl0 <= l1_trail:
                            exit_reason = "L1_TRAIL"
                elif fl0 >= REC_TP:
                    exit_reason = "REC_TP"

                if exit_reason:
                    rpnl, dslip, ex_msc, ex_sp_half = close_legs_sequential(
                        store, first_fi, first_s, bar0_msc, bar0_bid, bar0_ask, direction, legs, delay_ms
                    )
                    if rpnl < basket_min_float:
                        basket_min_float = rpnl
                    dd.realize(rpnl)
                    if exit_reason == "HARD_SL":
                        sl_today += 1
                    records.append(
                        BasketRecord(
                            entry_ts=entry_ts,
                            exit_ts=ex_msc // 1000,
                            direction=direction,
                            levels=len(legs),
                            total_lots=sum(l[1] for l in legs),
                            realized_pnl=rpnl,
                            spread_cost=spread_cost + ex_sp_half,
                            exit_spread_usd=max(0.0, bar0_ask - bar0_bid),
                            delay_slip_cost=dslip,
                            exit_reason=exit_reason,
                            nominal_sl=HARD_SL,
                            min_floating_pnl=basket_min_float,
                        )
                    )
                    direction = 0
                    legs = []
                    continue

                # Still open -> Check Recovery Grid Add (new bar only, matches e6975fa lines 473-496)
                if len(legs) < MAX_LEVELS:
                    ref_now = bar0_ask if direction > 0 else bar0_bid
                    adverse = (last_open_px - ref_now) if direction > 0 else (ref_now - last_open_px)
                    if adverse >= GRID_STEP and fl0 > -(HARD_SL * 0.90):
                        next_lot = round(BASE_LOT * (MART_MULT ** len(legs)), 2)
                        f_fi, f_idx, f_msc, f_bid, f_ask = store.lookup_at_or_after(first_fi, first_s, bar0_msc + delay_ms)
                        exec_px = f_ask if direction > 0 else f_bid
                        zd_px = bar0_ask if direction > 0 else bar0_bid
                        legs.append((exec_px, next_lot, zd_px))
                        spread_cost += 0.5 * max(0.0, f_ask - f_bid) * next_lot * 100.0
                        last_open_px = exec_px
                        l1_trail = -1e9
                        active_after_fi = f_fi
                        active_after_idx = f_idx
                else:
                    active_after_fi = first_fi
                    active_after_idx = first_s

        # --- Vectorized exact tick-by-tick scan over remaining ticks in M15 bar i ---
        if direction == 0:
            continue

        qty = sum(l[1] for l in legs) * 100.0
        basis = sum(l[0] * l[1] for l in legs) * 100.0
        is_l1 = len(legs) == 1

        for fi, s_idx, e_idx in slices:
            if direction == 0:
                break
            if fi < active_after_fi:
                continue
            start = max(s_idx, active_after_idx + 1) if fi == active_after_fi else s_idx
            if start >= e_idx:
                continue

            mm = store.mmaps[fi]
            if direction > 0:
                px_arr = mm["bid"][start:e_idx]
                fl_arr = px_arr * qty - basis
            else:
                px_arr = mm["ask"][start:e_idx]
                fl_arr = basis - px_arr * qty

            # Determine exact first exit tick (Hard SL, TP, or L1 Trail)
            sl_mask = fl_arr <= -HARD_SL
            if is_l1:
                tp_mask = fl_arr >= L1_TP
                peak_arr = np.maximum(l1_peak, np.maximum.accumulate(fl_arr))
                trail_arr = np.where(peak_arr >= L1_TR_START, np.maximum(l1_trail, peak_arr - L1_TR_DIST), l1_trail)
                tr_mask = (trail_arr > -1e8) & (fl_arr <= trail_arr)
                any_exit = sl_mask | tp_mask | tr_mask
            else:
                tp_mask = fl_arr >= REC_TP
                tr_mask = None
                any_exit = sl_mask | tp_mask

            hits = np.flatnonzero(any_exit)
            if len(hits) == 0:
                # No exit in this slice -> update full-slice continuous DD & state
                dd.update_tick_array(fl_arr)
                min_f = float(np.min(fl_arr))
                if min_f < basket_min_float:
                    basket_min_float = min_f
                if is_l1:
                    l1_peak = float(peak_arr[-1])
                    l1_trail = float(trail_arr[-1])
                continue

            # Exact first hit tick inside slice!
            k = int(hits[0])
            sub_fl = fl_arr[: k + 1]
            dd.update_tick_array(sub_fl)
            min_f = float(np.min(sub_fl))
            if min_f < basket_min_float:
                basket_min_float = min_f

            if sl_mask[k]:
                exit_reason = "HARD_SL"
            elif tp_mask[k]:
                exit_reason = "L1_TP" if is_l1 else "REC_TP"
            else:
                exit_reason = "L1_TRAIL"

            hit_idx = start + k
            hit_rec = mm[hit_idx]
            rpnl, dslip, ex_msc, ex_sp_half = close_legs_sequential(
                store, fi, hit_idx, int(hit_rec["time_msc"]), float(hit_rec["bid"]), float(hit_rec["ask"]), direction, legs, delay_ms
            )
            if rpnl < basket_min_float:
                basket_min_float = rpnl
            dd.realize(rpnl)
            if exit_reason == "HARD_SL":
                sl_today += 1
            records.append(
                BasketRecord(
                    entry_ts=entry_ts,
                    exit_ts=ex_msc // 1000,
                    direction=direction,
                    levels=len(legs),
                    total_lots=sum(l[1] for l in legs),
                    realized_pnl=rpnl,
                    spread_cost=spread_cost + ex_sp_half,
                    exit_spread_usd=max(0.0, float(hit_rec["ask"] - hit_rec["bid"])),
                    delay_slip_cost=dslip,
                    exit_reason=exit_reason,
                    nominal_sl=HARD_SL,
                    min_floating_pnl=basket_min_float,
                )
            )
            direction = 0
            legs = []
            break

    # Mark-to-market close any residual position at end of evaluation window (2026-12-29)
    if direction != 0 and legs:
        last_bar_i = int(np.searchsorted(ds.bar_ts, EVAL_END_EXCL_TS, side="left")) - 1
        fi, _, e_idx = ds.bar_slices[last_bar_i][-1]
        rec = store.mmaps[fi][e_idx - 1]
        rpnl, dslip, ex_msc, ex_sp_half = close_legs_sequential(
            store, fi, e_idx - 1, int(rec["time_msc"]), float(rec["bid"]), float(rec["ask"]), direction, legs, delay_ms
        )
        dd.realize(rpnl)
        records.append(
            BasketRecord(
                entry_ts=entry_ts,
                exit_ts=ex_msc // 1000,
                direction=direction,
                levels=len(legs),
                total_lots=sum(l[1] for l in legs),
                realized_pnl=rpnl,
                spread_cost=spread_cost + ex_sp_half,
                exit_spread_usd=max(0.0, float(rec["ask"] - rec["bid"])),
                delay_slip_cost=dslip,
                exit_reason="END_WINDOW",
                nominal_sl=HARD_SL,
                min_floating_pnl=min(basket_min_float, rpnl),
            )
        )

    return records, dd


def run_mode2_igburst_real_ticks(
    store: TickStore,
    ds: M15Dataset,
    news_ts: np.ndarray,
    delay_ms: int,
    order_count: int = 5,
    lot_per_order: float = 0.01,
    use_news_filter: bool = True,
) -> tuple[list[BasketRecord], ContinuousDDTracker]:
    """Exact tick-by-tick simulation of Mode 2 (AuraQuant_GoldDobby_IGBurst_Demo.set, commit e6975fa).

    Run with (order_count=5, lot_per_order=0.01) for IG-Reel Burst,
    and (order_count=1, lot_per_order=0.05) for Single-Order apples-to-apples control.
    """
    MAX_SPREAD_USD = 0.400
    TP_ATR = 2.8
    SL_ATR = 1.2
    TR_START_ATR = 1.1
    TR_DIST_ATR = 0.7
    SESS_START = 7
    SESS_END = 19
    COOLDOWN_BARS = 6
    MAX_SL_DAY = 1

    dd = ContinuousDDTracker()
    records: list[BasketRecord] = []

    direction = 0
    legs: list[tuple[float, float, float]] = []
    entry_ts = 0
    spread_cost = 0.0
    tp_acc = 0.0
    sl_acc = 0.0
    tr_start = 0.0
    tr_dist = 0.0
    peak_acc = 0.0
    trail_acc = -1e9
    basket_min_float = 0.0
    active_after_fi = -1
    active_after_idx = -1

    day_cur = -1
    sl_today = 0
    last_close_bar = -999

    n_bars = len(ds.bar_ts)
    for i in range(60, n_bars):
        ts = int(ds.bar_ts[i])
        if ts < EVAL_START_TS:
            continue
        if ts >= EVAL_END_EXCL_TS:
            break

        d_id = int(ds.day_ids[i])
        if d_id != day_cur:
            day_cur = d_id
            sl_today = 0

        slices = ds.bar_slices[i]
        first_fi, first_s, _ = slices[0]
        first_rec = store.mmaps[first_fi][first_s]
        bar0_msc = int(first_rec["time_msc"])
        bar0_bid = float(first_rec["bid"])
        bar0_ask = float(first_rec["ask"])

        if direction == 0:
            if ds.weekdays[i] == 0:
                continue
            if sl_today >= MAX_SL_DAY:
                continue
            if (i - last_close_bar) < COOLDOWN_BARS:
                continue
            if ds.hours[i] < SESS_START or ds.hours[i] > SESS_END:
                continue
            if use_news_filter and is_news_blocked(news_ts, ts, 60, 60):
                continue
            if (bar0_ask - bar0_bid) > MAX_SPREAD_USD + 1e-9:
                continue

            a1 = ds.atr14[i - 1]
            hi_prev = ds.hi16_prev[i]
            lo_prev = ds.lo16_prev[i]
            if math.isnan(a1) or a1 <= 0.0 or math.isnan(hi_prev):
                continue

            ef, es, et = ds.ema9[i - 1], ds.ema21[i - 1], ds.ema50[i - 1]
            c1 = ds.closes[i - 1]
            sig = 0
            if c1 > hi_prev and ef > es > et:
                sig = 1
            elif c1 < lo_prev and ef < es < et:
                sig = -1

            if sig == 0:
                continue

            # Sequential order opening (each order waits 1 round-trip delay_ms!)
            cur_fi, cur_idx, cur_msc = first_fi, first_s, bar0_msc
            zd_px = bar0_ask if sig > 0 else bar0_bid
            new_legs: list[tuple[float, float, float]] = []
            sp_cost = 0.0
            for _ in range(order_count):
                cur_fi, cur_idx, cur_msc, f_bid, f_ask = store.lookup_at_or_after(cur_fi, cur_idx, cur_msc + delay_ms)
                exec_px = f_ask if sig > 0 else f_bid
                new_legs.append((exec_px, lot_per_order, zd_px))
                sp_cost += 0.5 * max(0.0, f_ask - f_bid) * lot_per_order * 100.0

            tot_lots = order_count * lot_per_order
            unit_val = tot_lots * 100.0
            direction = sig
            legs = new_legs
            entry_ts = ts
            spread_cost = sp_cost
            tp_acc = max(5.0, a1 * TP_ATR * unit_val)
            sl_acc = max(8.0, a1 * SL_ATR * unit_val)
            tr_start = a1 * TR_START_ATR * unit_val
            tr_dist = a1 * TR_DIST_ATR * unit_val
            peak_acc = 0.0
            trail_acc = -1e9
            basket_min_float = 0.0
            active_after_fi = cur_fi
            active_after_idx = cur_idx

        # --- Vectorized tick-by-tick scan over bar i ---
        if direction == 0:
            continue

        qty = sum(l[1] for l in legs) * 100.0
        basis = sum(l[0] * l[1] for l in legs) * 100.0

        for fi, s_idx, e_idx in slices:
            if direction == 0:
                break
            if fi < active_after_fi:
                continue
            start = max(s_idx, active_after_idx + 1) if fi == active_after_fi else s_idx
            if start >= e_idx:
                continue

            mm = store.mmaps[fi]
            if direction > 0:
                px_arr = mm["bid"][start:e_idx]
                fl_arr = px_arr * qty - basis
            else:
                px_arr = mm["ask"][start:e_idx]
                fl_arr = basis - px_arr * qty

            # Exact tick-by-tick activeStop (matching ManageIgBurstBasket: check stop -> TP -> update peak/trail)
            peak_after = np.maximum(peak_acc, np.maximum.accumulate(fl_arr))
            # Shift peak_after right by 1 so tick k sees peak from ticks <= k-1!
            peak_before = np.empty_like(peak_after)
            peak_before[0] = peak_acc
            if len(peak_after) > 1:
                peak_before[1:] = peak_after[:-1]

            trail_before = np.where(peak_before >= tr_start, np.maximum(trail_acc, peak_before - tr_dist), trail_acc)
            active_stop = np.maximum(-sl_acc, trail_before)

            stop_mask = fl_arr <= active_stop
            tp_mask = fl_arr >= tp_acc
            hits = np.flatnonzero(stop_mask | tp_mask)

            if len(hits) == 0:
                dd.update_tick_array(fl_arr)
                min_f = float(np.min(fl_arr))
                if min_f < basket_min_float:
                    basket_min_float = min_f
                peak_acc = float(peak_after[-1])
                if peak_acc >= tr_start:
                    trail_acc = max(trail_acc, peak_acc - tr_dist)
                continue

            k = int(hits[0])
            sub_fl = fl_arr[: k + 1]
            dd.update_tick_array(sub_fl)
            min_f = float(np.min(sub_fl))
            if min_f < basket_min_float:
                basket_min_float = min_f

            if stop_mask[k]:
                trig_loss = float(fl_arr[k]) < 0.0
                exit_reason = "BURST_SL" if trig_loss else "BURST_TRAIL"
            else:
                exit_reason = "BURST_TP"

            hit_idx = start + k
            hit_rec = mm[hit_idx]
            rpnl, dslip, ex_msc, ex_sp_half = close_legs_sequential(
                store, fi, hit_idx, int(hit_rec["time_msc"]), float(hit_rec["bid"]), float(hit_rec["ask"]), direction, legs, delay_ms
            )
            if rpnl < basket_min_float:
                basket_min_float = rpnl
            dd.realize(rpnl)
            if exit_reason == "BURST_SL":
                sl_today += 1
            last_close_bar = i
            records.append(
                BasketRecord(
                    entry_ts=entry_ts,
                    exit_ts=ex_msc // 1000,
                    direction=direction,
                    levels=order_count,
                    total_lots=sum(l[1] for l in legs),
                    realized_pnl=rpnl,
                    spread_cost=spread_cost + ex_sp_half,
                    exit_spread_usd=max(0.0, float(hit_rec["ask"] - hit_rec["bid"])),
                    delay_slip_cost=dslip,
                    exit_reason=exit_reason,
                    nominal_sl=sl_acc,
                    min_floating_pnl=basket_min_float,
                )
            )
            direction = 0
            legs = []
            break

    if direction != 0 and legs:
        last_bar_i = int(np.searchsorted(ds.bar_ts, EVAL_END_EXCL_TS, side="left")) - 1
        fi, _, e_idx = ds.bar_slices[last_bar_i][-1]
        rec = store.mmaps[fi][e_idx - 1]
        rpnl, dslip, ex_msc, ex_sp_half = close_legs_sequential(
            store, fi, e_idx - 1, int(rec["time_msc"]), float(rec["bid"]), float(rec["ask"]), direction, legs, delay_ms
        )
        dd.realize(rpnl)
        records.append(
            BasketRecord(
                entry_ts=entry_ts,
                exit_ts=ex_msc // 1000,
                direction=direction,
                levels=order_count,
                total_lots=sum(l[1] for l in legs),
                realized_pnl=rpnl,
                spread_cost=spread_cost + ex_sp_half,
                exit_spread_usd=max(0.0, float(rec["ask"] - rec["bid"])),
                delay_slip_cost=dslip,
                exit_reason="END_WINDOW",
                nominal_sl=sl_acc,
                min_floating_pnl=min(basket_min_float, rpnl),
            )
        )

    return records, dd


def calc_pf(pnls: list[float]) -> float:
    gw = sum(p for p in pnls if p > 0.0)
    gl = abs(sum(p for p in pnls if p <= 0.0))
    if gl <= 1e-9:
        return 99.99 if gw > 0 else 0.0
    return gw / gl


def pf_ex_top(pnls: list[float], k: int) -> float:
    wins = sorted([p for p in pnls if p > 0.0], reverse=True)
    losses = [p for p in pnls if p <= 0.0]
    trimmed = wins[k:] + losses
    return calc_pf(trimmed)


def analyze_run(label: str, recs: list[BasketRecord], dd: ContinuousDDTracker) -> dict:
    pnls = [r.realized_pnl for r in recs]
    wins = [p for p in pnls if p > 0.0]
    n = len(recs)
    wr = (100.0 * len(wins) / n) if n else 0.0
    avg_win = float(np.mean(wins)) if wins else 0.0
    avg_spread = float(np.mean([r.spread_cost for r in recs])) if n else 0.0
    tot_spread = sum(r.spread_cost for r in recs)
    tot_delay_slip = sum(r.delay_slip_cost for r in recs)
    spread_vs_avgwin = (avg_spread / avg_win * 100.0) if avg_win > 1e-9 else 999.0

    h1_recs = [r for r in recs if r.entry_ts < H1_END_EXCL_TS]
    h2_recs = [r for r in recs if r.entry_ts >= H1_END_EXCL_TS]
    buy_recs = [r for r in recs if r.direction > 0]
    sell_recs = [r for r in recs if r.direction < 0]

    sl_recs = [r for r in recs if r.exit_reason in ("HARD_SL", "BURST_SL")]
    worst_loss = min(pnls) if pnls else 0.0
    worst_rec = min(recs, key=lambda r: r.realized_pnl) if recs else None
    avg_sl_loss = float(np.mean([r.realized_pnl for r in sl_recs])) if sl_recs else 0.0
    avg_sl_overshoot = (
        float(np.mean([(-r.realized_pnl) - r.nominal_sl for r in sl_recs])) if sl_recs else 0.0
    )
    max_sl_overshoot = (
        max([(-r.realized_pnl) - r.nominal_sl for r in sl_recs]) if sl_recs else 0.0
    )

    pf_all = calc_pf(pnls)
    pf_ex1 = pf_ex_top(pnls, 1)
    pf_ex2 = pf_ex_top(pnls, 2)
    h1_pf = calc_pf([r.realized_pnl for r in h1_recs])
    h2_pf = calc_pf([r.realized_pnl for r in h2_recs])
    buy_pf = calc_pf([r.realized_pnl for r in buy_recs])
    sell_pf = calc_pf([r.realized_pnl for r in sell_recs])

    # Level breakdown
    lvl_counts = {}
    for r in recs:
        lvl_counts[r.levels] = lvl_counts.get(r.levels, 0) + 1

    # 4-Criteria Verdict (check DD <= 25% against each capital $200 / $500 / $1,000)
    pass_h1 = h1_pf >= 1.15
    pass_h2 = h2_pf >= 1.15
    pass_ex2 = pf_ex2 >= 1.10
    pass_dd = {c: (dd.max_dd_pct[c] <= 25.0 and not dd.blown_stopout20[c]) for c in CAPITALS}
    pass_any = pass_h1 and pass_h2 and pass_ex2 and any(pass_dd.values())

    return {
        "label": label,
        "baskets": n,
        "baskets_per_month": n / EVAL_MONTHS,
        "wr_pct": wr,
        "net_usd": sum(pnls),
        "avg_win": avg_win,
        "avg_spread": avg_spread,
        "tot_spread": tot_spread,
        "spread_vs_avgwin_pct": spread_vs_avgwin,
        "tot_delay_slip": tot_delay_slip,
        "pf": pf_all,
        "pf_ex1": pf_ex1,
        "pf_ex2": pf_ex2,
        "h1_n": len(h1_recs),
        "h1_net": sum(r.realized_pnl for r in h1_recs),
        "h1_pf": h1_pf,
        "h2_n": len(h2_recs),
        "h2_net": sum(r.realized_pnl for r in h2_recs),
        "h2_pf": h2_pf,
        "buy_n": len(buy_recs),
        "buy_net": sum(r.realized_pnl for r in buy_recs),
        "buy_pf": buy_pf,
        "sell_n": len(sell_recs),
        "sell_net": sum(r.realized_pnl for r in sell_recs),
        "sell_pf": sell_pf,
        "dd_usd": dict(dd.max_dd_usd),
        "dd_pct": dict(dd.max_dd_pct),
        "blown": dict(dd.blown_stopout20),
        "sl_hits": len(sl_recs),
        "avg_sl_loss": avg_sl_loss,
        "avg_sl_overshoot": avg_sl_overshoot,
        "max_sl_overshoot": max_sl_overshoot,
        "worst_loss": worst_loss,
        "worst_rec": worst_rec,
        "lvl_counts": lvl_counts,
        "pass_h1": pass_h1,
        "pass_h2": pass_h2,
        "pass_ex2": pass_ex2,
        "pass_dd": pass_dd,
        "verdict": "PASS" if pass_any else "FAIL",
    }


def main() -> None:
    t0 = time.perf_counter()
    print("[1/3] Opening read-only Real Tick memmaps in Common\\Files\\aq_ticks\\ ...")
    store = TickStore.open_readonly(TICKS_DIR)
    print(f"      Loaded {len(store.mmaps)} monthly files | Total real ticks = {store.total_ticks():,}")

    news_ts, n_min, n_max = load_usd_news(NEWS_CSV)
    print(f"      Loaded USD High-Impact News: {len(news_ts):,} events ({n_min} .. {n_max})")

    print("[2/3] Aggregating exact M15 Bid OHLC + causal shift-1 indicators (Nov 2025 warmup) ...")
    ds = build_m15_from_real_ticks(store)
    eval_bars = int(np.sum((ds.bar_ts >= EVAL_START_TS) & (ds.bar_ts < EVAL_END_EXCL_TS)))
    print(f"      Built {len(ds.bar_ts):,} total M15 bars ({eval_bars:,} in 2025-12-01..2026-12-29) in {time.perf_counter() - t0:.1f}s")

    print("[3/3] Running exact tick-by-tick simulations (Real Bid/Ask + 100ms / 250ms Delay) ...")
    runs: list[dict] = []

    for delay in (100, 250):
        recs, dd = run_mode1_relick_real_ticks(store, ds, news_ts, delay_ms=delay, use_news_filter=True)
        runs.append(analyze_run(f"Mode 1: Relick Grid (4L) @{delay}ms", recs, dd))

    for delay in (100, 250):
        recs, dd = run_mode2_igburst_real_ticks(store, ds, news_ts, delay_ms=delay, order_count=5, lot_per_order=0.01, use_news_filter=True)
        runs.append(analyze_run(f"Mode 2: IG Burst 5x0.01 @{delay}ms", recs, dd))

    for delay in (100, 250):
        recs, dd = run_mode2_igburst_real_ticks(store, ds, news_ts, delay_ms=delay, order_count=1, lot_per_order=0.05, use_news_filter=True)
        runs.append(analyze_run(f"Control: Single 1x0.05 @{delay}ms", recs, dd))

    # Also run a News=OFF sensitivity check on Mode 1 & Mode 2 @100ms (since MT5 Tester has no live Calendar)
    recs_m1_non, dd_m1_non = run_mode1_relick_real_ticks(store, ds, news_ts, delay_ms=100, use_news_filter=False)
    s_m1_non = analyze_run("Mode 1: Relick Grid (News=OFF) @100ms", recs_m1_non, dd_m1_non)
    recs_m2_non, dd_m2_non = run_mode2_igburst_real_ticks(store, ds, news_ts, delay_ms=100, order_count=5, lot_per_order=0.01, use_news_filter=False)
    s_m2_non = analyze_run("Mode 2: IG Burst 5x0.01 (News=OFF) @100ms", recs_m2_non, dd_m2_non)

    elapsed = time.perf_counter() - t0
    print(f"      All 8 exact tick-by-tick audits finished in {elapsed:.1f}s!\n")

    # Build Markdown Report + Console Summary
    lines: list[str] = []
    lines.append("# AuraQuant_GoldDobby_Scalper — 100% Real-Tick Audit Report")
    lines.append("")
    lines.append(f"- **Audit Commit Scope:** `e6975fa` locked presets (Zero parameter tuning) on branch `exp/gold-dobby-audit`")
    lines.append(f"- **Real Tick Source (Read-Only):** `Common\\Files\\aq_ticks\\XAUUSDc_*.bin` ({store.total_ticks():,} real Exness Bid/Ask ticks)")
    lines.append(f"- **Warmup / Eval Window:** Warmup `2025-11` | Eval `2025-12-01 .. 2026-12-29` ({EVAL_MONTHS:.2f} months, {eval_bars:,} M15 bars)")
    lines.append(f"- **H1 / H2 Split:** `H1 = 2025-12-01 .. 2026-06-15` | `H2 = 2026-06-16 .. 2026-12-29`")
    lines.append(f"- **USD High-Impact News (±60m):** `aq_usd_high_news_2024_2026.csv` ({len(news_ts):,} events, `{n_min}..{n_max}`)")
    lines.append("- **Pass Gate (All 4 Required):** `H1 PF >= 1.15`, `H2 PF >= 1.15`, `PF ex-Top2 >= 1.10`, `Max Equity DD <= 25%`")
    lines.append("")

    lines.append("## 1. Core Performance & Pass-Gate Table (News=ON, Exact Real Bid/Ask + Delay)")
    lines.append("")
    lines.append("| Strategy / Delay | Baskets (/mo) | WR% | Spread/AvgWin | Net USD | PF | PF ex-Top1 | PF ex-Top2 | H1 PF (n) | H2 PF (n) | BUY PF (n) | SELL PF (n) | Verdict |")
    lines.append("| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | :---: |")
    for r in runs:
        lines.append(
            f"| {r['label']} | {r['baskets']} ({r['baskets_per_month']:.1f}) | {r['wr_pct']:.1f}% | "
            f"{r['spread_vs_avgwin_pct']:.1f}% (${r['avg_spread']:.2f}) | {r['net_usd']:+.2f} | "
            f"{r['pf']:.2f} | {r['pf_ex1']:.2f} | {r['pf_ex2']:.2f} | "
            f"{r['h1_pf']:.2f} ({r['h1_n']}) | {r['h2_pf']:.2f} ({r['h2_n']}) | "
            f"{r['buy_pf']:.2f} ({r['buy_n']}) | {r['sell_pf']:.2f} ({r['sell_n']}) | **{r['verdict']}** |"
        )

    lines.append("")
    lines.append("## 2. True Tick-by-Tick Floating Equity Drawdown & Hard SL Slippage Blow-Through")
    lines.append("")
    lines.append("| Strategy / Delay | Max Eq DD ($) | DD% on $200 | DD% on $500 | DD% on $1,000 | SL Hits | Avg SL Loss | Avg/Max SL Overshoot | Worst Loss (Actual) | Delay Slip Total |")
    lines.append("| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: |")
    for r in runs:
        dd200 = f"{r['dd_pct'][200.0]:.1f}%" + (" [BLOWN]" if r["blown"][200.0] else "")
        dd500 = f"{r['dd_pct'][500.0]:.1f}%" + (" [BLOWN]" if r["blown"][500.0] else "")
        dd1k = f"{r['dd_pct'][1000.0]:.1f}%" + (" [BLOWN]" if r["blown"][1000.0] else "")
        lines.append(
            f"| {r['label']} | ${r['dd_usd'][1000.0]:.2f} | {dd200} | {dd500} | {dd1k} | "
            f"{r['sl_hits']} | ${r['avg_sl_loss']:.2f} | +${r['avg_sl_overshoot']:.2f} / +${r['max_sl_overshoot']:.2f} | "
            f"${r['worst_loss']:.2f} | ${r['tot_delay_slip']:+.2f} |"
        )

    lines.append("")
    lines.append("## 3. Mode 2 Head-to-Head: `5 x 0.01` Sequential Burst vs `1 x 0.05` Single Order")
    lines.append("")
    lines.append("| Delay | Comparison | Net USD | Diff (Burst - Single) | Total Spread | Delay Slip Cost | Worst Loss | PF |")
    lines.append("| --- | --- | ---: | ---: | ---: | ---: | ---: | ---: |")
    for idx_b, idx_s, d_lbl in [(2, 4, "100ms"), (3, 5, "250ms")]:
        rb, rs = runs[idx_b], runs[idx_s]
        diff_net = rb["net_usd"] - rs["net_usd"]
        lines.append(
            f"| {d_lbl} | Burst `5 x 0.01` | {rb['net_usd']:+.2f} | {diff_net:+.2f} | ${rb['tot_spread']:.2f} | ${rb['tot_delay_slip']:+.2f} | ${rb['worst_loss']:.2f} | {rb['pf']:.2f} |"
        )
        lines.append(
            f"| {d_lbl} | Single `1 x 0.05` | {rs['net_usd']:+.2f} | — | ${rs['tot_spread']:.2f} | ${rs['tot_delay_slip']:+.2f} | ${rs['worst_loss']:.2f} | {rs['pf']:.2f} |"
        )

    lines.append("")
    lines.append("## 4. Diagnostics: Martingale Level Distribution, Worst SL Anatomy & News=OFF Check")
    lines.append("")
    for r in runs[:4]:
        wr_rec: BasketRecord | None = r["worst_rec"]
        w_dt = datetime.fromtimestamp(wr_rec.exit_ts, tz=timezone.utc).strftime("%Y-%m-%d %H:%M UTC") if wr_rec else "N/A"
        w_lvl = wr_rec.levels if wr_rec else 0
        w_lots = wr_rec.total_lots if wr_rec else 0.0
        w_nom = wr_rec.nominal_sl if wr_rec else 0.0
        w_sp = wr_rec.exit_spread_usd if wr_rec else 0.0
        lines.append(
            f"- **{r['label']}:** Level exits `{r['lvl_counts']}` | Worst Loss `${r['worst_loss']:.2f}` "
            f"(nominal SL `-${w_nom:.2f}`, overshoot `+${(-r['worst_loss']) - w_nom:.2f}`, exit spread `${w_sp:.3f}`) "
            f"on `{w_dt}` at Level/Orders `{w_lvl}` (`{w_lots:.2f} lot`), intra-tick worst float `${wr_rec.min_floating_pnl:.2f}`."
        )

    lines.append("")
    lines.append("### Sensitivity Check (News=OFF @100ms — matching MT5 Strategy Tester without Calendar API)")
    lines.append("")
    lines.append("| Strategy (News=OFF @100ms) | Baskets (/mo) | WR% | Net USD | PF | PF ex-Top2 | H1 PF | H2 PF | Max Eq DD ($) | DD% ($200/$500/$1k) | Worst Loss | Verdict |")
    lines.append("| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | :---: |")
    for r in (s_m1_non, s_m2_non):
        dd_str = f"{r['dd_pct'][200.0]:.0f}% / {r['dd_pct'][500.0]:.0f}% / {r['dd_pct'][1000.0]:.0f}%"
        lines.append(
            f"| {r['label']} | {r['baskets']} ({r['baskets_per_month']:.1f}) | {r['wr_pct']:.1f}% | {r['net_usd']:+.2f} | "
            f"{r['pf']:.2f} | {r['pf_ex2']:.2f} | {r['h1_pf']:.2f} | {r['h2_pf']:.2f} | "
            f"${r['dd_usd'][1000.0]:.2f} | {dd_str} | ${r['worst_loss']:.2f} | **{r['verdict']}** |"
        )

    report_text = "\n".join(lines) + "\n"
    REPORT_PATH.parent.mkdir(parents=True, exist_ok=True)
    REPORT_PATH.write_text(report_text, encoding="utf-8")
    print(report_text)
    print(f"Saved report -> {REPORT_PATH}")


if __name__ == "__main__":
    main()
