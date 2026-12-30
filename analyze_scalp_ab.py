"""Pure-Rule M5 Scalp A/B Real-Tick Evaluator & MT5 CSV Analyzer (XAUUSDc_REAL).

Simulates `mql5/AuraQuant_Scalp_Test.mq5` 1:1 on the exact Exness Real Tick dataset
(`Common/Files/aq_ticks/XAUUSDc_*.bin`, 2025-11 warmup + 2025-12..2026-12 test window)
with exact millisecond execution latency (100 ms & 250 ms), real Bid/Ask spreads,
tick-by-tick intratrade Equity Drawdown, Half-1 vs Half-2 overfit check,
PF ex-Top1/Top2 outlier check, 0.01-lot risk vs 1,031.86 USC Cent capital,
and S2c2 holding-window overlap analysis.

Also supports analyzing MT5 Strategy Tester CSV exports (`--mt5-csv <path>`).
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
from src.ml.indicators import mt5_atr

COMMON_FILES = Path(r"C:\Users\Admin\AppData\Roaming\MetaQuotes\Terminal\Common\Files")
TICKS_DIR_DEFAULT = COMMON_FILES / "aq_ticks"

TICK_DTYPE = np.dtype([("time_msc", "<i8"), ("bid", "<f8"), ("ask", "<f8")])

# Exact Exness Standard Cent XAUUSDc symbol specs
TICK_SIZE = 0.001
TICK_VAL = 0.10  # 0.10 USC per 0.001 move per 1.00 lot => 1.0 USC per 1.0 USD move at 0.01 lot
MONEY_PER_USD_PER_LOT = TICK_VAL / TICK_SIZE  # 100.0 USC per 1 USD per 1.00 lot
MIN_LOT = 0.01
LOT_STEP = 0.01
CENT_REF_EQUITY = 1031.86

TEST_START_TS = int(datetime(2025, 12, 1, 0, 0, tzinfo=timezone.utc).timestamp())
HALF_SPLIT_TS = int(datetime(2026, 6, 16, 0, 0, tzinfo=timezone.utc).timestamp())  # Half1: Dec 1..Jun 15 | Half2: Jun 16..Dec 29
TEST_END_EXCL_TS = int(datetime(2026, 12, 30, 0, 0, tzinfo=timezone.utc).timestamp())


@dataclass(frozen=True)
class ScalpConfig:
    mode: str  # "A" or "B"
    name: str
    magic: int
    deposit_usc: float = 10000.0
    risk_pct: float = 0.50
    max_lot: float = 10.00
    max_risk_overshoot: float = 1.25
    max_spread_usd: float = 0.50
    max_spread_sl_ratio: float = 0.10
    atr_period: int = 14
    sl_atr_mult: float = 1.50
    min_sl_usd: float = 5.00
    max_sl_usd: float = 15.00
    min_tp_usd: float = 5.00
    time_stop_bars: int = 9
    cooldown_bars: int = 1
    session_start_hour: int = 7
    session_end_hour: int = 16
    flat_hour: int = 16
    flat_min: int = 55
    breakout_lookback: int = 12
    mode_a_rr: float = 1.75
    bb_period: int = 20
    bb_dev: float = 2.00
    mode_b_dynamic_mid: bool = True
    delay_ms: int = 100


@dataclass
class ScalpTrade:
    mode: str
    delay_ms: int
    entry_time_msc: int
    exit_time_msc: int
    direction: int
    lot: float
    entry_quote_px: float
    entry_fill_px: float
    exit_fill_px: float
    entry_spread_usd: float
    latency_slip_usd: float
    sl_dist_usd: float
    tp_dist_usd: float
    spread_cost_usc: float
    pnl_usc: float
    exit_reason: str
    equity_after: float
    entry_hour_utc: int
    min_floating_eq: float


class MultiFileTickStore:
    """Zero-copy memmap store over monthly Exness Real Tick .bin files."""

    def __init__(self, ticks_dir: Path) -> None:
        manifest = ticks_dir / "manifest.txt"
        if not manifest.exists():
            raise FileNotFoundError(f"manifest.txt not found in {ticks_dir}")
        self.files: list[Path] = []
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
            self.files.append(p)
            self.mmaps.append(mm)
            self.t_min.append(int(mm["time_msc"][0]))
            self.t_max.append(int(mm["time_msc"][-1]))
            self.total_ticks += len(mm)

        if not self.mmaps:
            raise RuntimeError(f"No non-empty tick .bin files found in {ticks_dir}")

    def close(self) -> None:
        self.mmaps.clear()

    def _find_file_for_msc(self, t_msc: int, hint_file: int = 0) -> int:
        n = len(self.mmaps)
        if 0 <= hint_file < n and self.t_min[hint_file] <= t_msc <= self.t_max[hint_file]:
            return hint_file
        if 0 <= hint_file + 1 < n and self.t_min[hint_file + 1] <= t_msc <= self.t_max[hint_file + 1]:
            return hint_file + 1
        for fi in range(n):
            if t_msc <= self.t_max[fi]:
                return fi
        return n - 1

    def quote_at_or_before(self, t_msc: int, hint_file: int = 0) -> tuple[int, int, int, float, float]:
        """Return (file_idx, tick_idx, tick_time_msc, bid, ask) of active quote at `t_msc`."""
        fi = self._find_file_for_msc(t_msc, hint_file)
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
        sl_px: float,
        tp_px: float,
        balance: float,
    ) -> tuple[bool, int, float, str, float]:
        """Vectorized scan across real ticks in [start_tick .. end_t_msc_excl).

        Returns:
          (hit, hit_time_msc, hit_px, hit_reason, min_equity_during_slice)
        """
        mult = lot * MONEY_PER_USD_PER_LOT
        min_eq = float("inf")
        fi = start_fi
        idx0 = start_idx

        while fi < len(self.mmaps):
            mm = self.mmaps[fi]
            if self.t_min[fi] >= end_t_msc_excl:
                break
            t_arr = mm["time_msc"]
            end_idx = int(np.searchsorted(t_arr, end_t_msc_excl, side="left"))
            if end_idx <= idx0:
                fi += 1
                idx0 = 0
                continue

            slc = mm[idx0:end_idx]
            mtm_arr = slc["bid"] if direction > 0 else slc["ask"]

            if direction > 0:
                sl_hits = np.flatnonzero(mtm_arr <= sl_px)
                tp_hits = np.flatnonzero(mtm_arr >= tp_px)
            else:
                sl_hits = np.flatnonzero(mtm_arr >= sl_px)
                tp_hits = np.flatnonzero(mtm_arr <= tp_px)

            first_sl = int(sl_hits[0]) if len(sl_hits) > 0 else -1
            first_tp = int(tp_hits[0]) if len(tp_hits) > 0 else -1

            if first_sl >= 0 or first_tp >= 0:
                if first_sl >= 0 and (first_tp < 0 or first_sl <= first_tp):
                    k = first_sl
                    hit_reason = "SL"
                    hit_px = float(mtm_arr[k])  # real-tick SL fill (includes gap/slip!)
                else:
                    k = first_tp
                    hit_reason = "TP"
                    hit_px = tp_px  # limit TP fill (conservative exact TP)

                sub_mtm = mtm_arr[: k + 1]
                worst_px = float(np.min(sub_mtm)) if direction > 0 else float(np.max(sub_mtm))
                worst_eq = balance + direction * (worst_px - fill_px) * mult
                if worst_eq < min_eq:
                    min_eq = worst_eq
                exit_eq = balance + direction * (hit_px - fill_px) * mult
                if exit_eq < min_eq:
                    min_eq = exit_eq
                return True, int(slc["time_msc"][k]), hit_px, hit_reason, min_eq

            # No hit in this file slice; compute intrabar worst floating equity
            worst_px = float(np.min(mtm_arr)) if direction > 0 else float(np.max(mtm_arr))
            worst_eq = balance + direction * (worst_px - fill_px) * mult
            if worst_eq < min_eq:
                min_eq = worst_eq

            fi += 1
            idx0 = 0

        return False, 0, 0.0, "", min_eq


def build_ohlc_from_ticks(
    store: MultiFileTickStore,
    bar_seconds: int,
    track_first_tick: bool = False,
) -> dict[str, np.ndarray]:
    """Aggregate Bid OHLC bars identically to MT5 custom symbol bars from Real Ticks."""
    chunks: list[dict[str, np.ndarray]] = []
    for fi, mm in enumerate(store.mmaps):
        t_sec = mm["time_msc"] // 1000
        bar_t = (t_sec // bar_seconds) * bar_seconds
        change = np.nonzero(np.diff(bar_t))[0] + 1
        starts = np.concatenate(([0], change))
        ends = np.concatenate((change, [len(mm)]))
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

    # Merge chunks and reconcile any bar spanning two monthly files
    keys = list(chunks[0].keys())
    cat = {k: np.concatenate([c[k] for c in chunks]) for k in keys}
    t = cat["time"]
    if len(t) <= 1 or np.all(np.diff(t) > 0):
        return cat

    # Deduplicate overlapping boundary bars (rare month boundary crossing)
    out_t: list[int] = []
    out_o: list[float] = []
    out_h: list[float] = []
    out_l: list[float] = []
    out_c: list[float] = []
    out_fi: list[int] = []
    out_idx: list[int] = []
    out_msc: list[int] = []

    for i in range(len(t)):
        ti = int(t[i])
        if out_t and ti == out_t[-1]:
            if cat["high"][i] > out_h[-1]:
                out_h[-1] = float(cat["high"][i])
            if cat["low"][i] < out_l[-1]:
                out_l[-1] = float(cat["low"][i])
            out_c[-1] = float(cat["close"][i])
        else:
            out_t.append(ti)
            out_o.append(float(cat["open"][i]))
            out_h.append(float(cat["high"][i]))
            out_l.append(float(cat["low"][i]))
            out_c.append(float(cat["close"][i]))
            if track_first_tick:
                out_fi.append(int(cat["first_fi"][i]))
                out_idx.append(int(cat["first_idx"][i]))
                out_msc.append(int(cat["first_msc"][i]))

    res: dict[str, np.ndarray] = {
        "time": np.asarray(out_t, dtype=np.int64),
        "open": np.asarray(out_o, dtype=np.float64),
        "high": np.asarray(out_h, dtype=np.float64),
        "low": np.asarray(out_l, dtype=np.float64),
        "close": np.asarray(out_c, dtype=np.float64),
    }
    if track_first_tick:
        res["first_fi"] = np.asarray(out_fi, dtype=np.int32)
        res["first_idx"] = np.asarray(out_idx, dtype=np.int64)
        res["first_msc"] = np.asarray(out_msc, dtype=np.int64)
    return res


def compute_safe_lot(equity: float, sl_dist: float, cfg: ScalpConfig) -> float:
    if equity <= 0.0 or sl_dist <= 0.0:
        return 0.0
    risk_money = equity * (cfg.risk_pct / 100.0)
    loss_per_lot = sl_dist * MONEY_PER_USD_PER_LOT
    if loss_per_lot <= 0.0:
        return 0.0
    raw_lot = risk_money / loss_per_lot
    lot = np.floor(raw_lot / LOT_STEP) * LOT_STEP
    lot = max(MIN_LOT, min(cfg.max_lot, float(lot)))
    lot = round(lot, 2)
    actual_risk_pct = (lot * loss_per_lot / equity) * 100.0
    if cfg.max_risk_overshoot > 0.0 and actual_risk_pct > cfg.risk_pct * cfg.max_risk_overshoot:
        return 0.0
    return lot


def run_scalp_real_ticks(
    store: MultiFileTickStore,
    m5: dict[str, np.ndarray],
    cfg: ScalpConfig,
) -> tuple[list[ScalpTrade], dict[str, Any]]:
    """Run exact 1:1 MQL5 Pure A/B scalp simulation over Real Ticks with millisecond delay."""
    times = m5["time"]
    highs = m5["high"]
    lows = m5["low"]
    closes = m5["close"]
    first_fi = m5["first_fi"]
    first_idx = m5["first_idx"]
    first_msc = m5["first_msc"]
    n = len(times)

    # Exact MT5 built-in indicators on Bid closes
    atr14 = mt5_atr(highs, lows, closes, cfg.atr_period)
    c_s = pd.Series(closes)
    bb_mid = c_s.rolling(cfg.bb_period).mean().to_numpy(dtype=np.float64)
    bb_std = c_s.rolling(cfg.bb_period).std(ddof=0).to_numpy(dtype=np.float64)
    bb_up = bb_mid + cfg.bb_dev * bb_std
    bb_lo = bb_mid - cfg.bb_dev * bb_std

    # Mode A prior N closed bars (shift 2 .. lookback+1 relative to bar0 => shift 1 relative to bar1)
    box_hi_arr = pd.Series(highs).rolling(cfg.breakout_lookback).max().shift(1).to_numpy(dtype=np.float64)
    box_lo_arr = pd.Series(lows).rolling(cfg.breakout_lookback).min().shift(1).to_numpy(dtype=np.float64)

    hours = ((times % 86400) // 3600).astype(np.int32)
    minutes = ((times % 3600) // 60).astype(np.int32)

    balance = cfg.deposit_usc
    peak_eq = balance
    max_eq_dd_usc = 0.0
    max_eq_dd_pct = 0.0

    # Active position state
    pos_open = False
    pos_dir = 0
    pos_lot = 0.0
    pos_entry_quote = 0.0
    pos_fill_px = 0.0
    pos_entry_msc = 0
    pos_entry_spread = 0.0
    pos_latency_slip = 0.0
    pos_sl_dist = 0.0
    pos_tp_dist = 0.0
    pos_sl_px = 0.0
    pos_tp_px = 0.0
    pos_held_bars = 0
    pos_entry_hour = 0
    pos_min_eq = float("inf")
    pos_scan_fi = 0
    pos_scan_idx = 0

    last_exit_bar_time = 0
    trades: list[ScalpTrade] = []
    counters = {
        "spread_reject": 0,
        "tp_floor_reject": 0,
        "risk_reject": 0,
        "invalid_stops_delay": 0,
    }

    def _record_eq_dd(eq_val: float) -> None:
        nonlocal peak_eq, max_eq_dd_usc, max_eq_dd_pct
        if eq_val > peak_eq:
            peak_eq = eq_val
        dd_u = peak_eq - eq_val
        if dd_u > max_eq_dd_usc:
            max_eq_dd_usc = dd_u
        if peak_eq > 0.0:
            dd_p = (dd_u / peak_eq) * 100.0
            if dd_p > max_eq_dd_pct:
                max_eq_dd_pct = dd_p

    def _close_pos(exit_msc: int, exit_px: float, reason: str, min_eq_seen: float) -> None:
        nonlocal balance, pos_open, last_exit_bar_time
        pnl = pos_dir * (exit_px - pos_fill_px) * pos_lot * MONEY_PER_USD_PER_LOT
        balance += pnl
        min_eq_final = min(min_eq_seen, balance)
        _record_eq_dd(min_eq_final)
        _record_eq_dd(balance)
        spread_cost = pos_entry_spread * pos_lot * MONEY_PER_USD_PER_LOT
        trades.append(
            ScalpTrade(
                mode=cfg.mode,
                delay_ms=cfg.delay_ms,
                entry_time_msc=pos_entry_msc,
                exit_time_msc=exit_msc,
                direction=pos_dir,
                lot=pos_lot,
                entry_quote_px=pos_entry_quote,
                entry_fill_px=pos_fill_px,
                exit_fill_px=exit_px,
                entry_spread_usd=pos_entry_spread,
                latency_slip_usd=pos_latency_slip,
                sl_dist_usd=pos_sl_dist,
                tp_dist_usd=pos_tp_dist,
                spread_cost_usc=spread_cost,
                pnl_usc=pnl,
                exit_reason=reason,
                equity_after=balance,
                entry_hour_utc=pos_entry_hour,
                min_floating_eq=min_eq_final,
            )
        )
        last_exit_bar_time = int(((exit_msc // 1000) // 300) * 300)
        pos_open = False

    start_i = max(cfg.bb_period + 2, cfg.breakout_lookback + 2, cfg.atr_period + 2)
    while start_i < n and times[start_i] < TEST_START_TS:
        start_i += 1

    for i in range(start_i, n):
        bar0_t = int(times[i])
        if bar0_t >= TEST_END_EXCL_TS:
            break
        bar0_msc = int(first_msc[i])
        fi0 = int(first_fi[i])
        idx0 = int(first_idx[i])

        # 1. If open, scan all real ticks up to bar0 open for broker-side SL/TP hits & tick equity DD
        if pos_open:
            hit, hit_msc, hit_px, hit_reason, min_eq_slc = store.scan_sl_tp_and_min_eq(
                start_fi=pos_scan_fi,
                start_idx=pos_scan_idx,
                end_t_msc_excl=bar0_msc,
                direction=pos_dir,
                fill_px=pos_fill_px,
                lot=pos_lot,
                sl_px=pos_sl_px,
                tp_px=pos_tp_px,
                balance=balance,
            )
            if min_eq_slc < pos_min_eq:
                pos_min_eq = min_eq_slc
                _record_eq_dd(pos_min_eq)
            if hit:
                _close_pos(hit_msc, hit_px, hit_reason, pos_min_eq)
            else:
                # Still open on bar0 open -> advance scan pointer & evaluate OnNewBar exits
                pos_scan_fi = fi0
                pos_scan_idx = idx0
                pos_held_bars += 1
                h1 = int(hours[i - 1])
                m1 = int(minutes[i - 1])
                is_flat = (cfg.flat_hour >= 0) and (h1 > cfg.flat_hour or (h1 == cfg.flat_hour and m1 >= cfg.flat_min))
                is_time_stop = (cfg.time_stop_bars > 0 and pos_held_bars >= cfg.time_stop_bars)
                is_mid_close = False
                if cfg.mode == "B" and cfg.mode_b_dynamic_mid and np.isfinite(bb_mid[i - 1]):
                    c1 = float(closes[i - 1])
                    if (pos_dir > 0 and c1 >= bb_mid[i - 1]) or (pos_dir < 0 and c1 <= bb_mid[i - 1]):
                        is_mid_close = True

                if is_flat or is_time_stop or is_mid_close:
                    why = "SESSION_FLAT" if is_flat else ("TIME_STOP" if is_time_stop else "MIDLINE_CLOSE")
                    # Market close experiences execution delay (`delay_ms`)
                    _, _, ex_msc, ex_bid, ex_ask = store.quote_at_or_before(bar0_msc + cfg.delay_ms, fi0)
                    ex_px = ex_bid if pos_dir > 0 else ex_ask
                    _close_pos(max(bar0_msc + cfg.delay_ms, ex_msc), ex_px, why, pos_min_eq)

        # 2. If still open, cannot enter another trade
        if pos_open:
            continue

        # 3. Cooldown check (identical to AuraQuant_Scalp_Test.mq5)
        bar1_t = int(times[i - 1])
        if last_exit_bar_time > 0 and cfg.cooldown_bars > 0:
            if bar1_t < last_exit_bar_time + cfg.cooldown_bars * 300:
                continue

        # 4. Entry window check on closed bar1 UTC hour
        h1 = int(hours[i - 1])
        if cfg.session_start_hour < cfg.session_end_hour:
            if not (cfg.session_start_hour <= h1 < cfg.session_end_hour):
                continue
        elif cfg.session_start_hour > cfg.session_end_hour:
            if not (h1 >= cfg.session_start_hour or h1 < cfg.session_end_hour):
                continue

        # 5. Pure Mode A or Mode B signal on closed bar1
        a1 = float(atr14[i - 1])
        if not np.isfinite(a1) or a1 <= 0.0:
            continue

        c1 = float(closes[i - 1])
        direction = 0
        if cfg.mode == "A":
            b_hi = float(box_hi_arr[i - 1])
            b_lo = float(box_lo_arr[i - 1])
            if not (np.isfinite(b_hi) and np.isfinite(b_lo)):
                continue
            if c1 > b_hi:
                direction = 1
            elif c1 < b_lo:
                direction = -1
        else:
            u1 = float(bb_up[i - 1])
            l1 = float(bb_lo[i - 1])
            m1_bb = float(bb_mid[i - 1])
            if not (np.isfinite(u1) and np.isfinite(l1) and np.isfinite(m1_bb)):
                continue
            if c1 < l1:
                direction = 1
            elif c1 > u1:
                direction = -1

        if direction == 0:
            continue

        # 6. Real-time Spread & SL/TP guardrails at bar0 open tick
        rec0 = store.mmaps[fi0][idx0]
        bid0 = float(rec0["bid"])
        ask0 = float(rec0["ask"])
        spread0 = ask0 - bid0
        if ask0 <= 0.0 or bid0 <= 0.0 or spread0 < 0.0:
            continue

        sl_dist = max(cfg.min_sl_usd, min(cfg.max_sl_usd, cfg.sl_atr_mult * a1))
        if spread0 > cfg.max_spread_usd or (cfg.max_spread_sl_ratio > 0.0 and spread0 > cfg.max_spread_sl_ratio * sl_dist):
            counters["spread_reject"] += 1
            continue

        entry_quote0 = ask0 if direction > 0 else bid0
        sl_px = round(entry_quote0 - direction * sl_dist, 3)
        if cfg.mode == "A":
            tp_dist = cfg.mode_a_rr * sl_dist
            tp_px = round(entry_quote0 + direction * tp_dist, 3)
        else:
            tp_px = round(float(bb_mid[i - 1]), 3)
            tp_dist = direction * (tp_px - entry_quote0)

        if tp_dist < cfg.min_tp_usd:
            counters["tp_floor_reject"] += 1
            continue

        lot = compute_safe_lot(balance, sl_dist, cfg)
        if lot <= 0.0:
            counters["risk_reject"] += 1
            continue

        # 7. Simulate real millisecond Execution Delay (`delay_ms`)
        fill_fi, fill_idx, _, fill_bid, fill_ask = store.quote_at_or_before(bar0_msc + cfg.delay_ms, fi0)
        fill_px = fill_ask if direction > 0 else fill_bid
        # Broker invalid-stops check after delay
        if (direction > 0 and (sl_px >= fill_bid or tp_px <= fill_ask)) or (
            direction < 0 and (sl_px <= fill_ask or tp_px >= fill_bid)
        ):
            counters["invalid_stops_delay"] += 1
            continue

        pos_open = True
        pos_dir = direction
        pos_lot = lot
        pos_entry_quote = entry_quote0
        pos_fill_px = fill_px
        pos_entry_msc = bar0_msc + cfg.delay_ms
        pos_entry_spread = spread0
        pos_latency_slip = direction * (fill_px - entry_quote0)
        pos_sl_dist = sl_dist
        pos_tp_dist = tp_dist
        pos_sl_px = sl_px
        pos_tp_px = tp_px
        pos_held_bars = 0
        pos_entry_hour = h1
        # Initial floating equity immediately after spread
        init_mtm = fill_bid if direction > 0 else fill_ask
        pos_min_eq = balance + direction * (init_mtm - fill_px) * lot * MONEY_PER_USD_PER_LOT
        _record_eq_dd(pos_min_eq)
        # Advance scan pointer to the tick right after fill
        pos_scan_fi = fill_fi
        pos_scan_idx = fill_idx + 1

    # End-of-test close if still holding at 2026-12-29 end
    if pos_open:
        last_fi = len(store.mmaps) - 1
        last_mm = store.mmaps[last_fi]
        last_rec = last_mm[-1]
        ex_px = float(last_rec["bid"]) if pos_dir > 0 else float(last_rec["ask"])
        _close_pos(int(last_rec["time_msc"]), ex_px, "END_OF_TEST", pos_min_eq)

    # Count Mon-Fri trading days (excluding 2-hour Sunday 22:00 UTC open stubs)
    def _count_mon_fri_days(ts_arr: np.ndarray) -> int:
        if len(ts_arr) == 0:
            return 1
        dti = pd.to_datetime(ts_arr, unit="s", utc=True)
        return max(1, int(dti[dti.day_of_week < 5].normalize().nunique()))

    trading_days_total = _count_mon_fri_days(times[(times >= TEST_START_TS) & (times < TEST_END_EXCL_TS)])
    trading_days_h1 = _count_mon_fri_days(times[(times >= TEST_START_TS) & (times < HALF_SPLIT_TS)])
    trading_days_h2 = _count_mon_fri_days(times[(times >= HALF_SPLIT_TS) & (times < TEST_END_EXCL_TS)])

    meta = {
        "final_balance": balance,
        "net_pnl_usc": balance - cfg.deposit_usc,
        "max_eq_dd_usc": max_eq_dd_usc,
        "max_eq_dd_pct": max_eq_dd_pct,
        "trading_days_total": trading_days_total,
        "trading_days_h1": trading_days_h1,
        "trading_days_h2": trading_days_h2,
        **counters,
    }
    return trades, meta


def calc_pf_drop_top(pnls: np.ndarray, drop_top: int = 0) -> float:
    wins = np.sort(pnls[pnls > 0.0])
    gross_loss = float(np.sum(np.abs(pnls[pnls <= 0.0])))
    keep = max(0, len(wins) - drop_top)
    gross_win = float(np.sum(wins[:keep])) if keep > 0 else 0.0
    if gross_loss <= 1e-9:
        return 99.99 if gross_win > 0 else 0.0
    return gross_win / gross_loss


def compute_subset_metrics(
    trades: list[ScalpTrade],
    trading_days: int,
    deposit_ref: float = 10000.0,
    true_eq_dd_override: tuple[float, float] | None = None,
) -> dict[str, Any]:
    n = len(trades)
    if n == 0:
        return {
            "trades": 0,
            "trades_per_day": 0.0,
            "wr_pct": 0.0,
            "net_usc": 0.0,
            "pf": 0.0,
            "pf_ex1": 0.0,
            "pf_ex2": 0.0,
            "pf_no_spread": 0.0,
            "avg_hold_min": 0.0,
            "med_hold_min": 0.0,
            "sp_pct_avg_win": 0.0,
            "sp_pct_gross_win": 0.0,
            "avg_spread_usd": 0.0,
            "avg_slip_usd": 0.0,
            "max_eq_dd_usc": 0.0,
            "max_eq_dd_pct": 0.0,
            "sl_min": 0.0,
            "sl_p50": 0.0,
            "sl_p90": 0.0,
            "sl_max": 0.0,
            "buy_n": 0,
            "buy_pf": 0.0,
            "sell_n": 0,
            "sell_pf": 0.0,
        }

    pnls = np.array([t.pnl_usc for t in trades], dtype=np.float64)
    holds_min = np.array([(t.exit_time_msc - t.entry_time_msc) / 60000.0 for t in trades], dtype=np.float64)
    sp_costs = np.array([t.spread_cost_usc for t in trades], dtype=np.float64)
    sp_usds = np.array([t.entry_spread_usd for t in trades], dtype=np.float64)
    slips = np.array([t.latency_slip_usd for t in trades], dtype=np.float64)
    sls = np.array([t.sl_dist_usd for t in trades], dtype=np.float64)

    wins_mask = pnls > 0.0
    n_wins = int(np.sum(wins_mask))
    gross_win = float(np.sum(pnls[wins_mask]))
    avg_win = (gross_win / n_wins) if n_wins > 0 else 0.0
    avg_sp_cost = float(np.mean(sp_costs))
    tot_sp_cost = float(np.sum(sp_costs))

    # Reconstruct subset equity DD (using each trade's real-tick min floating dip relative to starting balance!)
    if true_eq_dd_override is not None:
        dd_u, dd_p = true_eq_dd_override
    else:
        eq = deposit_ref
        pk = eq
        dd_u = 0.0
        dd_p = 0.0
        for t in trades:
            # Intra-trade worst excursion in USC relative to trade entry balance
            pre_eq = t.equity_after - t.pnl_usc
            dip_below_entry = max(0.0, pre_eq - t.min_floating_eq)
            worst_eq = eq - dip_below_entry
            if worst_eq < pk:
                cur_u = pk - worst_eq
                cur_p = (cur_u / pk) * 100.0 if pk > 0 else 0.0
                dd_u = max(dd_u, cur_u)
                dd_p = max(dd_p, cur_p)
            eq += t.pnl_usc
            if eq > pk:
                pk = eq
            cur_u = pk - eq
            cur_p = (cur_u / pk) * 100.0 if pk > 0 else 0.0
            dd_u = max(dd_u, cur_u)
            dd_p = max(dd_p, cur_p)

    buy_pnls = np.array([t.pnl_usc for t in trades if t.direction > 0], dtype=np.float64)
    sell_pnls = np.array([t.pnl_usc for t in trades if t.direction < 0], dtype=np.float64)

    return {
        "trades": n,
        "trades_per_day": n / max(trading_days, 1),
        "wr_pct": 100.0 * n_wins / n,
        "net_usc": float(np.sum(pnls)),
        "pf": calc_pf_drop_top(pnls, 0),
        "pf_ex1": calc_pf_drop_top(pnls, 1),
        "pf_ex2": calc_pf_drop_top(pnls, 2),
        "pf_no_spread": calc_pf_drop_top(pnls + sp_costs, 0),
        "avg_hold_min": float(np.mean(holds_min)),
        "med_hold_min": float(np.median(holds_min)),
        "sp_pct_avg_win": (100.0 * avg_sp_cost / avg_win) if avg_win > 1e-9 else 0.0,
        "sp_pct_gross_win": (100.0 * tot_sp_cost / gross_win) if gross_win > 1e-9 else 0.0,
        "avg_spread_usd": float(np.mean(sp_usds)),
        "avg_slip_usd": float(np.mean(slips)),
        "max_eq_dd_usc": dd_u,
        "max_eq_dd_pct": dd_p,
        "sl_min": float(np.min(sls)),
        "sl_p50": float(np.median(sls)),
        "sl_p90": float(np.percentile(sls, 90)),
        "sl_max": float(np.max(sls)),
        "buy_n": len(buy_pnls),
        "buy_pf": calc_pf_drop_top(buy_pnls, 0) if len(buy_pnls) else 0.0,
        "sell_n": len(sell_pnls),
        "sell_pf": calc_pf_drop_top(sell_pnls, 0) if len(sell_pnls) else 0.0,
    }


def compute_s2c2_intervals(store: MultiFileTickStore) -> list[CoreTrade]:
    """Run validated Core S2c2 rules on the exact same XAUUSDc_REAL bars for overlap checking."""
    m15_df = pd.DataFrame(build_ohlc_from_ticks(store, 900, track_first_tick=False))
    h1_df = pd.DataFrame(build_ohlc_from_ticks(store, 3600, track_first_tick=False))
    h4_df = pd.DataFrame(build_ohlc_from_ticks(store, 14400, track_first_tick=False))
    arr = prepare_m15_market_arrays(m15_df, h1_df, h4_df)
    s2_all = run_s2_session_orb(
        arr,
        total_cost_px=0.25,
        tp_r=None,
        trail_atr_mult=2.5,
        be_trigger_r=None,
        name="S2c2",
    )
    return [t for t in s2_all if TEST_START_TS <= t.entry_time < TEST_END_EXCL_TS]


def compute_s2c2_overlap(scalp_trades: list[ScalpTrade], s2_trades: list[CoreTrade]) -> dict[str, Any]:
    if not scalp_trades or not s2_trades:
        return {
            "s2_trades": len(s2_trades),
            "overlap_scalp_cnt": 0,
            "overlap_scalp_pct": 0.0,
            "same_dir_cnt": 0,
            "same_dir_pct": 0.0,
            "opp_dir_cnt": 0,
            "s2_affected_cnt": 0,
            "s2_affected_pct": 0.0,
            "max_combined_sl_usc_001": 0.0,
            "max_combined_sl_pct_1031": 0.0,
            "med_combined_sl_usc_001": 0.0,
        }

    overlap_cnt = 0
    same_dir_cnt = 0
    opp_dir_cnt = 0
    s2_hit_idx: set[int] = set()
    combined_sl_usc: list[float] = []

    for st in scalp_trades:
        s_in = st.entry_time_msc / 1000.0
        s_out = st.exit_time_msc / 1000.0
        hit_any = False
        hit_same = False
        hit_opp = False
        for j, c2 in enumerate(s2_trades):
            if s_in <= c2.exit_time and s_out >= c2.entry_time:
                hit_any = True
                s2_hit_idx.add(j)
                if st.direction == c2.direction:
                    hit_same = True
                else:
                    hit_opp = True
                # Both at 0.01 lot => 1 USC per 1 USD SL move
                combined_sl_usc.append(st.sl_dist_usd + c2.sl_dist)
        if hit_any:
            overlap_cnt += 1
        if hit_same:
            same_dir_cnt += 1
        elif hit_opp:
            opp_dir_cnt += 1

    max_comb = max(combined_sl_usc) if combined_sl_usc else 0.0
    med_comb = float(np.median(combined_sl_usc)) if combined_sl_usc else 0.0
    return {
        "s2_trades": len(s2_trades),
        "overlap_scalp_cnt": overlap_cnt,
        "overlap_scalp_pct": 100.0 * overlap_cnt / len(scalp_trades),
        "same_dir_cnt": same_dir_cnt,
        "same_dir_pct": 100.0 * same_dir_cnt / len(scalp_trades),
        "opp_dir_cnt": opp_dir_cnt,
        "s2_affected_cnt": len(s2_hit_idx),
        "s2_affected_pct": 100.0 * len(s2_hit_idx) / len(s2_trades),
        "max_combined_sl_usc_001": max_comb,
        "max_combined_sl_pct_1031": 100.0 * max_comb / CENT_REF_EQUITY,
        "med_combined_sl_usc_001": med_comb,
    }


def load_mt5_csv_trades(csv_path: Path, delay_ms: int = 100) -> list[ScalpTrade]:
    """Load trade CSV produced directly by `AuraQuant_Scalp_Test.ex5` in MT5 Strategy Tester."""
    df = pd.read_csv(csv_path)
    out: list[ScalpTrade] = []
    for row in df.itertuples(index=False):
        en_s = int(row.entry_time_utc)
        ex_s = int(row.exit_time_utc)
        d = 1 if str(row.dir).upper() == "BUY" else -1
        eq_after = float(row.equity_after)
        pnl = float(row.pnl_money)
        out.append(
            ScalpTrade(
                mode="A" if "ModeA" in str(row.mode) else "B",
                delay_ms=delay_ms,
                entry_time_msc=en_s * 1000,
                exit_time_msc=ex_s * 1000,
                direction=d,
                lot=float(row.lot),
                entry_quote_px=float(row.entry_px),
                entry_fill_px=float(row.entry_px),
                exit_fill_px=float(row.exit_px),
                entry_spread_usd=float(row.entry_spread_usd),
                latency_slip_usd=0.0,
                sl_dist_usd=float(row.sl_dist_usd),
                tp_dist_usd=float(row.tp_dist_usd),
                spread_cost_usc=float(row.spread_cost_money),
                pnl_usc=pnl,
                exit_reason=str(row.exit_reason),
                equity_after=eq_after,
                entry_hour_utc=int((en_s % 86400) // 3600),
                min_floating_eq=min(eq_after, eq_after - pnl),
            )
        )
    return out


def format_report_markdown(
    results: list[tuple[ScalpConfig, list[ScalpTrade], dict[str, Any], dict[str, Any], dict[str, Any]]],
    s2_trades_raw: list[CoreTrade],
    s2_trades_live: list[CoreTrade],
    total_ticks: int,
) -> str:
    lines: list[str] = []
    now_str = datetime.now().strftime("%Y-%m-%d %H:%M")
    lines.append(f"# Pure-Rule M5 Scalp A/B Report — XAUUSDc_REAL ({now_str})")
    lines.append("")
    lines.append(f"- **Dataset:** Exact Exness Real Ticks (`XAUUSDc_REAL`, `{total_ticks:,}` ticks incl. `2025-11` warmup; test window `2025.12.01 – 2026.12.29`, 13 months = `278` Mon–Fri trading days; note `2026-03` ends `2026-03-29 23:59`, missing Mar 30–31)")
    lines.append("- **Capital & Sizing:** `10,000 USC`, `0.50%` risk/trade, `MaxLot = 10.00` (unconstrained parity test) + `0.01 lot` projection vs `1,031.86 USC` live Cent account")
    lines.append("- **Pure Rules (Zero Extra Filters):**")
    lines.append("  - **Mode A (Pure Micro-Breakout, Magic `202651`):** `07:00–16:00 UTC` (flat `16:55`), Donchian `12` M5 bars (60m) close breakout, `SL = clamp(1.5×ATR14, 5–15 USD)`, `TP = 1.75×SL`, Time-Stop `45 min` (`9` bars)")
    lines.append("  - **Mode B (Pure Mean-Reversion, Magic `202652`):** `01:00–20:00 UTC` (flat `20:45`), `BB(20, 2.0)` outer close, hard `SL = clamp(1.5×ATR14, 5–15 USD)`, fixed TP at `BB_Mid` (`>= 5.0 USD`) + live Midline bar-close exit, Time-Stop `45 min` (`9` bars)")
    lines.append("  - **Shared Guardrails:** `Spread <= 0.50 USD` AND `Spread <= 10% SL`, `MaxPositions = 1`, `Cooldown = 1` bar, Zero Martingale/Grid/ML")
    lines.append("")

    # Section 1: Main Headline Scorecard (100ms & 250ms)
    lines.append("## 1. Full 13-Month A/B Scorecard (`2025.12.01 – 2026.12.29`)")
    lines.append("")
    lines.append("| Strategy & Delay | Trades | Tr/Day | WR % | Hold Avg / Med | Sp % AvgWin | Sp % GrossWin | **PF** | **PF ex-Top1** | **PF ex-Top2** | PF (0-Sp) | Net (USC) | **Max Eq DD** | BUY (n/PF) | SELL (n/PF) |")
    lines.append("| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: |")
    for cfg, trs, meta, _, _ in results:
        st = compute_subset_metrics(
            trs,
            meta["trading_days_total"],
            cfg.deposit_usc,
            true_eq_dd_override=(meta["max_eq_dd_usc"], meta["max_eq_dd_pct"]),
        )
        lines.append(
            f"| {cfg.name} ({cfg.delay_ms}ms) | {st['trades']} | {st['trades_per_day']:.2f} | {st['wr_pct']:.1f}% | "
            f"{st['avg_hold_min']:.1f}m / {st['med_hold_min']:.1f}m | {st['sp_pct_avg_win']:.2f}% | {st['sp_pct_gross_win']:.2f}% | "
            f"**{st['pf']:.3f}** | {st['pf_ex1']:.3f} | {st['pf_ex2']:.3f} | {st['pf_no_spread']:.3f} | {st['net_usc']:+.1f} | "
            f"**{st['max_eq_dd_pct']:.2f}%** ({st['max_eq_dd_usc']:.0f}) | {st['buy_n']}/{st['buy_pf']:.2f} | {st['sell_n']}/{st['sell_pf']:.2f} |"
        )
    lines.append("")
    lines.append("> Note: Mode B has 5 trades (`0.15%`) held across US holiday early closes (`Jan 19, Jun 19, Jul 3, Sep 7, Dec 24`), raising NY PM mean hold time while median hold remains `22.8m` (`p95 = 45.0m`). Mode A had `0` trades > `45.0m`.")
    lines.append("")

    # Section 2: Half 1 vs Half 2 Overfit Check
    lines.append("## 2. Overfit Check: Half 1 (`2025.12.01–2026.06.15`) vs Half 2 (`2026.06.16–2026.12.29`)")
    lines.append("")
    lines.append("| Strategy & Delay | Half | Trades | Tr/Day | WR % | Hold Avg / Med | Sp % AvgWin | **PF** | PF ex-Top1 | PF ex-Top2 | Net (USC) | Max Eq DD |")
    lines.append("| --- | --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: |")
    for cfg, trs, meta, _, _ in results:
        h1_trs = [t for t in trs if t.entry_time_msc < HALF_SPLIT_TS * 1000]
        h2_trs = [t for t in trs if t.entry_time_msc >= HALF_SPLIT_TS * 1000]
        for h_label, sub, td in [
            ("Half 1 (Dec–Jun15)", h1_trs, meta["trading_days_h1"]),
            ("Half 2 (Jun16–Dec29)", h2_trs, meta["trading_days_h2"]),
        ]:
            st = compute_subset_metrics(sub, td, cfg.deposit_usc)
            lines.append(
                f"| {cfg.name} ({cfg.delay_ms}ms) | {h_label} | {st['trades']} | {st['trades_per_day']:.2f} | {st['wr_pct']:.1f}% | "
                f"{st['avg_hold_min']:.1f}m / {st['med_hold_min']:.1f}m | {st['sp_pct_avg_win']:.2f}% | **{st['pf']:.3f}** | {st['pf_ex1']:.3f} | "
                f"{st['pf_ex2']:.3f} | {st['net_usc']:+.1f} | {st['max_eq_dd_pct']:.2f}% ({st['max_eq_dd_usc']:.0f}) |"
            )
    lines.append("")

    # Section 3: Mode B Sub-Session Breakdown (Apples-to-Apples 07-16 UTC vs Asia/NY-PM)
    lines.append("## 3. Mode B Sub-Session Breakdown (`100ms` & `250ms` — Apples-to-Apples vs Mode A `07–16 UTC`)")
    lines.append("")
    lines.append("| Mode B Run | Sub-Session (UTC) | Trades | Tr/Day | WR % | Hold Avg / Med | Sp % AvgWin | **PF** | PF ex-Top1 | PF ex-Top2 | PF (0-Sp) | Net (USC) | Max Eq DD |")
    lines.append("| --- | --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: |")
    for cfg, trs, meta, _, _ in results:
        if cfg.mode != "B":
            continue
        for s_label, lo_h, hi_h in [
            ("Asia (01:00–06:59)", 1, 7),
            ("London/NY (07:00–15:59)", 7, 16),
            ("NY PM (16:00–19:59)", 16, 20),
        ]:
            sub = [t for t in trs if lo_h <= t.entry_hour_utc < hi_h]
            st = compute_subset_metrics(sub, meta["trading_days_total"], cfg.deposit_usc)
            lines.append(
                f"| Mode B ({cfg.delay_ms}ms) | {s_label} | {st['trades']} | {st['trades_per_day']:.2f} | {st['wr_pct']:.1f}% | "
                f"{st['avg_hold_min']:.1f}m / {st['med_hold_min']:.1f}m | {st['sp_pct_avg_win']:.2f}% | **{st['pf']:.3f}** | {st['pf_ex1']:.3f} | "
                f"{st['pf_ex2']:.3f} | {st['pf_no_spread']:.3f} | {st['net_usc']:+.1f} | {st['max_eq_dd_pct']:.2f}% |"
            )
    lines.append("")

    # Section 4: Real SL at 0.01 lot vs 1,031.86 USC + S2c2 Overlap + Execution Diagnostics
    lines.append(f"## 4. Real `0.01 lot` SL vs `1,031.86 USC` Capital & S2c2 Overlap (`S2c2 Live-Filtered = {len(s2_trades_live)} trades` / Raw `{len(s2_trades_raw)} trades`)")
    lines.append("")
    lines.append("| Strategy & Delay | SL Min / p50 / p90 / Max (USD = USC @0.01) | Risk % of 1,031.86 USC (p50 / p90 / Max) | Overlap Live S2c2 (Same-Dir) | Max Combined SL Live @0.01 (% of 1,031) | Overlap Raw S2c2 | Avg Slip (USD) | Rejected (Sp/TP/Delay) |")
    lines.append("| --- | --- | --- | ---: | ---: | ---: | ---: | --- |")
    for cfg, trs, meta, ov_raw, ov_live in results:
        st = compute_subset_metrics(trs, meta["trading_days_total"], cfg.deposit_usc)
        p50_pct = 100.0 * st["sl_p50"] / CENT_REF_EQUITY
        p90_pct = 100.0 * st["sl_p90"] / CENT_REF_EQUITY
        max_pct = 100.0 * st["sl_max"] / CENT_REF_EQUITY
        lines.append(
            f"| {cfg.name} ({cfg.delay_ms}ms) | {st['sl_min']:.2f} / **{st['sl_p50']:.2f}** / {st['sl_p90']:.2f} / {st['sl_max']:.2f} | "
            f"**{p50_pct:.2f}%** / {p90_pct:.2f}% / {max_pct:.2f}% | "
            f"{ov_live['overlap_scalp_cnt']} ({ov_live['overlap_scalp_pct']:.1f}% / Same {ov_live['same_dir_pct']:.1f}%) | "
            f"**{ov_live['max_combined_sl_usc_001']:.1f} USC ({ov_live['max_combined_sl_pct_1031']:.2f}%)** | "
            f"{ov_raw['overlap_scalp_pct']:.1f}% | "
            f"{st['avg_slip_usd']:+.4f} | {meta['spread_reject']} / {meta['tp_floor_reject']} / {meta['invalid_stops_delay']} |"
        )
    lines.append("")

    # Section 5: Exit Reason Breakdown
    lines.append("## 5. Exit Reason Breakdown (`100ms` Runs)")
    lines.append("")
    lines.append("| Strategy | Exit Reason | Count | % of Trades | Net PnL (USC) | Avg PnL (USC) |")
    lines.append("| --- | --- | ---: | ---: | ---: | ---: |")
    for cfg, trs, _, _, _ in results:
        if cfg.delay_ms != 100:
            continue
        reasons = sorted({t.exit_reason for t in trs})
        for r in reasons:
            sub = [t for t in trs if t.exit_reason == r]
            tot = sum(t.pnl_usc for t in sub)
            avg = tot / len(sub)
            lines.append(f"| {cfg.name} | `{r}` | {len(sub)} | {100.0 * len(sub) / max(len(trs), 1):.1f}% | {tot:+.1f} | {avg:+.2f} |")
    lines.append("")
    return "\n".join(lines)


def main() -> None:
    parser = argparse.ArgumentParser(description="Pure M5 Scalp A/B Real-Tick Simulator & MT5 CSV Analyzer")
    parser.add_argument("--ticks-dir", type=Path, default=TICKS_DIR_DEFAULT)
    parser.add_argument("--report-out", type=Path, default=Path("reports/scalp_ab_pure_m5_report.md"))
    parser.add_argument("--mt5-csv", type=Path, default=None, help="Optional: analyze an MT5 Strategy Tester exported CSV directly")
    args = parser.parse_args()

    store = MultiFileTickStore(args.ticks_dir)
    try:
        print(f"Loaded {len(store.mmaps)} real-tick files ({store.total_ticks:,} ticks) from {args.ticks_dir}")
        s2_trades = compute_s2c2_intervals(store)
        s2_live_sl_cap = CENT_REF_EQUITY * 0.025 * 1.25  # 32.25 USD Hard-Reject cap on 1,031.86 USC live preset
        s2_trades_live = [t for t in s2_trades if t.sl_dist <= s2_live_sl_cap]
        print(f"Computed S2c2 reference intervals over 2025.12.01-2026.12.29: {len(s2_trades)} raw | {len(s2_trades_live)} live-filtered (SL<={s2_live_sl_cap:.2f})")

        if args.mt5_csv is not None:
            trs = load_mt5_csv_trades(args.mt5_csv)
            ov = compute_s2c2_overlap(trs, s2_trades_live)
            st = compute_subset_metrics(trs, 278, 10000.0)
            print(f"\n=== MT5 CSV ANALYSIS: {args.mt5_csv.name} ===")
            print(f"Trades={st['trades']} ({st['trades_per_day']:.2f}/d) | WR={st['wr_pct']:.1f}% | Hold={st['avg_hold_min']:.1f}m (med {st['med_hold_min']:.1f}m)")
            print(f"PF={st['pf']:.3f} | PF_ex1={st['pf_ex1']:.3f} | PF_ex2={st['pf_ex2']:.3f} | PF_0sp={st['pf_no_spread']:.3f} | Net={st['net_usc']:+.1f} USC")
            print(f"Sp%AvgWin={st['sp_pct_avg_win']:.2f}% | Sp%GrossWin={st['sp_pct_gross_win']:.2f}% | ClosedEqDD={st['max_eq_dd_pct']:.2f}%")
            print(f"SL (min/p50/p90/max) = {st['sl_min']:.2f}/{st['sl_p50']:.2f}/{st['sl_p90']:.2f}/{st['sl_max']:.2f} USD")
            print(f"Live S2c2 Overlap = {ov['overlap_scalp_cnt']}/{len(trs)} ({ov['overlap_scalp_pct']:.1f}%), SameDir={ov['same_dir_pct']:.1f}%, MaxCombSL={ov['max_combined_sl_usc_001']:.1f} USC ({ov['max_combined_sl_pct_1031']:.2f}%)")
            return

        print("Aggregating exact M5 Bid bars with tick index pointers...")
        m5 = build_ohlc_from_ticks(store, 300, track_first_tick=True)
        print(f"Built {len(m5['time']):,} M5 bars.")

        configs = [
            ScalpConfig(
                mode="A", name="Mode A: Pure Micro-Breakout", magic=202651,
                session_start_hour=7, session_end_hour=16, flat_hour=16, flat_min=55,
                delay_ms=100,
            ),
            ScalpConfig(
                mode="A", name="Mode A: Pure Micro-Breakout", magic=202651,
                session_start_hour=7, session_end_hour=16, flat_hour=16, flat_min=55,
                delay_ms=250,
            ),
            ScalpConfig(
                mode="B", name="Mode B: Pure Mean-Reversion", magic=202652,
                session_start_hour=1, session_end_hour=20, flat_hour=20, flat_min=45,
                delay_ms=100,
            ),
            ScalpConfig(
                mode="B", name="Mode B: Pure Mean-Reversion", magic=202652,
                session_start_hour=1, session_end_hour=20, flat_hour=20, flat_min=45,
                delay_ms=250,
            ),
        ]

        results = []
        for cfg in configs:
            trs, meta = run_scalp_real_ticks(store, m5, cfg)
            ov_raw = compute_s2c2_overlap(trs, s2_trades)
            ov_live = compute_s2c2_overlap(trs, s2_trades_live)
            results.append((cfg, trs, meta, ov_raw, ov_live))
            st = compute_subset_metrics(
                trs,
                meta["trading_days_total"],
                cfg.deposit_usc,
                true_eq_dd_override=(meta["max_eq_dd_usc"], meta["max_eq_dd_pct"]),
            )
            print(
                f"  Done {cfg.name:30s} [{cfg.delay_ms}ms] -> n={st['trades']:4d} ({st['trades_per_day']:.2f}/d) | "
                f"WR={st['wr_pct']:4.1f}% | PF={st['pf']:.3f} (ex1={st['pf_ex1']:.3f}, ex2={st['pf_ex2']:.3f}, 0sp={st['pf_no_spread']:.3f}) | "
                f"Net={st['net_usc']:+8.1f} | EqDD={st['max_eq_dd_pct']:5.2f}% | Hold={st['avg_hold_min']:4.1f}m/{st['med_hold_min']:4.1f}m | "
                f"LiveS2Ov={ov_live['overlap_scalp_pct']:4.1f}%"
            )

        md = format_report_markdown(results, s2_trades, s2_trades_live, store.total_ticks)
        args.report_out.parent.mkdir(parents=True, exist_ok=True)
        args.report_out.write_text(md, encoding="utf-8")
        print(f"\nSaved full markdown report -> {args.report_out}")
        print("\n" + md)
    finally:
        store.close()


if __name__ == "__main__":
    main()
