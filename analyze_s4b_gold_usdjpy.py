"""Unified Real-Tick Evaluation:
  Suite 1: S4b (H1 EMA Pullback + Trail 2.5x ATR) on XAUUSDc_REAL (112.05M ticks)
  Suite 2: E1 (S2c2 Port) & E2 (S4b Port) on USDJPYc (19.48M ticks)

Runs on official Exness Real Ticks (2025-11 warmup + 2025.12.01-2026.12.29 full 13 months)
at Delay 100 ms & 250 ms, Deposit 10,000 USC, Risk 0.50%, Non-Martingale 1 position max,
with tick-by-tick intratrade Equity Drawdown and Live Gold S2c2 overlap/correlation analysis.

Strict 4-Gate Pass Criteria (after real spread, BOTH 100ms & 250ms):
  H1 PF >= 1.15 AND H2 PF >= 1.15 AND PF ex-Top2 >= 1.10 AND Max Equity DD <= 25.0%
"""

from __future__ import annotations

import argparse
from dataclasses import dataclass
from datetime import datetime, timezone
from pathlib import Path
from typing import Any

import numpy as np
import pandas as pd

from src.backtest.core_strategies import (
    CoreTrade,
    prepare_m15_market_arrays,
    run_s2_session_orb,
)
from src.ml.indicators import mt5_adx, mt5_atr, mt5_ema, mt5_rsi

XAU_TICKS_DIR = Path(r"C:\Users\Admin\AppData\Roaming\MetaQuotes\Terminal\Common\Files\aq_ticks")
JPY_TICKS_DIR = Path(r"C:\Users\Admin\AppData\Roaming\MetaQuotes\Terminal\Common\Files\aq_ticks_usdjpyc")
TICK_DTYPE = np.dtype([("time_msc", "<i8"), ("bid", "<f8"), ("ask", "<f8")])

CENT_REF_EQUITY = 1031.86
DEPOSIT_USC = 10000.0
RISK_PCT = 0.50
MAX_RISK_OVERSHOOT = 1.25
MIN_LOT = 0.01
LOT_STEP = 0.01

TEST_START_TS = int(datetime(2025, 12, 1, 0, 0, tzinfo=timezone.utc).timestamp())
HALF_SPLIT_TS = int(datetime(2026, 6, 16, 0, 0, tzinfo=timezone.utc).timestamp())
TEST_END_EXCL_TS = int(datetime(2026, 12, 30, 0, 0, tzinfo=timezone.utc).timestamp())
MONTHS_TOTAL = 13.0
MONTHS_HALF = 6.5


@dataclass(frozen=True)
class SymbolSpec:
    name: str
    digits: int
    point: float
    unit_size: float      # 1.0 USD for XAUUSDc; 0.01 JPY (1 pip) for USDJPYc
    unit_label: str       # "USD" or "pips"
    max_lot: float
    quote_is_jpy: bool    # True => PnL_USC = (lot * 100_000 * dP) / px; False => lot * 100 * dP
    max_spread_units: float | None
    max_spread_sl_ratio: float | None
    sl_floor_units: float | None
    sl_cap_units: float | None
    box_floor_units: float | None
    box_cap_units: float | None

    def money_per_price_per_lot(self, ref_px: float) -> float:
        if self.quote_is_jpy:
            # Exness Standard Cent USDJPYc: Contract=1,000 USD, TickSize=0.001, TickVal=100.0/px USC
            return 100000.0 / max(ref_px, 1e-6)
        # Exness Standard Cent XAUUSDc: Contract=1.0, TickSize=0.001, TickVal=0.10 USC => 100.0 USC per 1.0 USD per 1.00 lot
        return 100.0


XAU_SPEC = SymbolSpec(
    name="XAUUSDc",
    digits=3,
    point=0.001,
    unit_size=1.0,
    unit_label="USD",
    max_lot=100.0,
    quote_is_jpy=False,
    max_spread_units=None,      # Pure S4b (exact Train parity, zero extra filters)
    max_spread_sl_ratio=None,
    sl_floor_units=None,
    sl_cap_units=None,
    box_floor_units=None,
    box_cap_units=None,
)

JPY_SPEC = SymbolSpec(
    name="USDJPYc",
    digits=3,
    point=0.001,
    unit_size=0.01,             # 1 pip = 0.01 JPY
    unit_label="pips",
    max_lot=200.0,
    quote_is_jpy=True,
    max_spread_units=1.50,      # Normal spread = 1.00p -> blocks rollover/news spikes
    max_spread_sl_ratio=0.06,   # 1.00p / 20.0p = 5.0% <= 6% tolerance
    sl_floor_units=20.0,        # 20.0 pips floor => 1.00p spread <= 5.0% SL
    sl_cap_units=60.0,          # 60.0 pips cap
    box_floor_units=15.0,
    box_cap_units=75.0,
)


@dataclass
class SimTrade:
    tag: str
    symbol: str
    delay_ms: int
    entry_time_msc: int
    exit_time_msc: int
    direction: int
    lot: float
    entry_fill_px: float
    exit_fill_px: float
    entry_spread_units: float
    latency_slip_units: float
    sl_dist_units: float
    sl_risk_usc_001: float      # Exact risk in USC if traded at 0.01 lot
    spread_cost_usc: float
    pnl_usc: float
    r_mult: float
    exit_reason: str
    equity_after: float
    min_floating_eq: float
    trail_moves: int


