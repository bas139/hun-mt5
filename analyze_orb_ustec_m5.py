"""USTECc M5 Opening Range Breakout (ORB) Baseline — Real-Tick Evaluation (Magic 202661).

Locked Baseline Specification (Zero Parameter Tuning, Non-Martingale, 1 trade/day max):
  - Timeframe: M5 strictly causal (`bar1` closed -> send order on `bar0` open + delay_ms)
  - Timezone: America/New_York (automatic US EST/EDT DST handling)
  - Test Window: 2025.12.01-2026.12.29 (13 months, 2025-11 warmup)
  - Opening Range (OR): 09:30-10:00 ET (first 30 min = 6 M5 bars)
  - Entry Window: 10:00-12:00 ET (`bar1` open in [10:00, 11:55] ET -> `bar0` in [10:05, 12:00] ET)
      * bar1.close > OR_High -> BUY
      * bar1.close < OR_Low  -> SELL
  - Quality Filters:
      * 0.5 * H1_ATR(14) <= OR_W <= 2.0 * H1_ATR(14)  (strictly causal closed H1 bar)
      * Spread <= 10% of SL distance at bar0 open
  - Stop Loss (SL): Opposite edge of OR (`OR_Low` for BUY, `OR_High` for SELL)
  - Two Exits compared:
      * O1: Fixed RR = 2.0:1 (tick-by-tick SL/TP scan, conservative SL-first)
      * O2: Uncapped Trail 2.5 * M15_ATR(14) after +1.0R peak (no TP)
  - Force Flat: 15:45 ET every day (or last tick before 15:45 ET on US half-days; zero overnight)
  - Run Params: Deposit 10,000 USC, Risk 0.50%, Delay 100 ms & 250 ms
  - Live Account Specs (`#443101362` USTECc):
      Digits=2, Point=0.01, Contract=0.01, TickSize=0.01, TickValue=0.01 USC (1.0 USC/pt/lot),
      MinLot=0.05, LotStep=0.01, MaxLot=500.0, StopsLevel=0

Strict 4-Gate Pass Criteria (after real spread, BOTH 100ms & 250ms):
  H1 PF >= 1.15 AND H2 PF >= 1.15 AND PF ex-Top2 >= 1.10 AND Max Equity DD <= 25.0%
"""

from __future__ import annotations

import argparse
from dataclasses import dataclass
from datetime import datetime, timezone
from pathlib import Path
from typing import Any
from zoneinfo import ZoneInfo

import numpy as np
import pandas as pd

from src.backtest.core_strategies import (
    CoreTrade,
    prepare_m15_market_arrays,
    run_s2_session_orb,
)
from src.ml.indicators import mt5_atr, mt5_ema

NY_TZ = ZoneInfo("America/New_York")
USTEC_TICKS_DIR = Path(r"C:\Users\Admin\AppData\Roaming\MetaQuotes\Terminal\Common\Files\aq_ticks_ustec")
XAU_TICKS_DIR = Path(r"C:\Users\Admin\AppData\Roaming\MetaQuotes\Terminal\Common\Files\aq_ticks")
TICK_DTYPE = np.dtype([("time_msc", "<i8"), ("bid", "<f8"), ("ask", "<f8")])

# Account & Run Constants
CENT_REF_EQUITY = 1031.86
DEPOSIT_USC = 10000.0
RISK_PCT = 0.50
MAX_RISK_OVERSHOOT = 1.25

# Verified Live MT5 Specs for USTECc (#443101362, Exness-MT5Real44, Standard Cent USC)
DIGITS = 2
POINT = 0.01
MIN_LOT = 0.05
LOT_STEP = 0.01
MAX_LOT = 500.0
MONEY_PER_PT_PER_LOT = 1.0  # order_calc_profit(BUY, 'USTECc', 1.0, px, px+1.0) == 1.0 USC

TEST_START_TS = int(datetime(2025, 12, 1, 0, 0, tzinfo=timezone.utc).timestamp())
HALF_SPLIT_TS = int(datetime(2026, 6, 16, 0, 0, tzinfo=timezone.utc).timestamp())
TEST_END_EXCL_TS = int(datetime(2026, 12, 30, 0, 0, tzinfo=timezone.utc).timestamp())
MONTHS_TOTAL = 13.0
MONTHS_HALF = 6.5


@dataclass
class SimTrade:
    tag: str
    delay_ms: int
    ny_date: str
    is_dst: bool
    entry_time_msc: int
    exit_time_msc: int
    direction: int
    lot: float
    entry_fill_px: float
    exit_fill_px: float
    or_width_pts: float
    h1_atr_pts: float
    entry_spread_pts: float
    latency_slip_pts: float
    sl_dist_pts: float
    sl_risk_usc_minlot: float  # Exact risk in USC at USTECc MinLot = 0.05
    spread_cost_usc: float
    pnl_usc: float
    r_mult: float
    exit_reason: str
    equity_after: float
    min_floating_eq: float
    trail_moves: int
    body_ratio: float
    h1_struct: str     # "HH/HL", "LH/LL", "Sideways" (strictly causal closed H1 swings L=2,R=2)
    m15_struct: str    # "HH/HL", "LH/LL", "Sideways" (strictly causal closed M15 swings L=2,R=2)
    h1_slope3: float   # (EMA50[1] - EMA50[4]) / H1_ATR14[1] on closed H1 bars


class TickStore:
    """Zero-copy read-only memmap store over monthly Exness .bin tick files."""

    def __init__(self, ticks_dir: Path) -> None:
        manifest = ticks_dir / "manifest.txt"
        if not manifest.exists():
            raise FileNotFoundError(f"manifest.txt not found in {ticks_dir}")
        self.mmaps: list[np.memmap] = []
        self.t_min: list[int] = []
        self.t_max: list[int] = []
        self.file_names: list[str] = []
        self.total_ticks: int = 0
        for line in manifest.read_text(encoding="utf-8").splitlines():
            fn = line.strip()
            if not fn:
                continue
            p = ticks_dir / fn
            if not p.exists():
                continue
            mm = np.memmap(p, dtype=TICK_DTYPE, mode="r")
            if len(mm) == 0:
                continue
            self.mmaps.append(mm)
            self.t_min.append(int(mm["time_msc"][0]))
            self.t_max.append(int(mm["time_msc"][-1]))
            self.file_names.append(fn)
            self.total_ticks += len(mm)
        if not self.mmaps:
            raise RuntimeError(f"No non-empty tick files in {ticks_dir}")

    def close(self) -> None:
        self.mmaps.clear()

    def _find_file(self, t_msc: int, hint: int = 0) -> int:
        n = len(self.mmaps)
        if 0 <= hint < n and self.t_min[hint] <= t_msc <= self.t_max[hint]:
            return hint
        if 0 <= hint + 1 < n and self.t_min[hint + 1] <= t_msc <= self.t_max[hint + 1]:
            return hint + 1
        for fi in range(n):
            if t_msc <= self.t_max[fi]:
                return fi
        return n - 1

    def quote_at_or_before(self, t_msc: int, hint: int = 0) -> tuple[int, int, int, float, float]:
        fi = self._find_file(t_msc, hint)
        mm = self.mmaps[fi]
        if t_msc < self.t_min[fi] and fi > 0:
            fi -= 1
            mm = self.mmaps[fi]
            idx = len(mm) - 1
        else:
            idx = int(np.searchsorted(mm["time_msc"], t_msc, side="right")) - 1
            if idx < 0:
                if fi > 0:
                    fi -= 1
                    mm = self.mmaps[fi]
                    idx = len(mm) - 1
                else:
                    idx = 0
        rec = mm[idx]
        return fi, idx, int(rec["time_msc"]), float(rec["bid"]), float(rec["ask"])

    def scan_sl_tp_and_min_eq(
        self,
        *,
        start_fi: int,
        start_idx: int,
        end_t_msc_excl: int,
        direction: int,
        fill_px: float,
        lot: float,
        cur_sl: float,
        tp_px: float | None,
        balance: float,
    ) -> tuple[str | None, int, float, float]:
        """Scan real ticks in [start, end_t_msc_excl) for SL/TP hits & exact min floating equity."""
        min_eq = float("inf")
        fi = start_fi
        idx0 = start_idx

        while fi < len(self.mmaps):
            mm = self.mmaps[fi]
            if self.t_min[fi] >= end_t_msc_excl:
                break
            end_idx = int(np.searchsorted(mm["time_msc"], end_t_msc_excl, side="left"))
            if end_idx <= idx0:
                fi += 1
                idx0 = 0
                continue

            slc = mm[idx0:end_idx]
            mtm = slc["bid"] if direction > 0 else slc["ask"]

            if direction > 0:
                sl_hits = np.flatnonzero(mtm <= cur_sl)
                tp_hits = np.flatnonzero(mtm >= tp_px) if tp_px is not None else np.empty(0, dtype=np.int64)
            else:
                sl_hits = np.flatnonzero(mtm >= cur_sl)
                tp_hits = np.flatnonzero(mtm <= tp_px) if tp_px is not None else np.empty(0, dtype=np.int64)

            k_sl = int(sl_hits[0]) if len(sl_hits) > 0 else -1
            k_tp = int(tp_hits[0]) if len(tp_hits) > 0 else -1

            if k_sl != -1 or k_tp != -1:
                # Conservative ordering if both hit on the exact same tick: SL wins
                if k_sl != -1 and (k_tp == -1 or k_sl <= k_tp):
                    k = k_sl
                    reason = "SL"
                else:
                    k = k_tp
                    reason = "TP"
                hit_px = float(mtm[k])
                sub = mtm[: k + 1]
                worst_px = float(np.min(sub)) if direction > 0 else float(np.max(sub))
                eq_w = balance + direction * (worst_px - fill_px) * lot * MONEY_PER_PT_PER_LOT
                eq_h = balance + direction * (hit_px - fill_px) * lot * MONEY_PER_PT_PER_LOT
                min_eq = min(min_eq, eq_w, eq_h)
                return reason, int(slc["time_msc"][k]), hit_px, min_eq

            worst_px = float(np.min(mtm)) if direction > 0 else float(np.max(mtm))
            eq_w = balance + direction * (worst_px - fill_px) * lot * MONEY_PER_PT_PER_LOT
            min_eq = min(min_eq, eq_w)
            fi += 1
            idx0 = 0

        return None, 0, 0.0, min_eq