class TickStore:
    """Zero-copy read-only memmap store over monthly Exness .bin files."""

    def __init__(self, ticks_dir: Path) -> None:
        manifest = ticks_dir / "manifest.txt"
        if not manifest.exists():
            raise FileNotFoundError(f"manifest.txt not found in {ticks_dir}")
        self.mmaps: list[np.memmap] = []
        self.t_min: list[int] = []
        self.t_max: list[int] = []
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

    def scan_sl_and_min_eq(
        self,
        *,
        start_fi: int,
        start_idx: int,
        end_t_msc_excl: int,
        direction: int,
        fill_px: float,
        lot: float,
        cur_sl: float,
        balance: float,
        spec: SymbolSpec,
    ) -> tuple[bool, int, float, float]:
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
            sl_hits = np.flatnonzero(mtm <= cur_sl) if direction > 0 else np.flatnonzero(mtm >= cur_sl)

            if len(sl_hits) > 0:
                k = int(sl_hits[0])
                hit_px = float(mtm[k])
                sub = mtm[: k + 1]
                worst_px = float(np.min(sub)) if direction > 0 else float(np.max(sub))
                eq_w = balance + direction * (worst_px - fill_px) * lot * spec.money_per_price_per_lot(worst_px)
                eq_h = balance + direction * (hit_px - fill_px) * lot * spec.money_per_price_per_lot(hit_px)
                min_eq = min(min_eq, eq_w, eq_h)
                return True, int(slc["time_msc"][k]), hit_px, min_eq

            worst_px = float(np.min(mtm)) if direction > 0 else float(np.max(mtm))
            eq_w = balance + direction * (worst_px - fill_px) * lot * spec.money_per_price_per_lot(worst_px)
            min_eq = min(min_eq, eq_w)
            fi += 1
            idx0 = 0

        return False, 0, 0.0, min_eq


def build_ohlc(store: TickStore, bar_seconds: int, track_first_tick: bool = False) -> dict[str, np.ndarray]:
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


def prepare_m15_arrays(m15: dict[str, np.ndarray], h1: dict[str, np.ndarray]) -> dict[str, np.ndarray]:
    times = m15["time"]
    highs = m15["high"]
    lows = m15["low"]
    closes = m15["close"]

    ema20 = mt5_ema(closes, 20)
    ema50 = mt5_ema(closes, 50)
    atr14 = mt5_atr(highs, lows, closes, 14)
    rsi14 = mt5_rsi(closes, 14)

    # Strictly causal H1 closed bar: t_h1 + 3600 <= t_m15 + 900
    h1_c = h1["close"]
    h1_e20_raw = mt5_ema(h1_c, 20)
    h1_e50_raw = mt5_ema(h1_c, 50)
    h1_atr_raw = mt5_atr(h1["high"], h1["low"], h1_c, 14)
    h1_adx_raw, _, _ = mt5_adx(h1["high"], h1["low"], h1_c, 14)

    idxs = np.searchsorted(h1["time"] + 3600, times + 900, side="right") - 1
    n = len(times)
    h1_e20 = np.full(n, np.nan, dtype=np.float64)
    h1_e50 = np.full(n, np.nan, dtype=np.float64)
    h1_atr = np.full(n, np.nan, dtype=np.float64)
    h1_adx = np.full(n, np.nan, dtype=np.float64)
    valid = idxs >= 50
    vi = idxs[valid]
    h1_e20[valid] = h1_e20_raw[vi]
    h1_e50[valid] = h1_e50_raw[vi]
    h1_atr[valid] = h1_atr_raw[vi]
    h1_adx[valid] = h1_adx_raw[vi]

    return {
        "time": times,
        "open": m15["open"],
        "high": highs,
        "low": lows,
        "close": closes,
        "first_fi": m15["first_fi"],
        "first_idx": m15["first_idx"],
        "first_msc": m15["first_msc"],
        "ema20": ema20,
        "ema50": ema50,
        "atr14": atr14,
        "rsi14": rsi14,
        "h1_ema20": h1_e20,
        "h1_ema50": h1_e50,
        "h1_atr14": h1_atr,
        "h1_adx14": h1_adx,
        "hour": ((times % 86400) // 3600).astype(np.int32),
        "minute": ((times % 3600) // 60).astype(np.int32),
        "day": (times // 86400).astype(np.int64),
    }


def compute_safe_lot(equity: float, sl_price_dist: float, ref_px: float, spec: SymbolSpec) -> float:
    if equity <= 0.0 or sl_price_dist <= 0.0:
        return 0.0
    risk_money = equity * (RISK_PCT / 100.0)
    loss_per_lot = sl_price_dist * spec.money_per_price_per_lot(ref_px)
    if loss_per_lot <= 0.0:
        return 0.0
    lot = np.floor((risk_money / loss_per_lot) / LOT_STEP) * LOT_STEP
    lot = round(max(MIN_LOT, min(spec.max_lot, float(lot))), 2)
    actual_risk_pct = (lot * loss_per_lot / equity) * 100.0
    if MAX_RISK_OVERSHOOT > 0.0 and actual_risk_pct > RISK_PCT * MAX_RISK_OVERSHOOT:
        return 0.0
    return lot


def run_strategy_real_ticks(
    store: TickStore,
    arr: dict[str, np.ndarray],
    *,
    spec: SymbolSpec,
    strategy: str,   # "S2C2_PORT" (E1) or "S4B" (Gold S4b / USDJPY E2)
    tag: str,
    delay_ms: int,
) -> tuple[list[SimTrade], dict[str, Any]]:
    times = arr["time"]
    opens = arr["open"]
    highs = arr["high"]
    lows = arr["low"]
    closes = arr["close"]
    first_fi = arr["first_fi"]
    first_idx = arr["first_idx"]
    first_msc = arr["first_msc"]
    ema20 = arr["ema20"]
    ema50 = arr["ema50"]
    atr14 = arr["atr14"]
    rsi14 = arr["rsi14"]
    h1_e20 = arr["h1_ema20"]
    h1_e50 = arr["h1_ema50"]
    h1_atr = arr["h1_atr14"]
    h1_adx = arr["h1_adx14"]
    hours = arr["hour"]
    minutes = arr["minute"]
    days = arr["day"]
    n = len(times)

    # Asian Box 00:00-06:00 UTC for S2c2 Port (E1)
    day_box: dict[int, tuple[float, float, int]] = {}
    if strategy == "S2C2_PORT":
        for i in range(n):
            if int(hours[i]) < 6:
                d = int(days[i])
                hi, lo = float(highs[i]), float(lows[i])
                if d not in day_box:
                    day_box[d] = (hi, lo, 1)
                else:
                    oh, ol, cnt = day_box[d]
                    day_box[d] = (max(oh, hi), min(ol, lo), cnt + 1)

    trail_start_r = 1.0
    trail_atr_mult = 2.5
    eod_flat = (20, 45) if strategy == "S2C2_PORT" else None
    max_hold_bars = 64 if strategy == "S2C2_PORT" else 128

    balance = DEPOSIT_USC
    peak_eq = balance
    max_eq_dd_usc = 0.0
    max_eq_dd_pct = 0.0

    pos_open = False
    pos_dir = 0
    pos_lot = 0.0
    pos_fill_px = 0.0
    pos_entry_msc = 0
    pos_entry_spread_units = 0.0
    pos_latency_slip_units = 0.0
    pos_init_sl_dist = 0.0
    pos_cur_sl = 0.0
    pos_peak_fav = 0.0
    pos_held_bars = 0
    pos_trail_moves = 0
    pos_min_eq = float("inf")
    pos_scan_fi = 0
    pos_scan_idx = 0

    last_exit_bar_time = 0
    traded_days: set[int] = set()
    trades: list[SimTrade] = []
    counters = {"spread_reject": 0, "invalid_stops_delay": 0}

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
        nonlocal balance, pos_open, last_exit_bar_time
        pnl = pos_dir * (exit_px - pos_fill_px) * pos_lot * spec.money_per_price_per_lot(exit_px)
        balance += pnl
        min_eq_final = min(min_eq_seen, balance)
        _rec_dd(min_eq_final)
        _rec_dd(balance)
        sp_px = pos_entry_spread_units * spec.unit_size
        sp_cost = sp_px * pos_lot * spec.money_per_price_per_lot(pos_fill_px)
        sl_risk_001 = pos_init_sl_dist * 0.01 * spec.money_per_price_per_lot(pos_fill_px)
        r_mult = (pos_dir * (exit_px - pos_fill_px)) / max(pos_init_sl_dist, 1e-9)
        trades.append(
            SimTrade(
                tag=tag,
                symbol=spec.name,
                delay_ms=delay_ms,
                entry_time_msc=pos_entry_msc,
                exit_time_msc=exit_msc,
                direction=pos_dir,
                lot=pos_lot,
                entry_fill_px=pos_fill_px,
                exit_fill_px=exit_px,
                entry_spread_units=pos_entry_spread_units,
                latency_slip_units=pos_latency_slip_units,
                sl_dist_units=pos_init_sl_dist / spec.unit_size,
                sl_risk_usc_001=sl_risk_001,
                spread_cost_usc=sp_cost,
                pnl_usc=pnl,
                r_mult=r_mult,
                exit_reason=reason,
                equity_after=balance,
                min_floating_eq=min_eq_final,
                trail_moves=pos_trail_moves,
            )
        )
        last_exit_bar_time = int(((exit_msc // 1000) // 900) * 900)
        pos_open = False

    start_i = 60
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

        if pos_open:
            hit, hit_msc, hit_px, min_eq_slc = store.scan_sl_and_min_eq(
                start_fi=pos_scan_fi,
                start_idx=pos_scan_idx,
                end_t_msc_excl=bar0_msc,
                direction=pos_dir,
                fill_px=pos_fill_px,
                lot=pos_lot,
                cur_sl=pos_cur_sl,
                balance=balance,
                spec=spec,
            )
            if min_eq_slc < pos_min_eq:
                pos_min_eq = min_eq_slc
                _rec_dd(pos_min_eq)
            if hit:
                _close(hit_msc, hit_px, "TRAIL_SL" if pos_trail_moves > 0 else "SL", pos_min_eq)
            else:
                pos_scan_fi = fi0
                pos_scan_idx = idx0
                pos_held_bars += 1
                h1_v = int(hours[b1])
                m1_v = int(minutes[b1])
                is_eod = (eod_flat is not None) and (h1_v > eod_flat[0] or (h1_v == eod_flat[0] and m1_v >= eod_flat[1]))
                is_max_hold = pos_held_bars >= max_hold_bars
                if is_eod or is_max_hold:
                    why = "EOD" if is_eod else "MAX_HOLD"
                    _, _, ex_msc, ex_bid, ex_ask = store.quote_at_or_before(bar0_msc + delay_ms, fi0)
                    ex_px = ex_bid if pos_dir > 0 else ex_ask
                    _close(max(bar0_msc + delay_ms, ex_msc), ex_px, why, pos_min_eq)
                else:
                    fav = (float(highs[b1]) - pos_fill_px) if pos_dir > 0 else (pos_fill_px - float(lows[b1]))
                    if fav > pos_peak_fav:
                        pos_peak_fav = fav
                    r_peak = pos_peak_fav / max(pos_init_sl_dist, 1e-9)
                    a1 = float(atr14[b1])
                    if r_peak >= trail_start_r - 1e-9 and np.isfinite(a1) and a1 > 0.0:
                        c1 = float(closes[b1])
                        cand = round((c1 - trail_atr_mult * a1) if pos_dir > 0 else (c1 + trail_atr_mult * a1), spec.digits)
                        _, _, _, q_bid, q_ask = store.quote_at_or_before(bar0_msc + delay_ms, fi0)
                        if pos_dir > 0:
                            if cand > pos_cur_sl + spec.point and cand < c1 and (q_bid - cand) > spec.point:
                                pos_cur_sl = cand
                                pos_trail_moves += 1
                        else:
                            if cand < pos_cur_sl - spec.point and cand > c1 and (cand - q_ask) > spec.point:
                                pos_cur_sl = cand
                                pos_trail_moves += 1

        if pos_open:
            continue

        bar1_t = int(times[b1])
        if last_exit_bar_time > 0 and bar1_t <= last_exit_bar_time:
            continue

        a1 = float(atr14[b1])
        if not (np.isfinite(a1) and a1 > 0.0 and np.isfinite(h1_e20[b1]) and np.isfinite(h1_e50[b1])):
            continue

        hr1 = int(hours[b1])
        direction = 0
        raw_sl = 0.0

        if strategy == "S2C2_PORT":
            if hr1 < 7 or hr1 > 15:
                continue
            d1 = int(days[b1])
            if d1 in traded_days or d1 not in day_box:
                continue
            box_hi, box_lo, box_cnt = day_box[d1]
            ha1 = float(h1_atr[b1])
            if box_cnt < 16 or not (np.isfinite(ha1) and ha1 > 0.0):
                continue
            box_w = box_hi - box_lo
            if box_w < 0.6 * ha1 or box_w > 2.5 * ha1:
                continue
            if spec.box_floor_units is not None and box_w < spec.box_floor_units * spec.unit_size:
                continue
            if spec.box_cap_units is not None and box_w > spec.box_cap_units * spec.unit_size:
                continue
            c1 = float(closes[b1])
            if c1 > box_hi and float(h1_e20[b1]) > float(h1_e50[b1]):
                direction = 1
            elif c1 < box_lo and float(h1_e20[b1]) < float(h1_e50[b1]):
                direction = -1
            raw_sl = box_w
        else:
            # S4b (exact validated Single-HTF H1 EMA Pullback + Trail 2.5 ATR)
            if hr1 < 7 or hr1 > 19:
                continue
            if not (np.isfinite(h1_adx[b1]) and np.isfinite(rsi14[b1 - 1])):
                continue
            if float(h1_adx[b1]) < 20.0:
                continue
            o1, h1_p, l1_p, c1 = float(opens[b1]), float(highs[b1]), float(lows[b1]), float(closes[b1])
            e20, e50 = float(ema20[b1]), float(ema50[b1])
            prev_rsi = float(rsi14[b1 - 1])
            if (
                float(h1_e20[b1]) > float(h1_e50[b1])
                and e20 > e50
                and min(l1_p, float(lows[b1 - 1])) <= e20
                and l1_p >= e50 - 0.5 * a1
                and prev_rsi <= 50.0
                and c1 > o1
                and c1 > e20
                and c1 > float(highs[b1 - 1])
            ):
                direction = 1
                raw_sl = (c1 - min(l1_p, float(lows[b1 - 1]))) + 0.25 * a1
            elif (
                float(h1_e20[b1]) < float(h1_e50[b1])
                and e20 < e50
                and max(h1_p, float(highs[b1 - 1])) >= e20
                and h1_p <= e50 + 0.5 * a1
                and prev_rsi >= 50.0
                and c1 < o1
                and c1 < e20
                and c1 < float(lows[b1 - 1])
            ):
                direction = -1
                raw_sl = (max(h1_p, float(highs[b1 - 1])) - c1) + 0.25 * a1

        if direction == 0:
            continue

        # SL sizing: exact [1.5*a1, 2.5*a1] on Gold; floor/cap enforced on USDJPYc for <=5% spread
        sl_lo = 1.5 * a1
        sl_hi = 2.5 * a1
        if spec.sl_floor_units is not None:
            fl = spec.sl_floor_units * spec.unit_size
            sl_lo = max(fl, sl_lo)
            sl_hi = max(fl + 15.0 * spec.unit_size, sl_hi)
        if spec.sl_cap_units is not None:
            sl_hi = min(spec.sl_cap_units * spec.unit_size, sl_hi)
        sl_dist = float(np.clip(raw_sl, sl_lo, sl_hi))

        rec0 = store.mmaps[fi0][idx0]
        bid0 = float(rec0["bid"])
        ask0 = float(rec0["ask"])
        spread0 = ask0 - bid0
        if ask0 <= 0.0 or bid0 <= 0.0 or spread0 < 0.0:
            continue
        if spec.max_spread_units is not None and spread0 > spec.max_spread_units * spec.unit_size:
            counters["spread_reject"] += 1
            continue
        if spec.max_spread_sl_ratio is not None and spread0 > spec.max_spread_sl_ratio * sl_dist:
            counters["spread_reject"] += 1
            continue

        entry_q0 = ask0 if direction > 0 else bid0
        lot = compute_safe_lot(balance, sl_dist, entry_q0, spec)
        if lot <= 0.0:
            continue

        sl_px = round(entry_q0 - direction * sl_dist, spec.digits)
        fill_fi, fill_idx, _, fill_bid, fill_ask = store.quote_at_or_before(bar0_msc + delay_ms, fi0)
        fill_px = fill_ask if direction > 0 else fill_bid
        if (direction > 0 and sl_px >= fill_bid) or (direction < 0 and sl_px <= fill_ask):
            counters["invalid_stops_delay"] += 1
            continue

        if strategy == "S2C2_PORT":
            traded_days.add(int(days[b1]))

        pos_open = True
        pos_dir = direction
        pos_lot = lot
        pos_fill_px = fill_px
        pos_entry_msc = bar0_msc + delay_ms
        pos_entry_spread_units = spread0 / spec.unit_size
        pos_latency_slip_units = (direction * (fill_px - entry_q0)) / spec.unit_size
        pos_init_sl_dist = sl_dist
        pos_cur_sl = sl_px
        pos_peak_fav = 0.0
        pos_held_bars = 0
        pos_trail_moves = 0
        init_mtm = fill_bid if direction > 0 else fill_ask
        pos_min_eq = balance + direction * (init_mtm - fill_px) * lot * spec.money_per_price_per_lot(init_mtm)
        _rec_dd(pos_min_eq)
        pos_scan_fi = fill_fi
        pos_scan_idx = fill_idx + 1

    if pos_open:
        last_rec = store.mmaps[-1][-1]
        ex_px = float(last_rec["bid"]) if pos_dir > 0 else float(last_rec["ask"])
        _close(int(last_rec["time_msc"]), ex_px, "END_OF_TEST", pos_min_eq)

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
            "risk001_p50": 0.0, "risk001_p90": 0.0, "risk001_max": 0.0,
            "buy_n": 0, "buy_pf": 0.0, "sell_n": 0, "sell_pf": 0.0,
            "exit_mix": "0/0/0%",
        }
    pnls = np.array([t.pnl_usc for t in trades], dtype=np.float64)
    holds_h = np.array([(t.exit_time_msc - t.entry_time_msc) / 3600000.0 for t in trades], dtype=np.float64)
    sp_c = np.array([t.spread_cost_usc for t in trades], dtype=np.float64)
    sls = np.array([t.sl_dist_units for t in trades], dtype=np.float64)
    r001 = np.array([t.sl_risk_usc_001 for t in trades], dtype=np.float64)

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

    sl_c = sum(1 for t in trades if t.exit_reason == "SL")
    tr_c = sum(1 for t in trades if t.exit_reason == "TRAIL_SL")
    eod_c = sum(1 for t in trades if t.exit_reason in ("EOD", "MAX_HOLD", "END_OF_TEST"))
    buy_p = np.array([t.pnl_usc for t in trades if t.direction > 0], dtype=np.float64)
    sell_p = np.array([t.pnl_usc for t in trades if t.direction < 0], dtype=np.float64)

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
        "risk001_p50": float(np.median(r001)),
        "risk001_p90": float(np.percentile(r001, 90)),
        "risk001_max": float(np.max(r001)),
        "buy_n": len(buy_p),
        "buy_pf": calc_pf(buy_p, 0) if len(buy_p) else 0.0,
        "sell_n": len(sell_p),
        "sell_pf": calc_pf(sell_p, 0) if len(sell_p) else 0.0,
        "exit_mix": f"{100*tr_c/n:.0f}% Trail / {100*sl_c/n:.0f}% SL / {100*eod_c/n:.0f}% EOD/Time",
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
                # Both at 0.01 lot: candidate's exact 0.01-lot risk USC + Gold S2c2's 0.01-lot risk USC (1 USC/USD)
                comb_sl_usc.append(t.sl_risk_usc_001 + c2.sl_dist * 1.0)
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


def build_report(
    results: list[tuple[str, SymbolSpec, int, list[SimTrade], dict[str, Any], dict[str, Any]]],
    s2_live_cnt: int,
    xau_ticks: int,
    jpy_ticks: int,
) -> str:
    lines: list[str] = []
    now_str = datetime.now().strftime("%Y-%m-%d %H:%M")
    lines.append(f"# Suite 1 (Gold S4b) & Suite 2 (USDJPYc E1/E2) Real-Tick Report ({now_str})")
    lines.append("")
    lines.append("## 0. Specs, Real-Tick Datasets & Locked Guardrails (Zero Parameter Tuning)")
    lines.append("")
    lines.append(f"- **Suite 1 (`XAUUSDc_REAL`, read-only):** `{xau_ticks:,}` official Exness Real Ticks (`2025-11` warmup + `2025.12.01–2026.12.29`; note `2026-03` ends Mar 29 23:59). Pure validated **`S4b`** (`H1 EMA20/50`, `H1 ADX>=20`, M15 Pullback + Resumption `07:00–19:45 UTC`, `SL = clip(raw, 1.5..2.5×ATR14)`, OnNewBar Chandelier Trail `2.5×ATR14` after `+1.0R`, MaxHold `128` bars).")
    lines.append(f"- **Suite 2 (`USDJPYc`, packed in `Common\\Files\\aq_ticks_usdjpyc\\`):** `{jpy_ticks:,}` official Exness Real Ticks (`2025-11` warmup + `2025.12.01–2026.12.29`; note `2026-03` ends Mar 29 23:59). Live MT5 specs (`#443101362`): `Digits=3`, `Point=0.001`, `Contract=1,000`, `TickVal=0.6162 USC @162.27` (`0.01 lot ≈ 0.062 USC/pip`, HMR `1:200` margin ≈ `5.0 USC`). Normal spread `07–20 UTC = 1.00p` constant; M15 `ATR14` median `8.89p`; H1 `ATR14` median `17.53p`; Asian Box `00–06 UTC` median `40.6p`.")
    lines.append("- **USDJPYc Microstructure Guardrails (`1.00p` spread <= 5% SL):** `SL Floor = 20.0p` (`1.00/20.0 = 5.0%`), `SL Cap = 60.0p`, `MaxSpread = 1.50p` & `<= 6% SL`, Box `15–75p` & `0.6–2.5×H1 ATR`.")
    lines.append("- **Strict 4-Gate Pass Criteria (after real spread):** **`H1 PF >= 1.15`** AND **`H2 PF >= 1.15`** AND **`PF ex-Top2 >= 1.10`** AND **`Max Equity DD <= 25.0%`**.")
    lines.append("")

    # Section 1: Master Scorecard
    lines.append("## 1. Master Scorecard & 4-Gate Verdict (`2025.12.01–2026.12.29` | `10,000 USC`, Risk `0.50%`)")
    lines.append("")
    lines.append("| Strategy & Delay | Trades (Tr/Mo) | WR % | Hold Avg / Med | Sp % AvgWin (GW) | **PF Full** | **PF ex1 / ex2** | PF (0-Sp) | **H1 PF** | **H2 PF** | Net (USC) | **Max Eq DD** | BUY / SELL PF | **Verdict** |")
    lines.append("| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | --- |")

    passed: list[str] = []
    for tag, spec, d_ms, trs, meta, _ in results:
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
            if not ok_h1: fails.append("H1<1.15")
            if not ok_h2: fails.append("H2<1.15")
            if not ok_ex2: fails.append("ex2<1.10")
            if not ok_dd: fails.append("DD>25%")
            verdict = "FAIL (" + ", ".join(fails) + ")"

        lines.append(
            f"| **{tag}** ({d_ms}ms) | {st_f['trades']} ({st_f['tr_mo']:.1f}) | {st_f['wr']:.1f}% | "
            f"{st_f['hold_avg_h']:.1f}h / {st_f['hold_med_h']:.1f}h | {st_f['sp_avgwin']:.2f}% ({st_f['sp_gw']:.1f}%) | "
            f"**{st_f['pf']:.3f}** | {st_f['pf1']:.3f} / **{st_f['pf2']:.3f}** | {st_f['pf0']:.3f} | "
            f"**{st_h1['pf']:.3f}** | **{st_h2['pf']:.3f}** | {st_f['net']:+.1f} | "
            f"**{st_f['dd_p']:.2f}%** ({st_f['dd_u']:.0f}) | {st_f['buy_pf']:.2f} / {st_f['sell_pf']:.2f} | {verdict} |"
        )
    lines.append("")
    if passed:
        lines.append(f"**Overall Gate Summary:** **{len(passed)}/{len(results)} PASSED:** " + ", ".join(passed))
    else:
        lines.append(f"**Overall Gate Summary:** **0/{len(results)} PASSED** — NONE met all 4 gates (`H1>=1.15`, `H2>=1.15`, `PF_ex2>=1.10`, `DD<=25%`).")
    lines.append("")

    # Section 2: Half 1 vs Half 2 Detail
    lines.append("## 2. Detailed Half 1 (`Dec 1–Jun 15`) vs Half 2 (`Jun 16–Dec 29`) Breakdown")
    lines.append("")
    lines.append("| Strategy & Delay | Half | Trades (Tr/Mo) | WR % | Hold Avg/Med | Sp % AvgWin | **PF** (ex1/ex2) | PF (0-Sp) | Net (USC) | Max Eq DD | BUY (n/PF) | SELL (n/PF) | Exit Mix |")
    lines.append("| --- | --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | --- |")
    for tag, _, d_ms, trs, _, _ in results:
        h1_trs = [t for t in trs if t.entry_time_msc < HALF_SPLIT_TS * 1000]
        h2_trs = [t for t in trs if t.entry_time_msc >= HALF_SPLIT_TS * 1000]
        for h_lbl, sub in [("H1 (Dec–Jun15)", h1_trs), ("H2 (Jun16–Dec29)", h2_trs)]:
            st = summarize_trades(sub, MONTHS_HALF)
            lines.append(
                f"| {tag} ({d_ms}ms) | {h_lbl} | {st['trades']} ({st['tr_mo']:.1f}) | {st['wr']:.1f}% | "
                f"{st['hold_avg_h']:.1f}h / {st['hold_med_h']:.1f}h | {st['sp_avgwin']:.2f}% | "
                f"**{st['pf']:.3f}** ({st['pf1']:.3f}/{st['pf2']:.3f}) | {st['pf0']:.3f} | {st['net']:+.1f} | "
                f"{st['dd_p']:.2f}% | {st['buy_n']}/{st['buy_pf']:.2f} | {st['sell_n']}/{st['sell_pf']:.2f} | {st['exit_mix']} |"
            )
    lines.append("")

    # Section 3: 0.01 lot Risk vs 1,031.86 USC + S2c2 Gold Live Overlap & Correlation
    lines.append(f"## 3. Real `0.01 lot` Risk vs `1,031.86 USC` & Overlap / Correlation with Live Gold S2c2 (`{s2_live_cnt}` Live Trades)")
    lines.append("")
    lines.append("| Strategy (`100ms`) | SL Min/p50/p90/Max | Risk @ `0.01 lot` (p50 / p90 / Max USC & %) | Same-Day w/ Gold S2c2 | Time Overlap (Same-Dir) | Max Combined SL @0.01 (% of 1,031) | Both-Loss Days | Daily R Corr (All / OvDays) |")
    lines.append("| --- | --- | --- | ---: | ---: | ---: | ---: | ---: |")
    for tag, spec, d_ms, trs, _, ov in results:
        if d_ms != 100:
            continue
        st = summarize_trades(trs, MONTHS_TOTAL)
        u = spec.unit_label
        lines.append(
            f"| **{tag}** | {st['sl_min']:.1f} / **{st['sl_p50']:.1f}** / {st['sl_p90']:.1f} / {st['sl_max']:.1f} {u} | "
            f"**{st['risk001_p50']:.2f}** ({100*st['risk001_p50']/CENT_REF_EQUITY:.2f}%) / "
            f"{st['risk001_p90']:.2f} ({100*st['risk001_p90']/CENT_REF_EQUITY:.2f}%) / "
            f"{st['risk001_max']:.2f} USC ({100*st['risk001_max']/CENT_REF_EQUITY:.2f}%) | "
            f"{ov['day_ov_cnt']}d ({ov['day_ov_cand_pct']:.1f}% / {ov['day_ov_s2_pct']:.1f}% S2) | "
            f"{ov['time_ov_cnt']} ({ov['time_ov_pct']:.1f}% / Same {ov['same_dir_pct']:.1f}%) | "
            f"**{ov['max_comb_sl_usc']:.1f} USC ({ov['max_comb_sl_pct']:.2f}%)** | {ov['both_loss_days']}d | "
            f"**{ov['daily_r_corr_all']:+.3f}** / {ov['daily_r_corr_ov']:+.3f} |"
        )
    lines.append("")
    return "\n".join(lines)


def main() -> None:
    parser = argparse.ArgumentParser(description="Suite 1 (Gold S4b) & Suite 2 (USDJPYc E1/E2) Real-Tick Evaluator")
    parser.add_argument("--xau-ticks-dir", type=Path, default=XAU_TICKS_DIR)
    parser.add_argument("--jpy-ticks-dir", type=Path, default=JPY_TICKS_DIR)
    parser.add_argument("--report-out", type=Path, default=Path("reports/s4b_gold_usdjpy_report.md"))
    args = parser.parse_args()

    results: list[tuple[str, SymbolSpec, int, list[SimTrade], dict[str, Any], dict[str, Any]]] = []

    # 1. Load Gold XAUUSDc_REAL (read-only) -> compute Live S2c2 reference & run Suite 1 (Gold S4b)
    xau_store = TickStore(args.xau_ticks_dir)
    try:
        xau_ticks = xau_store.total_ticks
        print(f"[Suite 1] Loaded XAUUSDc_REAL: {xau_ticks:,} real ticks (read-only)")
        xau_m15 = build_ohlc(xau_store, 900, track_first_tick=True)
        xau_h1 = build_ohlc(xau_store, 3600, track_first_tick=False)
        xau_h4 = build_ohlc(xau_store, 14400, track_first_tick=False)

        # Reference Live Gold S2c2 intervals (Hard-Reject SL <= 32.25 USD on 1,031.86 USC)
        arr_s2 = prepare_m15_market_arrays(pd.DataFrame(xau_m15), pd.DataFrame(xau_h1), pd.DataFrame(xau_h4))
        s2_all = run_s2_session_orb(arr_s2, total_cost_px=0.25, tp_r=None, trail_atr_mult=2.5, be_trigger_r=None, name="S2c2")
        s2_live = [t for t in s2_all if TEST_START_TS <= t.entry_time < TEST_END_EXCL_TS and t.sl_dist <= CENT_REF_EQUITY * 0.025 * 1.25]
        print(f"  Live Gold S2c2 reference: {len(s2_live)} trades (SL <= 32.25 USD)")

        xau_arr = prepare_m15_arrays(xau_m15, xau_h1)
        for d_ms in (100, 250):
            trs, meta = run_strategy_real_ticks(xau_store, xau_arr, spec=XAU_SPEC, strategy="S4B", tag="Gold S4b (XAUUSDc)", delay_ms=d_ms)
            ov = analyze_s2c2_overlap(trs, s2_live)
            results.append(("Gold S4b (XAUUSDc)", XAU_SPEC, d_ms, trs, meta, ov))
            st_f = summarize_trades(trs, MONTHS_TOTAL, dd_override=(meta["max_eq_dd_usc"], meta["max_eq_dd_pct"]))
            st_h1 = summarize_trades([t for t in trs if t.entry_time_msc < HALF_SPLIT_TS * 1000], MONTHS_HALF)
            st_h2 = summarize_trades([t for t in trs if t.entry_time_msc >= HALF_SPLIT_TS * 1000], MONTHS_HALF)
            ok = (st_h1["pf"] >= 1.15) and (st_h2["pf"] >= 1.15) and (st_f["pf2"] >= 1.10) and (st_f["dd_p"] <= 25.0)
            print(
                f"  Gold S4b [{d_ms:3d}ms] n={st_f['trades']:3d} ({st_f['tr_mo']:4.1f}/mo) | WR={st_f['wr']:4.1f}% | "
                f"Hold={st_f['hold_avg_h']:.1f}h/{st_f['hold_med_h']:.1f}h | Sp%W={st_f['sp_avgwin']:4.2f}% | "
                f"PF={st_f['pf']:.3f} (ex1={st_f['pf1']:.3f}, ex2={st_f['pf2']:.3f}, 0sp={st_f['pf0']:.3f}) | "
                f"H1={st_h1['pf']:.3f} H2={st_h2['pf']:.3f} | DD={st_f['dd_p']:5.2f}% | "
                f"S2Corr={ov['daily_r_corr_all']:+.3f} Ov={ov['time_ov_pct']:.1f}% | {'PASS' if ok else 'FAIL'}"
            )
    finally:
        xau_store.close()

    # 2. Load USDJPYc Real Ticks -> run Suite 2 (E1 S2c2 Port & E2 S4b Port)
    jpy_store = TickStore(args.jpy_ticks_dir)
    try:
        jpy_ticks = jpy_store.total_ticks
        print(f"\n[Suite 2] Loaded USDJPYc: {jpy_ticks:,} real ticks")
        jpy_m15 = build_ohlc(jpy_store, 900, track_first_tick=True)
        jpy_h1 = build_ohlc(jpy_store, 3600, track_first_tick=False)
        jpy_arr = prepare_m15_arrays(jpy_m15, jpy_h1)

        for strat, tag in [("S2C2_PORT", "USDJPYc E1 (S2c2 Port)"), ("S4B", "USDJPYc E2 (S4b Port)")]:
            for d_ms in (100, 250):
                trs, meta = run_strategy_real_ticks(jpy_store, jpy_arr, spec=JPY_SPEC, strategy=strat, tag=tag, delay_ms=d_ms)
                ov = analyze_s2c2_overlap(trs, s2_live)
                results.append((tag, JPY_SPEC, d_ms, trs, meta, ov))
                st_f = summarize_trades(trs, MONTHS_TOTAL, dd_override=(meta["max_eq_dd_usc"], meta["max_eq_dd_pct"]))
                st_h1 = summarize_trades([t for t in trs if t.entry_time_msc < HALF_SPLIT_TS * 1000], MONTHS_HALF)
                st_h2 = summarize_trades([t for t in trs if t.entry_time_msc >= HALF_SPLIT_TS * 1000], MONTHS_HALF)
                ok = (st_h1["pf"] >= 1.15) and (st_h2["pf"] >= 1.15) and (st_f["pf2"] >= 1.10) and (st_f["dd_p"] <= 25.0)
                print(
                    f"  {tag:22s} [{d_ms:3d}ms] n={st_f['trades']:3d} ({st_f['tr_mo']:4.1f}/mo) | WR={st_f['wr']:4.1f}% | "
                    f"Hold={st_f['hold_avg_h']:.1f}h/{st_f['hold_med_h']:.1f}h | Sp%W={st_f['sp_avgwin']:4.2f}% | "
                    f"PF={st_f['pf']:.3f} (ex1={st_f['pf1']:.3f}, ex2={st_f['pf2']:.3f}, 0sp={st_f['pf0']:.3f}) | "
                    f"H1={st_h1['pf']:.3f} H2={st_h2['pf']:.3f} | DD={st_f['dd_p']:5.2f}% | "
                    f"S2Corr={ov['daily_r_corr_all']:+.3f} Ov={ov['time_ov_pct']:.1f}% | {'PASS' if ok else 'FAIL'}"
                )
    finally:
        jpy_store.close()

    md = build_report(results, len(s2_live), xau_ticks, jpy_ticks)
    args.report_out.parent.mkdir(parents=True, exist_ok=True)
    args.report_out.write_text(md, encoding="utf-8")
    print(f"\nSaved report -> {args.report_out}")


if __name__ == "__main__":
    main()