def build_ohlc(store: TickStore, bar_seconds: int, track_first_tick: bool = False) -> dict[str, np.ndarray]:
    """Build Bid OHLC bars from memmapped real ticks with optional first-tick pointer."""
    chunks: list[dict[str, np.ndarray]] = []
    for fi, mm in enumerate(store.mmaps):
        t_sec = mm["time_msc"] // 1000
        bar_t = (t_sec // bar_seconds) * bar_seconds
        chg = np.nonzero(np.diff(bar_t))[0] + 1
        starts = np.concatenate(([0], chg))
        ends = np.concatenate((chg, [len(mm)]))
        bid = mm["bid"]
        row: dict[str, np.ndarray] = {
            "time": bar_t[starts].astype(np.int64),
            "open": bid[starts].astype(np.float64),
            "high": np.maximum.reduceat(bid, starts).astype(np.float64),
            "low": np.minimum.reduceat(bid, starts).astype(np.float64),
            "close": bid[ends - 1].astype(np.float64),
        }
        if track_first_tick:
            row["first_fi"] = np.full(len(starts), fi, dtype=np.int32)
            row["first_idx"] = starts.astype(np.int64)
            row["first_msc"] = mm["time_msc"][starts].astype(np.int64)
        chunks.append(row)

    keys = list(chunks[0].keys())
    cat = {k: np.concatenate([c[k] for c in chunks]) for k in keys}
    t = cat["time"]
    if len(t) <= 1 or np.all(np.diff(t) > 0):
        return cat

    out: dict[str, list[Any]] = {k: [] for k in keys}
    for i in range(len(t)):
        ti = int(t[i])
        if out["time"] and ti == out["time"][-1]:
            if cat["high"][i] > out["high"][-1]:
                out["high"][-1] = float(cat["high"][i])
            if cat["low"][i] < out["low"][-1]:
                out["low"][-1] = float(cat["low"][i])
            out["close"][-1] = float(cat["close"][i])
        else:
            for k in keys:
                out[k].append(cat[k][i])
    return {k: np.asarray(v, dtype=cat[k].dtype) for k, v in out.items()}


def audit_us_open_spread(store: TickStore) -> dict[str, float]:
    """Measure real-tick spread during 09:30-10:30 ET across the full 13-month test window."""
    samples: list[np.ndarray] = []
    # Precompute UTC intervals for 09:30-10:30 ET for every calendar day in 2025-12-01..2026-12-29
    cur = datetime(2025, 12, 1, 9, 30, tzinfo=NY_TZ)
    end_d = datetime(2026, 12, 30, 0, 0, tzinfo=NY_TZ)
    windows: list[tuple[int, int]] = []
    while cur < end_d:
        if cur.weekday() < 5:
            t0 = int(cur.timestamp()) * 1000
            t1 = t0 + 3600 * 1000
            windows.append((t0, t1))
        cur = datetime.fromordinal(cur.date().toordinal() + 1).replace(hour=9, minute=30, tzinfo=NY_TZ)

    for mm in store.mmaps:
        t_arr = mm["time_msc"]
        t_lo = int(t_arr[0])
        t_hi = int(t_arr[-1])
        for w0, w1 in windows:
            if w1 < t_lo or w0 > t_hi:
                continue
            i0 = int(np.searchsorted(t_arr, w0, side="left"))
            i1 = int(np.searchsorted(t_arr, w1, side="left"))
            if i1 > i0:
                sp = mm["ask"][i0:i1] - mm["bid"][i0:i1]
                # Subsample by 10 to keep memory tiny while preserving >2M exact samples
                samples.append(sp[::10])

    all_sp = np.concatenate(samples) if samples else np.array([0.0])
    return {
        "n_samples": float(len(all_sp)),
        "min": float(np.min(all_sp)),
        "p50": float(np.median(all_sp)),
        "mean": float(np.mean(all_sp)),
        "p90": float(np.percentile(all_sp, 90)),
        "p99": float(np.percentile(all_sp, 99)),
        "max": float(np.max(all_sp)),
    }


STRUCT_LABELS = {1: "HH/HL", -1: "LH/LL", 0: "Sideways"}


def classify_causal_swing_structure(
    highs: np.ndarray,
    lows: np.ndarray,
    left: int = 2,
    right: int = 2,
) -> np.ndarray:
    """Strictly causal market structure classifier using confirmed closed swings (L/R bars).

    At closed bar index `c`, the newest pivot that can possibly be confirmed is `p = c - right`
    using bars `[p - left .. p + right]` (all <= c -> ZERO lookahead).
      - HH/HL (+1): last confirmed swing high > prior swing high AND last swing low > prior swing low
      - LH/LL (-1): last confirmed swing high < prior swing high AND last swing low < prior swing low
      - Sideways (0): mixed (HH/LL, LH/HL, equal, or <2 confirmed swings)
    """
    m = len(highs)
    out = np.zeros(m, dtype=np.int8)
    prev_sh = np.nan
    last_sh = np.nan
    prev_sl = np.nan
    last_sl = np.nan

    for c in range(left + right, m):
        p = c - right
        # Confirmed Swing High at p (strictly above all `right` closed bars after p)
        ph = float(highs[p])
        if ph >= float(np.max(highs[p - left : p])) and ph > float(np.max(highs[p + 1 : p + right + 1])):
            prev_sh = last_sh
            last_sh = ph
        # Confirmed Swing Low at p (strictly below all `right` closed bars after p)
        pl = float(lows[p])
        if pl <= float(np.min(lows[p - left : p])) and pl < float(np.min(lows[p + 1 : p + right + 1])):
            prev_sl = last_sl
            last_sl = pl

        if np.isfinite(prev_sh) and np.isfinite(last_sh) and np.isfinite(prev_sl) and np.isfinite(last_sl):
            if last_sh > prev_sh and last_sl > prev_sl:
                out[c] = 1
            elif last_sh < prev_sh and last_sl < prev_sl:
                out[c] = -1
            else:
                out[c] = 0
    return out


def prepare_m5_orb_arrays(
    m5: dict[str, np.ndarray],
    m15: dict[str, np.ndarray],
    h1: dict[str, np.ndarray],
) -> dict[str, Any]:
    """Attach strictly causal closed H1/M15 indicators (shift 1), swing structure, and NY DST metadata."""
    times = m5["time"]
    n = len(times)

    m15_atr_raw = mt5_atr(m15["high"], m15["low"], m15["close"], 14)
    m15_struct_raw = classify_causal_swing_structure(m15["high"], m15["low"], left=2, right=2)

    h1_close_raw = h1["close"]
    h1_atr_raw = mt5_atr(h1["high"], h1["low"], h1_close_raw, 14)
    h1_ema50_raw = mt5_ema(h1_close_raw, 50)
    h1_struct_raw = classify_causal_swing_structure(h1["high"], h1["low"], left=2, right=2)

    # H1 Slope_3 = (EMA50[1] - EMA50[4]) / H1_ATR14[1] on strictly closed H1 bars
    h1_slope3_raw = np.full(len(h1_close_raw), np.nan, dtype=np.float64)
    for k in range(53, len(h1_close_raw)):
        a_k = float(h1_atr_raw[k])
        e1 = float(h1_ema50_raw[k])
        e4 = float(h1_ema50_raw[k - 3])
        if np.isfinite(a_k) and a_k > 0.0 and np.isfinite(e1) and np.isfinite(e4):
            h1_slope3_raw[k] = (e1 - e4) / a_k

    # Strictly causal closed M15 bar (`shift 1`) at M5 bar1 close (times + 300):
    # M15 bar closes at m15_time + 900 <= m5_time + 300
    idx_m15 = np.searchsorted(m15["time"] + 900, times + 300, side="right") - 1
    m15_atr = np.full(n, np.nan, dtype=np.float64)
    m15_struct = np.zeros(n, dtype=np.int8)
    v15 = idx_m15 >= 15
    assert bool(np.all(m15["time"][idx_m15[v15]] + 900 <= times[v15] + 300)), "M15 lookahead violation!"
    m15_atr[v15] = m15_atr_raw[idx_m15[v15]]
    m15_struct[v15] = m15_struct_raw[idx_m15[v15]]

    # Strictly causal closed H1 bar (`shift 1`) at M5 bar1 close (times + 300):
    # H1 bar closes at h1_time + 3600 <= m5_time + 300
    idx_h1 = np.searchsorted(h1["time"] + 3600, times + 300, side="right") - 1
    h1_atr = np.full(n, np.nan, dtype=np.float64)
    h1_close = np.full(n, np.nan, dtype=np.float64)
    h1_ema50 = np.full(n, np.nan, dtype=np.float64)
    h1_slope3 = np.full(n, np.nan, dtype=np.float64)
    h1_struct = np.zeros(n, dtype=np.int8)
    vh1 = idx_h1 >= 15
    assert bool(np.all(h1["time"][idx_h1[vh1]] + 3600 <= times[vh1] + 300)), "H1 lookahead violation!"
    vi_h1 = idx_h1[vh1]
    h1_atr[vh1] = h1_atr_raw[vi_h1]
    h1_close[vh1] = h1_close_raw[vi_h1]
    h1_ema50[vh1] = h1_ema50_raw[vi_h1]
    h1_slope3[vh1] = h1_slope3_raw[vi_h1]
    h1_struct[vh1] = h1_struct_raw[vi_h1]

    # Breakout bar BodyRatio = |close - open| / (high - low)
    rng = m5["high"] - m5["low"]
    body_ratio = np.where(rng > 1e-9, np.abs(m5["close"] - m5["open"]) / np.maximum(rng, 1e-9), 0.0)

    # America/New_York local timestamps with exact US DST handling
    ny_ord = np.empty(n, dtype=np.int32)
    ny_hour = np.empty(n, dtype=np.int32)
    ny_min = np.empty(n, dtype=np.int32)
    ny_dst = np.empty(n, dtype=np.bool_)
    ny_date_str: dict[int, str] = {}
    ny_flat_msc: dict[int, int] = {}

    for i in range(n):
        dt_ny = datetime.fromtimestamp(int(times[i]), tz=timezone.utc).astimezone(NY_TZ)
        o = dt_ny.date().toordinal()
        ny_ord[i] = o
        ny_hour[i] = dt_ny.hour
        ny_min[i] = dt_ny.minute
        dst_td = dt_ny.dst()
        ny_dst[i] = bool(dst_td is not None and dst_td.total_seconds() > 0)
        if o not in ny_date_str:
            ny_date_str[o] = dt_ny.strftime("%Y-%m-%d")
            flat_dt = datetime(dt_ny.year, dt_ny.month, dt_ny.day, 15, 45, 0, tzinfo=NY_TZ)
            ny_flat_msc[o] = int(flat_dt.timestamp()) * 1000

    # Precompute Opening Range (09:30-10:00 ET = 6 M5 bars: 09:30, 09:35, 09:40, 09:45, 09:50, 09:55 ET)
    # Strictly causal: only used for bar1 with ny_hour >= 10 (after 09:55 bar closes at 10:00 ET)
    day_or: dict[int, tuple[float, float, int]] = {}
    for i in range(n):
        if ny_hour[i] == 9 and ny_min[i] >= 30:
            o = int(ny_ord[i])
            hi = float(m5["high"][i])
            lo = float(m5["low"][i])
            if o not in day_or:
                day_or[o] = (hi, lo, 1)
            else:
                oh, ol, cnt = day_or[o]
                day_or[o] = (max(oh, hi), min(ol, lo), cnt + 1)

    return {
        "time": times,
        "open": m5["open"],
        "high": m5["high"],
        "low": m5["low"],
        "close": m5["close"],
        "body_ratio": body_ratio,
        "first_fi": m5["first_fi"],
        "first_idx": m5["first_idx"],
        "first_msc": m5["first_msc"],
        "m15_atr14": m15_atr,
        "m15_struct": m15_struct,
        "h1_atr14": h1_atr,
        "h1_close": h1_close,
        "h1_ema50": h1_ema50,
        "h1_slope3": h1_slope3,
        "h1_struct": h1_struct,
        "ny_ord": ny_ord,
        "ny_hour": ny_hour,
        "ny_min": ny_min,
        "ny_dst": ny_dst,
        "ny_date_str": ny_date_str,
        "ny_flat_msc": ny_flat_msc,
        "day_or": day_or,
    }


def compute_safe_lot(equity: float, sl_dist_pts: float) -> float:
    if equity <= 0.0 or sl_dist_pts <= 0.0:
        return 0.0
    risk_money = equity * (RISK_PCT / 100.0)
    loss_per_lot = sl_dist_pts * MONEY_PER_PT_PER_LOT
    if loss_per_lot <= 0.0:
        return 0.0
    lot = np.floor((risk_money / loss_per_lot) / LOT_STEP) * LOT_STEP
    lot = round(max(MIN_LOT, min(MAX_LOT, float(lot))), 2)
    actual_risk_pct = (lot * loss_per_lot / equity) * 100.0
    if MAX_RISK_OVERSHOOT > 0.0 and actual_risk_pct > RISK_PCT * MAX_RISK_OVERSHOOT:
        return 0.0
    return lot


def run_orb_ustec_m5(
    store: TickStore,
    arr: dict[str, Any],
    *,
    mode: str,  # "O1" (Fixed RR 2.0) or "O2" (Uncapped Trail 2.5 * M15_ATR14)
    delay_ms: int,
    use_trend_filter: bool = False,
    min_body_ratio: float = 0.0,
    trail_start_r: float = 1.0,
) -> tuple[list[SimTrade], dict[str, Any]]:
    times = arr["time"]
    highs = arr["high"]
    lows = arr["low"]
    closes = arr["close"]
    body_ratios = arr["body_ratio"]
    first_fi = arr["first_fi"]
    first_idx = arr["first_idx"]
    first_msc = arr["first_msc"]
    m15_atr = arr["m15_atr14"]
    m15_struct = arr["m15_struct"]
    h1_atr = arr["h1_atr14"]
    h1_close = arr["h1_close"]
    h1_ema50 = arr["h1_ema50"]
    h1_slope3 = arr["h1_slope3"]
    h1_struct = arr["h1_struct"]
    ny_ord = arr["ny_ord"]
    ny_hour = arr["ny_hour"]
    ny_min = arr["ny_min"]
    ny_dst = arr["ny_dst"]
    ny_date_str: dict[int, str] = arr["ny_date_str"]
    ny_flat_msc: dict[int, int] = arr["ny_flat_msc"]
    day_or: dict[int, tuple[float, float, int]] = arr["day_or"]
    n = len(times)

    prefix = "+Trend" if use_trend_filter else "Baseline"
    tag = (
        f"{prefix} O1 (RR 2.0:1)"
        if mode == "O1"
        else f"{prefix} O2 (Trail 2.5x M15 ATR)"
    )
    balance = DEPOSIT_USC
    peak_eq = balance
    max_eq_dd_usc = 0.0
    max_eq_dd_pct = 0.0

    pos_open = False
    pos_dir = 0
    pos_lot = 0.0
    pos_fill_px = 0.0
    pos_entry_msc = 0
    pos_ny_ord = 0
    pos_ny_date = ""
    pos_is_dst = False
    pos_flat_msc = 0
    pos_or_w = 0.0
    pos_h1_atr = 0.0
    pos_entry_spread = 0.0
    pos_latency_slip = 0.0
    pos_init_sl_dist = 0.0
    pos_cur_sl = 0.0
    pos_tp_px: float | None = None
    pos_peak_fav = 0.0
    pos_trail_moves = 0
    pos_min_eq = float("inf")
    pos_scan_fi = 0
    pos_scan_idx = 0
    pos_body_ratio = 0.0
    pos_h1_struct = "Sideways"
    pos_m15_struct = "Sideways"
    pos_h1_slope3 = 0.0

    traded_days: set[int] = set()
    trades: list[SimTrade] = []
    counters = {
        "days_with_or6": 0,
        "days_or_filtered_narrow": 0,
        "days_or_filtered_wide": 0,
        "trend_filter_reject": 0,
        "body_ratio_reject": 0,
        "spread_reject": 0,
        "invalid_stops_delay": 0,
        "risk_overshoot_reject": 0,
    }

    # Count OR quality filter stats over test window trading days
    seen_or_days: set[int] = set()

    def _rec_dd(eq_v: float) -> None:
        nonlocal peak_eq, max_eq_dd_usc, max_eq_dd_pct
        if eq_v > peak_eq:
            peak_eq = eq_v
        dd_u = peak_eq - eq_v
        if dd_u > max_eq_dd_usc:
            max_eq_dd_usc = dd_u
        if peak_eq > 0.0:
            dd_p = 100.0 * dd_u / peak_eq
            if dd_p > max_eq_dd_pct:
                max_eq_dd_pct = dd_p

    def _close(exit_msc: int, exit_px: float, reason: str, min_eq_seen: float) -> None:
        nonlocal balance, pos_open
        pnl = pos_dir * (exit_px - pos_fill_px) * pos_lot * MONEY_PER_PT_PER_LOT
        balance += pnl
        min_eq_final = min(min_eq_seen, balance)
        _rec_dd(min_eq_final)
        _rec_dd(balance)
        sp_cost = pos_entry_spread * pos_lot * MONEY_PER_PT_PER_LOT
        sl_risk_minlot = pos_init_sl_dist * MIN_LOT * MONEY_PER_PT_PER_LOT
        r_mult = (pos_dir * (exit_px - pos_fill_px)) / max(pos_init_sl_dist, 1e-9)
        trades.append(
            SimTrade(
                tag=tag,
                delay_ms=delay_ms,
                ny_date=pos_ny_date,
                is_dst=pos_is_dst,
                entry_time_msc=pos_entry_msc,
                exit_time_msc=exit_msc,
                direction=pos_dir,
                lot=pos_lot,
                entry_fill_px=pos_fill_px,
                exit_fill_px=exit_px,
                or_width_pts=pos_or_w,
                h1_atr_pts=pos_h1_atr,
                entry_spread_pts=pos_entry_spread,
                latency_slip_pts=pos_latency_slip,
                sl_dist_pts=pos_init_sl_dist,
                sl_risk_usc_minlot=sl_risk_minlot,
                spread_cost_usc=sp_cost,
                pnl_usc=pnl,
                r_mult=r_mult,
                exit_reason=reason,
                equity_after=balance,
                min_floating_eq=min_eq_final,
                trail_moves=pos_trail_moves,
                body_ratio=pos_body_ratio,
                h1_struct=pos_h1_struct,
                m15_struct=pos_m15_struct,
                h1_slope3=pos_h1_slope3,
            )
        )
        pos_open = False

    start_i = 20
    while start_i < n and times[start_i] < TEST_START_TS:
        start_i += 1

    for i in range(start_i, n):
        bar0_t = int(times[i])
        if bar0_t >= TEST_END_EXCL_TS:
            break
        bar0_msc = int(first_msc[i])
        fi0 = int(first_fi[i])
        idx0 = int(first_idx[i])
        b1 = i - 1

        # 1. Manage open position tick-by-tick up to bar0 open (or Force Flat 15:45 ET)
        if pos_open:
            scan_end = min(bar0_msc, pos_flat_msc)
            if scan_end > pos_entry_msc:
                hit_kind, hit_msc, hit_px, min_eq_slc = store.scan_sl_tp_and_min_eq(
                    start_fi=pos_scan_fi,
                    start_idx=pos_scan_idx,
                    end_t_msc_excl=scan_end,
                    direction=pos_dir,
                    fill_px=pos_fill_px,
                    lot=pos_lot,
                    cur_sl=pos_cur_sl,
                    tp_px=pos_tp_px,
                    balance=balance,
                )
                if min_eq_slc < pos_min_eq:
                    pos_min_eq = min_eq_slc
                    _rec_dd(pos_min_eq)
                if hit_kind is not None:
                    why = "TP" if hit_kind == "TP" else ("TRAIL_SL" if pos_trail_moves > 0 else "SL")
                    _close(hit_msc, hit_px, why, pos_min_eq)

            if pos_open:
                if bar0_msc >= pos_flat_msc or int(ny_ord[i]) != pos_ny_ord:
                    # Force Flat at 15:45:00 ET (+ delay_ms), or last tick before 15:45 ET on half-days
                    _, _, ex_msc, ex_bid, ex_ask = store.quote_at_or_before(pos_flat_msc + delay_ms, pos_scan_fi)
                    # Guard: if half-day closed before 15:45 ET, ex_msc is the last tick before close (same day)
                    if ex_msc > pos_flat_msc + delay_ms + 60_000:
                        _, _, ex_msc, ex_bid, ex_ask = store.quote_at_or_before(pos_flat_msc, pos_scan_fi)
                    ex_px = ex_bid if pos_dir > 0 else ex_ask
                    _close(max(pos_entry_msc, ex_msc), ex_px, "EOD_1545", pos_min_eq)
                else:
                    pos_scan_fi = fi0
                    pos_scan_idx = idx0
                    if mode == "O2":
                        # Causal OnNewBar Chandelier Trail using closed bar1 and strictly causal M15_ATR(14)
                        fav = (float(highs[b1]) - pos_fill_px) if pos_dir > 0 else (pos_fill_px - float(lows[b1]))
                        if fav > pos_peak_fav:
                            pos_peak_fav = fav
                        r_peak = pos_peak_fav / max(pos_init_sl_dist, 1e-9)
                        a15 = float(m15_atr[b1])
                        if r_peak >= trail_start_r - 1e-9 and np.isfinite(a15) and a15 > 0.0:
                            c1 = float(closes[b1])
                            cand = round((c1 - 2.5 * a15) if pos_dir > 0 else (c1 + 2.5 * a15), DIGITS)
                            _, _, _, q_bid, q_ask = store.quote_at_or_before(bar0_msc + delay_ms, fi0)
                            if pos_dir > 0:
                                if cand > pos_cur_sl + POINT and cand < c1 and (q_bid - cand) > POINT:
                                    pos_cur_sl = cand
                                    pos_trail_moves += 1
                            else:
                                if cand < pos_cur_sl - POINT and cand > c1 and (cand - q_ask) > POINT:
                                    pos_cur_sl = cand
                                    pos_trail_moves += 1

        if pos_open:
            continue

        # 2. Evaluate new ORB entry on closed bar1 (10:00-12:00 ET => bar1 open in 10:00..11:55 ET)
        d1 = int(ny_ord[b1])
        h1_ny = int(ny_hour[b1])
        if h1_ny < 10 or h1_ny >= 12:
            continue
        if d1 in traded_days or d1 not in day_or:
            continue
        # Ensure bar0 is on the same NY trading day and before 15:45 ET
        if int(ny_ord[i]) != d1 or bar0_msc >= ny_flat_msc[d1]:
            continue

        or_hi, or_lo, or_cnt = day_or[d1]
        if or_cnt < 6:
            continue
        or_w = or_hi - or_lo
        if or_w <= 0.0:
            continue

        ha = float(h1_atr[b1])
        if not (np.isfinite(ha) and ha > 0.0):
            continue

        if d1 not in seen_or_days:
            seen_or_days.add(d1)
            counters["days_with_or6"] += 1
            if or_w < 0.5 * ha:
                counters["days_or_filtered_narrow"] += 1
            elif or_w > 2.0 * ha:
                counters["days_or_filtered_wide"] += 1

        # Quality Filter 1: 0.5 <= OR_W / H1_ATR(14) <= 2.0
        if or_w < 0.5 * ha or or_w > 2.0 * ha:
            continue

        # Breakout check on closed bar1
        c1 = float(closes[b1])
        direction = 0
        if c1 > or_hi:
            direction = 1
        elif c1 < or_lo:
            direction = -1
        if direction == 0:
            continue

        # Optional Trend Filter (strictly closed H1 shift 1):
        # BUY: close_H1 > EMA50[1] and Slope_3 > 0; SELL: close_H1 < EMA50[1] and Slope_3 < 0
        hc1 = float(h1_close[b1])
        he50 = float(h1_ema50[b1])
        hsl3 = float(h1_slope3[b1])
        if use_trend_filter:
            if not (np.isfinite(hc1) and np.isfinite(he50) and np.isfinite(hsl3)):
                counters["trend_filter_reject"] += 1
                continue
            if direction > 0 and not (hc1 > he50 and hsl3 > 0.0):
                counters["trend_filter_reject"] += 1
                continue
            if direction < 0 and not (hc1 < he50 and hsl3 < 0.0):
                counters["trend_filter_reject"] += 1
                continue

        # Optional Breakout Candle BodyRatio filter on closed bar1
        br1 = float(body_ratios[b1])
        if min_body_ratio > 0.0 and br1 < min_body_ratio:
            counters["body_ratio_reject"] += 1
            continue

        # Quote at bar0 open
        rec0 = store.mmaps[fi0][idx0]
        bid0 = float(rec0["bid"])
        ask0 = float(rec0["ask"])
        spread0 = ask0 - bid0
        if bid0 <= 0.0 or ask0 <= 0.0 or spread0 < 0.0:
            continue

        entry_q0 = ask0 if direction > 0 else bid0
        sl_px = round(or_lo if direction > 0 else or_hi, DIGITS)
        sl_dist = (entry_q0 - sl_px) if direction > 0 else (sl_px - entry_q0)
        if sl_dist <= POINT:
            continue

        # Quality Filter 2: Spread <= 10% of SL distance
        if spread0 > 0.10 * sl_dist:
            counters["spread_reject"] += 1
            continue

        lot = compute_safe_lot(balance, sl_dist)
        if lot <= 0.0:
            counters["risk_overshoot_reject"] += 1
            continue

        tp_px = round(entry_q0 + direction * 2.0 * sl_dist, DIGITS) if mode == "O1" else None

        # Simulate execution after network/broker latency delay_ms
        fill_fi, fill_idx, _, fill_bid, fill_ask = store.quote_at_or_before(bar0_msc + delay_ms, fi0)
        fill_px = fill_ask if direction > 0 else fill_bid
        if (direction > 0 and sl_px >= fill_bid) or (direction < 0 and sl_px <= fill_ask):
            counters["invalid_stops_delay"] += 1
            continue
        if tp_px is not None:
            if (direction > 0 and tp_px <= fill_bid) or (direction < 0 and tp_px >= fill_ask):
                counters["invalid_stops_delay"] += 1
                continue

        traded_days.add(d1)
        pos_open = True
        pos_dir = direction
        pos_lot = lot
        pos_fill_px = fill_px
        pos_entry_msc = bar0_msc + delay_ms
        pos_ny_ord = d1
        pos_ny_date = ny_date_str[d1]
        pos_is_dst = bool(ny_dst[b1])
        pos_flat_msc = ny_flat_msc[d1]
        pos_or_w = or_w
        pos_h1_atr = ha
        pos_entry_spread = spread0
        pos_latency_slip = direction * (fill_px - entry_q0)
        pos_init_sl_dist = abs(fill_px - sl_px)
        pos_cur_sl = sl_px
        pos_tp_px = tp_px
        pos_peak_fav = 0.0
        pos_trail_moves = 0
        pos_body_ratio = float(body_ratios[b1])
        pos_h1_struct = STRUCT_LABELS[int(h1_struct[b1])]
        pos_m15_struct = STRUCT_LABELS[int(m15_struct[b1])]
        pos_h1_slope3 = hsl3 if np.isfinite(hsl3) else 0.0
        init_mtm = fill_bid if direction > 0 else fill_ask
        pos_min_eq = balance + direction * (init_mtm - fill_px) * lot * MONEY_PER_PT_PER_LOT
        _rec_dd(pos_min_eq)
        pos_scan_fi = fill_fi
        pos_scan_idx = fill_idx + 1

    if pos_open:
        _, _, ex_msc, ex_bid, ex_ask = store.quote_at_or_before(pos_flat_msc + delay_ms, pos_scan_fi)
        ex_px = ex_bid if pos_dir > 0 else ex_ask
        _close(max(pos_entry_msc, ex_msc), ex_px, "END_OF_TEST", pos_min_eq)

    return trades, {
        "final_balance": balance,
        "net_pnl_usc": balance - DEPOSIT_USC,
        "max_eq_dd_usc": max_eq_dd_usc,
        "max_eq_dd_pct": max_eq_dd_pct,
        **counters,
    }


def calc_pf(pnls: np.ndarray, drop_top: int = 0) -> float:
    wins = np.sort(pnls[pnls > 0.0])
    gross_loss = float(np.sum(np.abs(pnls[pnls <= 0.0])))
    keep = max(0, len(wins) - drop_top)
    gross_win = float(np.sum(wins[:keep])) if keep > 0 else 0.0
    if gross_loss <= 1e-9:
        return 99.99 if gross_win > 0 else 0.0
    return gross_win / gross_loss


def summarize_trades(
    trades: list[SimTrade],
    months: float,
    dd_override: tuple[float, float] | None = None,
) -> dict[str, Any]:
    n = len(trades)
    if n == 0:
        return {
            "trades": 0, "tr_mo": 0.0, "wr": 0.0, "net": 0.0,
            "pf": 0.0, "pf1": 0.0, "pf2": 0.0, "pf0": 0.0,
            "hold_avg_h": 0.0, "hold_med_h": 0.0, "sp_avgwin": 0.0, "sp_gw": 0.0,
            "dd_u": 0.0, "dd_p": 0.0,
            "sl_min": 0.0, "sl_p50": 0.0, "sl_p90": 0.0, "sl_max": 0.0,
            "risk_minlot_p50": 0.0, "risk_minlot_p90": 0.0, "risk_minlot_max": 0.0,
            "risk_minlot_gt25": 0, "risk_minlot_gt3125": 0,
            "buy_n": 0, "buy_pf": 0.0, "sell_n": 0, "sell_pf": 0.0,
            "exit_mix": "0/0/0%",
        }

    pnls = np.array([t.pnl_usc for t in trades], dtype=np.float64)
    holds_h = np.array([(t.exit_time_msc - t.entry_time_msc) / 3600000.0 for t in trades], dtype=np.float64)
    sp_c = np.array([t.spread_cost_usc for t in trades], dtype=np.float64)
    sls = np.array([t.sl_dist_pts for t in trades], dtype=np.float64)
    r_minlot = np.array([t.sl_risk_usc_minlot for t in trades], dtype=np.float64)

    w_mask = pnls > 0.0
    n_w = int(np.sum(w_mask))
    gw = float(np.sum(pnls[w_mask]))
    avg_w = (gw / n_w) if n_w > 0 else 0.0

    if dd_override is not None:
        dd_u, dd_p = dd_override
    else:
        eq = DEPOSIT_USC
        pk = eq
        dd_u = 0.0
        dd_p = 0.0
        for t in trades:
            pre_eq = t.equity_after - t.pnl_usc
            dip = max(0.0, pre_eq - t.min_floating_eq)
            worst_eq = eq - dip
            if worst_eq < pk:
                du = pk - worst_eq
                dd_u = max(dd_u, du)
                dd_p = max(dd_p, 100.0 * du / pk)
            eq += t.pnl_usc
            if eq > pk:
                pk = eq
            du = pk - eq
            dd_u = max(dd_u, du)
            dd_p = max(dd_p, 100.0 * du / pk)

    tp_c = sum(1 for t in trades if t.exit_reason == "TP")
    tr_c = sum(1 for t in trades if t.exit_reason == "TRAIL_SL")
    sl_c = sum(1 for t in trades if t.exit_reason == "SL")
    eod_c = sum(1 for t in trades if t.exit_reason in ("EOD_1545", "END_OF_TEST"))

    buy_p = np.array([t.pnl_usc for t in trades if t.direction > 0], dtype=np.float64)
    sell_p = np.array([t.pnl_usc for t in trades if t.direction < 0], dtype=np.float64)

    if tp_c > 0:
        exit_mix = f"{100*tp_c/n:.0f}% TP / {100*sl_c/n:.0f}% SL / {100*eod_c/n:.0f}% EOD"
    else:
        exit_mix = f"{100*tr_c/n:.0f}% Trail / {100*sl_c/n:.0f}% SL / {100*eod_c/n:.0f}% EOD"

    return {
        "trades": n,
        "tr_mo": n / max(months, 1e-6),
        "wr": 100.0 * n_w / n,
        "net": float(np.sum(pnls)),
        "pf": calc_pf(pnls, 0),
        "pf1": calc_pf(pnls, 1),
        "pf2": calc_pf(pnls, 2),
        "pf0": calc_pf(pnls + sp_c, 0),
        "hold_avg_h": float(np.mean(holds_h)),
        "hold_med_h": float(np.median(holds_h)),
        "sp_avgwin": (100.0 * float(np.mean(sp_c)) / avg_w) if avg_w > 1e-9 else 0.0,
        "sp_gw": (100.0 * float(np.sum(sp_c)) / gw) if gw > 1e-9 else 0.0,
        "dd_u": dd_u,
        "dd_p": dd_p,
        "sl_min": float(np.min(sls)),
        "sl_p50": float(np.median(sls)),
        "sl_p90": float(np.percentile(sls, 90)),
        "sl_max": float(np.max(sls)),
        "risk_minlot_p50": float(np.median(r_minlot)),
        "risk_minlot_p90": float(np.percentile(r_minlot, 90)),
        "risk_minlot_max": float(np.max(r_minlot)),
        "risk_minlot_gt25": int(np.sum(r_minlot > CENT_REF_EQUITY * 0.025)),
        "risk_minlot_gt3125": int(np.sum(r_minlot > CENT_REF_EQUITY * 0.025 * 1.25)),
        "buy_n": len(buy_p),
        "buy_pf": calc_pf(buy_p, 0) if len(buy_p) else 0.0,
        "sell_n": len(sell_p),
        "sell_pf": calc_pf(sell_p, 0) if len(sell_p) else 0.0,
        "exit_mix": exit_mix,
    }


def analyze_s2c2_overlap(cand_trades: list[SimTrade], s2_live: list[CoreTrade]) -> dict[str, Any]:
    if not cand_trades or not s2_live:
        return {
            "day_ov_cnt": 0, "day_ov_cand_pct": 0.0, "day_ov_s2_pct": 0.0,
            "time_ov_cnt": 0, "time_ov_pct": 0.0, "same_dir_cnt": 0, "same_dir_pct": 0.0,
            "max_comb_sl_usc": 0.0, "max_comb_sl_pct": 0.0,
            "daily_r_corr_all": 0.0, "daily_r_corr_ov": 0.0, "both_loss_days": 0,
        }

    cand_day_r: dict[int, float] = {}
    for t in cand_trades:
        d = int((t.entry_time_msc // 1000) // 86400)
        cand_day_r[d] = cand_day_r.get(d, 0.0) + t.r_mult

    s2_day_r: dict[int, float] = {}
    for c2 in s2_live:
        d = int(c2.entry_time // 86400)
        s2_day_r[d] = s2_day_r.get(d, 0.0) + c2.r_multiple

    ov_days = sorted(set(cand_day_r.keys()) & set(s2_day_r.keys()))
    both_loss_days = sum(1 for d in ov_days if cand_day_r[d] < 0.0 and s2_day_r[d] < 0.0)

    d_start = TEST_START_TS // 86400
    d_end = TEST_END_EXCL_TS // 86400
    all_days = [d for d in range(d_start, d_end) if datetime.fromtimestamp(d * 86400, tz=timezone.utc).weekday() < 5]
    vec_c = np.array([cand_day_r.get(d, 0.0) for d in all_days], dtype=np.float64)
    vec_s = np.array([s2_day_r.get(d, 0.0) for d in all_days], dtype=np.float64)
    corr_all = float(np.corrcoef(vec_c, vec_s)[0, 1]) if np.std(vec_c) > 1e-9 and np.std(vec_s) > 1e-9 else 0.0

    if len(ov_days) >= 3:
        vc_ov = np.array([cand_day_r[d] for d in ov_days], dtype=np.float64)
        vs_ov = np.array([s2_day_r[d] for d in ov_days], dtype=np.float64)
        corr_ov = float(np.corrcoef(vc_ov, vs_ov)[0, 1]) if np.std(vc_ov) > 1e-9 and np.std(vs_ov) > 1e-9 else 0.0
    else:
        corr_ov = 0.0

    time_ov_cnt = 0
    same_dir_cnt = 0
    comb_sl_usc: list[float] = []
    for t in cand_trades:
        t_in = t.entry_time_msc / 1000.0
        t_out = t.exit_time_msc / 1000.0
        hit_any = False
        hit_same = False
        for c2 in s2_live:
            if t_in <= c2.exit_time and t_out >= c2.entry_time:
                hit_any = True
                if t.direction == c2.direction:
                    hit_same = True
                # Both at MinLot: USTECc 0.05 lot + Gold S2c2 0.01 lot (1.0 USC/USD)
                comb_sl_usc.append(t.sl_risk_usc_minlot + c2.sl_dist * 1.0)
        if hit_any:
            time_ov_cnt += 1
        if hit_same:
            same_dir_cnt += 1

    max_comb = max(comb_sl_usc) if comb_sl_usc else 0.0
    return {
        "day_ov_cnt": len(ov_days),
        "day_ov_cand_pct": 100.0 * len(ov_days) / max(len(cand_day_r), 1),
        "day_ov_s2_pct": 100.0 * len(ov_days) / max(len(s2_day_r), 1),
        "time_ov_cnt": time_ov_cnt,
        "time_ov_pct": 100.0 * time_ov_cnt / len(cand_trades),
        "same_dir_cnt": same_dir_cnt,
        "same_dir_pct": 100.0 * same_dir_cnt / len(cand_trades),
        "max_comb_sl_usc": max_comb,
        "max_comb_sl_pct": 100.0 * max_comb / CENT_REF_EQUITY,
        "daily_r_corr_all": corr_all,
        "daily_r_corr_ov": corr_ov,
        "both_loss_days": both_loss_days,
    }


def _bucket_stats(sub: list[SimTrade]) -> str:
    if not sub:
        return "0 / - / - / 0"
    pnls = np.array([t.pnl_usc for t in sub], dtype=np.float64)
    wr = 100.0 * float(np.sum(pnls > 0.0)) / len(sub)
    pf = calc_pf(pnls, 0)
    net = float(np.sum(pnls))
    return f"{len(sub)} / {wr:.0f}% / {pf:.2f} / {net:+.0f}"


def _alignment_bucket(t: SimTrade, struct_val: str) -> str:
    if struct_val == "Sideways":
        return "Sideways"
    if (t.direction > 0 and struct_val == "HH/HL") or (t.direction < 0 and struct_val == "LH/LL"):
        return "With-Struct"
    return "Counter-Struct"


def build_report(
    results: list[tuple[str, int, list[SimTrade], dict[str, Any], dict[str, Any]]],
    ustec_ticks: int,
    xau_ticks: int,
    s2_live_cnt: int,
    us_spread: dict[str, float],
    arr_stats: dict[str, float],
) -> str:
    lines: list[str] = []
    now_str = datetime.now().strftime("%Y-%m-%d %H:%M")
    lines.append(f"# USTECc M5 ORB A/B Evaluation: Baseline vs +H1 Trend Filter ({now_str})")
    lines.append("")
    lines.append("## 0. Live MT5 Specs (`#443101362`), Real-Tick Dataset & Zero-Lookahead A/B Rules")
    lines.append("")
    lines.append("- **Live MT5 Symbol (`Exness-MT5Real44`, Standard Cent USC):** `USTECc` (`Cent\\Indices\\USTECc`, US Tech 100 Index, `trade_mode=4` FULL)")
    lines.append("  - `Digits=2`, `Point=0.01`, `ContractSize=0.01`, `TickSize=0.01`, `TickValue=0.01 USC` -> **`1.00 USC / index pt / 1.00 lot`**, **`0.05 USC / index pt / 0.05 MinLot`**")
    lines.append("  - `MinLot=0.05`, `LotStep=0.01`, `MaxLot=500.0`, `StopsLevel=0`, `SwapLong=-641.0 pts`, `SwapShort=0.0` (3-day rollover Fri; zero overnight swap due to Force Flat `15:45 ET`)")
    lines.append("  - Margin @ `25,000` (`1:500` leverage): `2.50 USC` per `0.05 MinLot` (`50.0 USC` per `1.00 lot`)")
    lines.append("  - Observed MT5 Active Hours (UTC): Sun `23:00–23:55`, Mon–Thu `00:00–21:55` & `23:00–23:55`, Fri `00:00–21:50` (daily maintenance break `22:00–23:00 UTC`)")
    lines.append(f"- **Real-Tick Dataset (`Common\\Files\\aq_ticks_ustec\\`):** `{ustec_ticks:,}` official Exness **`USTECm`** Real Ticks (`2025-11` warmup + `2025.12.01–2026.12.29`, 14 months).")
    lines.append("  - *Feed Parity Note:* Exness archive has `USTECc` from `2026-09` onward only (`2025-11..2026-08` = HTTP 404). Verified tick-for-tick on `2026-12` (`23.45M` ticks) that **`USTECm` and `USTECc` share the exact identical Standard bid/ask/spread feed** (`p50=0.90`, `mean=0.97`, `p90=1.12` index pts to `0.01` pt; whereas `USTEC` Pro is tighter at `0.63` pt and was NOT used).")
    lines.append(f"  - Measured 13-Month Real-Tick Spread (`09:30–10:30 ET`, US Open): `min={us_spread['min']:.2f}`, **`p50={us_spread['p50']:.2f}`**, `mean={us_spread['mean']:.2f}`, `p90={us_spread['p90']:.2f}`, `p99={us_spread['p99']:.2f}`, `max={us_spread['max']:.2f}` index pts.")
    lines.append(f"  - Market Scale (`2025.12–2026.12`): `OR(09:30–10:00 ET)` width median **`{arr_stats['or_p50']:.1f}` pts** (`p25={arr_stats['or_p25']:.1f}`, `p75={arr_stats['or_p75']:.1f}`, `p90={arr_stats['or_p90']:.1f}`), `H1_ATR(14)` @ 10:00 ET median **`{arr_stats['h1_atr_p50']:.1f}` pts**, `M15_ATR(14)` @ 10:00 ET median **`{arr_stats['m15_atr_p50']:.1f}` pts**.")
    lines.append("- **Strict Multi-Timeframe Zero-Lookahead Alignment (Asserted in Code):**")
    lines.append("  - Every H1 (`t_h1 + 3600 <= t_m5_bar1 + 300`) and M15 (`t_m15 + 900 <= t_m5_bar1 + 300`) value uses strictly closed `shift 1` bars only (never running `shift 0`).")
    lines.append("  - **A/B Comparison:** `Baseline` (no trend filter) vs **`+Trend`** (adds single closed-H1 condition: `BUY` requires `close_H1 > EMA50[1]` & `Slope_3 > 0`; `SELL` requires `close_H1 < EMA50[1]` & `Slope_3 < 0`, where `Slope_3 = (EMA50[1] - EMA50[4]) / H1_ATR14[1]`).")
    lines.append(f"- **Live Gold S2c2 Reference (`XAUUSDc_REAL`, read-only `{xau_ticks:,}` ticks):** `{s2_live_cnt}` trades passing real-equity SL cap (`<= 32.25 USD` @ `1,031.86 USC`).")
    lines.append("- **Strict 4-Gate Pass Criteria (after real spread):** **`H1 PF >= 1.15`** AND **`H2 PF >= 1.15`** AND **`PF ex-Top2 >= 1.10`** AND **`Max Equity DD <= 25.0%`**.")
    lines.append("")

    # Section 1: Master Scorecard
    lines.append("## 1. Master A/B Scorecard & 4-Gate Verdict (`2025.12.01–2026.12.29` | `10,000 USC`, Risk `0.50%`, Magic `202661`)")
    lines.append("")
    lines.append("| Variant, Exit & Delay | Trades (Tr/Mo) | WR % | Hold Avg / Med | Sp % AvgWin (GW) | **PF Full** | **PF ex1 / ex2** | PF (0-Sp) | **H1 PF** | **H2 PF** | Net (USC) | **Max Eq DD** | BUY / SELL PF | **Verdict** |")
    lines.append("| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | --- |")

    passed: list[str] = []
    for tag, d_ms, trs, meta, _ in results:
        st_f = summarize_trades(trs, MONTHS_TOTAL, dd_override=(meta["max_eq_dd_usc"], meta["max_eq_dd_pct"]))
        st_h1 = summarize_trades([t for t in trs if t.entry_time_msc < HALF_SPLIT_TS * 1000], MONTHS_HALF)
        st_h2 = summarize_trades([t for t in trs if t.entry_time_msc >= HALF_SPLIT_TS * 1000], MONTHS_HALF)

        ok_h1 = st_h1["pf"] >= 1.15
        ok_h2 = st_h2["pf"] >= 1.15
        ok_ex2 = st_f["pf2"] >= 1.10
        ok_dd = st_f["dd_p"] <= 25.0
        ok = ok_h1 and ok_h2 and ok_ex2 and ok_dd
        if ok:
            verdict = "**PASS (4/4)**"
            passed.append(f"{tag} ({d_ms}ms)")
        else:
            fails = []
            if not ok_h1:
                fails.append("H1<1.15")
            if not ok_h2:
                fails.append("H2<1.15")
            if not ok_ex2:
                fails.append("ex2<1.10")
            if not ok_dd:
                fails.append("DD>25%")
            verdict = "FAIL (" + ", ".join(fails) + ")"

        lines.append(
            f"| **{tag}** ({d_ms}ms) | {st_f['trades']} ({st_f['tr_mo']:.1f}) | {st_f['wr']:.1f}% | "
            f"{st_f['hold_avg_h']:.2f}h / {st_f['hold_med_h']:.2f}h | {st_f['sp_avgwin']:.2f}% ({st_f['sp_gw']:.1f}%) | "
            f"**{st_f['pf']:.3f}** | {st_f['pf1']:.3f} / **{st_f['pf2']:.3f}** | {st_f['pf0']:.3f} | "
            f"**{st_h1['pf']:.3f}** | **{st_h2['pf']:.3f}** | {st_f['net']:+.1f} | "
            f"**{st_f['dd_p']:.2f}%** ({st_f['dd_u']:.0f}) | {st_f['buy_pf']:.2f} / {st_f['sell_pf']:.2f} | {verdict} |"
        )

    lines.append("")
    lines.append(f"**Overall Gate Summary:** **{len(passed)}/{len(results)} PASSED**" + (f" -> {', '.join(passed)}" if passed else " — NONE met all 4 gates."))
    lines.append("")

    # Section 2: H1 vs H2 Breakdown
    lines.append("## 2. Detailed Half 1 (`2025.12.01–2026.06.15`) vs Half 2 (`2026.06.16–2026.12.29`)")
    lines.append("")
    lines.append("| Strategy & Delay | Half | Trades (Tr/Mo) | WR % | Hold Avg/Med | Sp % AvgWin | **PF** (ex1/ex2) | PF (0-Sp) | Net (USC) | Max Eq DD | BUY (n/PF) | SELL (n/PF) | Exit Mix |")
    lines.append("| --- | --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | --- |")
    for tag, d_ms, trs, _, _ in results:
        for h_lbl, sub in [
            ("H1 (Dec–Jun15)", [t for t in trs if t.entry_time_msc < HALF_SPLIT_TS * 1000]),
            ("H2 (Jun16–Dec29)", [t for t in trs if t.entry_time_msc >= HALF_SPLIT_TS * 1000]),
        ]:
            st = summarize_trades(sub, MONTHS_HALF)
            lines.append(
                f"| {tag} ({d_ms}ms) | {h_lbl} | {st['trades']} ({st['tr_mo']:.1f}) | {st['wr']:.1f}% | "
                f"{st['hold_avg_h']:.2f}h / {st['hold_med_h']:.2f}h | {st['sp_avgwin']:.2f}% | "
                f"**{st['pf']:.3f}** ({st['pf1']:.3f}/{st['pf2']:.3f}) | {st['pf0']:.3f} | "
                f"{st['net']:+.1f} | {st['dd_p']:.2f}% ({st['dd_u']:.0f}) | "
                f"{st['buy_n']}/{st['buy_pf']:.2f} | {st['sell_n']}/{st['sell_pf']:.2f} | {st['exit_mix']} |"
            )

    # Section 3: MinLot Risk vs 1,031.86 USC + Overlap & Daily R Correlation with S2c2 Live
    lines.append("")
    lines.append(f"## 3. Real `0.05 MinLot` Risk vs `1,031.86 USC` (~10.31 USD) & Overlap/Correlation with Live Gold S2c2 (`{s2_live_cnt}` Trades)")
    lines.append("")
    lines.append("| Strategy (`100ms`) | SL Min/p50/p90/Max (pts) | Risk @ `0.05 lot` (p50 / p90 / Max USC & %) | Trades >2.5% / >3.125% Eq | Same-Day w/ S2c2 | Time Overlap (Same-Dir) | Max Combined SL @MinLot (% of 1,031) | Both-Loss Days | Daily R Corr (All / OvDays) |")
    lines.append("| --- | --- | --- | ---: | ---: | ---: | ---: | ---: | ---: |")
    for tag, d_ms, trs, _, ov in results:
        if d_ms != 100:
            continue
        st = summarize_trades(trs, MONTHS_TOTAL)
        p50_p = 100.0 * st["risk_minlot_p50"] / CENT_REF_EQUITY
        p90_p = 100.0 * st["risk_minlot_p90"] / CENT_REF_EQUITY
        max_p = 100.0 * st["risk_minlot_max"] / CENT_REF_EQUITY
        lines.append(
            f"| **{tag}** | {st['sl_min']:.1f} / **{st['sl_p50']:.1f}** / {st['sl_p90']:.1f} / {st['sl_max']:.1f} | "
            f"**{st['risk_minlot_p50']:.2f}** ({p50_p:.2f}%) / {st['risk_minlot_p90']:.2f} ({p90_p:.2f}%) / {st['risk_minlot_max']:.2f} ({max_p:.2f}%) | "
            f"{st['risk_minlot_gt25']} / {st['risk_minlot_gt3125']} | "
            f"{ov['day_ov_cnt']}d ({ov['day_ov_cand_pct']:.1f}% / {ov['day_ov_s2_pct']:.1f}% S2) | "
            f"{ov['time_ov_cnt']} ({ov['time_ov_pct']:.1f}% / Same {ov['same_dir_pct']:.1f}%) | "
            f"**{ov['max_comb_sl_usc']:.1f} USC ({ov['max_comb_sl_pct']:.2f}%)** | "
            f"{ov['both_loss_days']}d | **{ov['daily_r_corr_all']:+.3f}** / {ov['daily_r_corr_ov']:+.3f} |"
        )

    # Section 4: Breakout Bar BodyRatio & Causal Market Structure Breakdown
    lines.append("")
    lines.append("## 4. Breakout Bar `BodyRatio` & Causal Market Structure Analysis (`100ms`, Closed Swings `L=2, R=2`)")
    lines.append("")
    lines.append("### 4.1 Breakout Bar `BodyRatio = |Close - Open| / (High - Low)` (Mean / Median)")
    lines.append("")
    lines.append("| Variant & Exit (`100ms`) | All Trades (Mean / Med) | Winners (Mean / Med) | Losers (Mean / Med) | `BodyRatio >= 0.60` (n / WR / PF / Net) | `BodyRatio < 0.60` (n / WR / PF / Net) |")
    lines.append("| --- | ---: | ---: | ---: | ---: | ---: |")
    for tag, d_ms, trs, _, _ in results:
        if d_ms != 100:
            continue
        br_all = np.array([t.body_ratio for t in trs], dtype=np.float64)
        br_win = np.array([t.body_ratio for t in trs if t.pnl_usc > 0.0], dtype=np.float64)
        br_los = np.array([t.body_ratio for t in trs if t.pnl_usc <= 0.0], dtype=np.float64)
        hi_br = [t for t in trs if t.body_ratio >= 0.60]
        lo_br = [t for t in trs if t.body_ratio < 0.60]
        lines.append(
            f"| **{tag}** | {np.mean(br_all):.3f} / {np.median(br_all):.3f} | "
            f"{np.mean(br_win):.3f} / {np.median(br_win):.3f} | "
            f"{np.mean(br_los):.3f} / {np.median(br_los):.3f} | "
            f"{_bucket_stats(hi_br)} | {_bucket_stats(lo_br)} |"
        )

    lines.append("")
    lines.append("### 4.2 Closed-Swing Market Structure Breakdown (`n / WR / PF / Net USC`)")
    lines.append("")
    lines.append("*Strictly causal pivot confirmation (`L=2, R=2`): pivot at `p` is used ONLY after bar `p+2` has closed before `bar0` open. Format per cell: `n / WR% / PF / Net USC`.*")
    lines.append("")
    lines.append("| Variant & Exit (`100ms`) | TF | `HH/HL` (Uptrend) | `LH/LL` (Downtrend) | `Sideways` (Mixed) | **With-Struct** | **Counter-Struct** | **Sideways** |")
    lines.append("| --- | :---: | ---: | ---: | ---: | ---: | ---: | ---: |")
    for tag, d_ms, trs, _, _ in results:
        if d_ms != 100:
            continue
        for tf_lbl, attr in [("H1 (L2/R2)", "h1_struct"), ("M15 (L2/R2)", "m15_struct")]:
            b_hh = [t for t in trs if getattr(t, attr) == "HH/HL"]
            b_ll = [t for t in trs if getattr(t, attr) == "LH/LL"]
            b_sw = [t for t in trs if getattr(t, attr) == "Sideways"]
            b_with = [t for t in trs if _alignment_bucket(t, getattr(t, attr)) == "With-Struct"]
            b_cntr = [t for t in trs if _alignment_bucket(t, getattr(t, attr)) == "Counter-Struct"]
            lines.append(
                f"| **{tag}** | {tf_lbl} | {_bucket_stats(b_hh)} | {_bucket_stats(b_ll)} | {_bucket_stats(b_sw)} | "
                f"{_bucket_stats(b_with)} | {_bucket_stats(b_cntr)} | {_bucket_stats(b_sw)} |"
            )

    # Section 5: Diagnostics (DST split, filter rejections, latency slippage)
    lines.append("")
    lines.append("## 5. Diagnostics: US DST Split, Filter Counters & Execution Quality (`100ms` vs `250ms`)")
    lines.append("")
    lines.append("| Variant, Exit & Delay | EST (n / PF / Net) | EDT (n / PF / Net) | Avg Slip (pts) | OR6 Days | Narrow / Wide Skip | Trend Reject | Spread / Delay / Overshoot Reject |")
    lines.append("| --- | --- | --- | ---: | ---: | ---: | ---: | ---: |")
    for tag, d_ms, trs, meta, _ in results:
        est_p = np.array([t.pnl_usc for t in trs if not t.is_dst], dtype=np.float64)
        edt_p = np.array([t.pnl_usc for t in trs if t.is_dst], dtype=np.float64)
        avg_slip = float(np.mean([t.latency_slip_pts for t in trs])) if trs else 0.0
        est_str = f"{len(est_p)} / {calc_pf(est_p):.2f} / {float(np.sum(est_p)):+.0f}" if len(est_p) else "0 / 0.00 / 0"
        edt_str = f"{len(edt_p)} / {calc_pf(edt_p):.2f} / {float(np.sum(edt_p)):+.0f}" if len(edt_p) else "0 / 0.00 / 0"
        lines.append(
            f"| {tag} ({d_ms}ms) | {est_str} | {edt_str} | {avg_slip:+.3f} | "
            f"{meta['days_with_or6']} | {meta['days_or_filtered_narrow']} / {meta['days_or_filtered_wide']} | "
            f"{meta['trend_filter_reject']} | {meta['spread_reject']} / {meta['invalid_stops_delay']} / {meta['risk_overshoot_reject']} |"
        )

    lines.append("")
    return "\n".join(lines) + "\n"


def main() -> None:
    parser = argparse.ArgumentParser(description="USTECc M5 ORB Baseline Real-Tick Evaluation")
    parser.add_argument("--ustec-ticks-dir", type=Path, default=USTEC_TICKS_DIR)
    parser.add_argument("--xau-ticks-dir", type=Path, default=XAU_TICKS_DIR)
    parser.add_argument("--report-out", type=Path, default=Path("reports/orb_ustec_m5_report.md"))
    args = parser.parse_args()

    # 1. Load Gold XAUUSDc_REAL (read-only) to build exact 69-trade Live S2c2 reference
    print(f"Loading XAUUSDc_REAL (read-only) from {args.xau_ticks_dir}...")
    xau_store = TickStore(args.xau_ticks_dir)
    try:
        xau_ticks = xau_store.total_ticks
        xau_m15 = build_ohlc(xau_store, 900, track_first_tick=False)
        xau_h1 = build_ohlc(xau_store, 3600, track_first_tick=False)
        xau_h4 = build_ohlc(xau_store, 14400, track_first_tick=False)
        arr_s2 = prepare_m15_market_arrays(pd.DataFrame(xau_m15), pd.DataFrame(xau_h1), pd.DataFrame(xau_h4))
        s2_all = run_s2_session_orb(arr_s2, total_cost_px=0.25, tp_r=None, trail_atr_mult=2.5, be_trigger_r=None, name="S2c2")
        s2_live = [
            t for t in s2_all
            if TEST_START_TS <= t.entry_time < TEST_END_EXCL_TS
            and t.sl_dist <= CENT_REF_EQUITY * 0.025 * 1.25
        ]
        print(f"  Live Gold S2c2 reference: {len(s2_live)} trades (SL <= {CENT_REF_EQUITY * 0.025 * 1.25:.2f} USD)")
    finally:
        xau_store.close()

    # 2. Load USTECm Real Ticks (read-only)
    print(f"\nLoading USTEC Real Ticks from {args.ustec_ticks_dir}...")
    ustec_store = TickStore(args.ustec_ticks_dir)
    try:
        ustec_ticks = ustec_store.total_ticks
        print(f"  Loaded {ustec_ticks:,} real ticks across {len(ustec_store.mmaps)} monthly files.")
        us_spread = audit_us_open_spread(ustec_store)
        print(
            f"  US Open (09:30-10:30 ET) Spread: p50={us_spread['p50']:.2f}, mean={us_spread['mean']:.2f}, "
            f"p90={us_spread['p90']:.2f}, max={us_spread['max']:.2f} pts"
        )

        m5 = build_ohlc(ustec_store, 300, track_first_tick=True)
        m15 = build_ohlc(ustec_store, 900, track_first_tick=False)
        h1 = build_ohlc(ustec_store, 3600, track_first_tick=False)
        arr = prepare_m5_orb_arrays(m5, m15, h1)

        # Market scale summary at 10:00 ET across test window
        or_ws: list[float] = []
        h1_atrs: list[float] = []
        m15_atrs: list[float] = []
        seen_d: set[int] = set()
        for i in range(len(arr["time"])):
            t_i = int(arr["time"][i])
            if t_i < TEST_START_TS or t_i >= TEST_END_EXCL_TS:
                continue
            if int(arr["ny_hour"][i]) == 10 and int(arr["ny_min"][i]) == 0:
                d = int(arr["ny_ord"][i])
                if d not in seen_d and d in arr["day_or"]:
                    oh, ol, cnt = arr["day_or"][d]
                    if cnt == 6 and np.isfinite(arr["h1_atr14"][i]) and np.isfinite(arr["m15_atr14"][i]):
                        seen_d.add(d)
                        or_ws.append(oh - ol)
                        h1_atrs.append(float(arr["h1_atr14"][i]))
                        m15_atrs.append(float(arr["m15_atr14"][i]))
        arr_stats = {
            "or_p25": float(np.percentile(or_ws, 25)) if or_ws else 0.0,
            "or_p50": float(np.median(or_ws)) if or_ws else 0.0,
            "or_p75": float(np.percentile(or_ws, 75)) if or_ws else 0.0,
            "or_p90": float(np.percentile(or_ws, 90)) if or_ws else 0.0,
            "h1_atr_p50": float(np.median(h1_atrs)) if h1_atrs else 0.0,
            "m15_atr_p50": float(np.median(m15_atrs)) if m15_atrs else 0.0,
        }
        print(
            f"  Test-window days w/ 6-bar OR: {len(or_ws)} | OR_W p50={arr_stats['or_p50']:.1f} pts | "
            f"H1_ATR p50={arr_stats['h1_atr_p50']:.1f} pts | M15_ATR p50={arr_stats['m15_atr_p50']:.1f} pts"
        )

        # 3. Run A/B Comparison: Baseline vs +Trend (H1 EMA50 + Slope_3), O1 & O2 at 100ms & 250ms
        results: list[tuple[str, int, list[SimTrade], dict[str, Any], dict[str, Any]]] = []
        configs = [
            ("O1", False, 1.0, "Baseline — O1 (RR 2.0:1)"),
            ("O2", False, 1.0, "Baseline — O2 (Trail 2.5x M15 ATR)"),
            ("O1", True, 1.0, "+Trend — O1 (RR 2.0:1)"),
            ("O2", True, 1.0, "+Trend — O2 (Trail 2.5x M15 ATR)"),
        ]
        for mode, use_tf, tr_start, tag in configs:
            for d_ms in (100, 250):
                trs, meta = run_orb_ustec_m5(
                    ustec_store,
                    arr,
                    mode=mode,
                    delay_ms=d_ms,
                    use_trend_filter=use_tf,
                    trail_start_r=tr_start,
                )
                ov = analyze_s2c2_overlap(trs, s2_live)
                results.append((tag, d_ms, trs, meta, ov))
                st_f = summarize_trades(trs, MONTHS_TOTAL, dd_override=(meta["max_eq_dd_usc"], meta["max_eq_dd_pct"]))
                st_h1 = summarize_trades([t for t in trs if t.entry_time_msc < HALF_SPLIT_TS * 1000], MONTHS_HALF)
                st_h2 = summarize_trades([t for t in trs if t.entry_time_msc >= HALF_SPLIT_TS * 1000], MONTHS_HALF)
                print(
                    f"  [{tag} | {d_ms}ms] n={st_f['trades']} WR={st_f['wr']:.1f}% PF={st_f['pf']:.3f} "
                    f"(ex2={st_f['pf2']:.3f}, 0-Sp={st_f['pf0']:.3f}) | H1={st_h1['pf']:.3f} H2={st_h2['pf']:.3f} | "
                    f"DD={st_f['dd_p']:.2f}% ({st_f['dd_u']:.0f} USC) | Net={st_f['net']:+.1f} USC"
                )
    finally:
        ustec_store.close()

    report_md = build_report(results, ustec_ticks, xau_ticks, len(s2_live), us_spread, arr_stats)
    args.report_out.parent.mkdir(parents=True, exist_ok=True)
    args.report_out.write_text(report_md, encoding="utf-8")
    print(f"\nReport written -> {args.report_out}")


if __name__ == "__main__":
    main()
