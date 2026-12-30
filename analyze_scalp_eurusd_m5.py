"""EURUSDc M5 Scalp Mean-Reversion Study: B1 (Trend Pullback) vs B2 (Extreme MR + Regime Guard).

Runs strictly on official Exness EURUSDc Real Ticks (`Common/Files/aq_ticks_eurusdc/*.bin`,
14,150,747 ticks: 2025-11 warmup + 2025.12.01-2026.12.29 test window) with exact millisecond
Execution Delay (100 ms & 250 ms), real Bid/Ask spreads, and tick-by-tick intratrade Equity DD.

Exact Exness Standard Cent EURUSDc specs (verified live from MT5 #443101362):
  Digits = 5 | Point = 0.00001 | 1 pip = 0.00010 | Contract = 1,000
  TickSize = 0.00001 | TickVal = 1.0 USC => 10.0 USC / pip / 1.00 lot => 0.10 USC / pip @ 0.01 lot
  MinLot = 0.01 | LotStep = 0.01 | MaxLot = 200.0 | StopsLevel = 0

Microstructure-calibrated Cost Guardrails (normal spread = 0.80 pips):
  MaxSpread = 1.20 pips (blocks rollover/news blowouts) AND Spread <= 10% of SL
  SL = clamp(2.0 x M5_ATR14, 8.0 pips, 20.0 pips) -> normal spread <= 10.0% of SL
  TP = BB_Mid (>= 5.0 pips floor) + live Midline bar-close exit
  Time-Stop = 9 closed M5 bars (45 min) | Cooldown = 1 bar | Non-Martingale 1 pos max

Strict Pass Gate (after real spread):
  Half 1 PF >= 1.15 AND Half 2 PF >= 1.15 AND Max Equity DD <= 25.0%
"""

from __future__ import annotations

import argparse
from dataclasses import dataclass
from datetime import datetime, timezone
from pathlib import Path
from typing import Any

import numpy as np
import pandas as pd

from src.ml.indicators import mt5_adx, mt5_atr, mt5_ema

TICKS_DIR_DEFAULT = Path(
    r"C:\Users\Admin\AppData\Roaming\MetaQuotes\Terminal\Common\Files\aq_ticks_eurusdc"
)
TICK_DTYPE = np.dtype([("time_msc", "<i8"), ("bid", "<f8"), ("ask", "<f8")])

# Verified Exness Standard Cent EURUSDc symbol specs
PIP_SIZE = 0.00010
TICK_SIZE = 0.00001
TICK_VAL = 1.0  # 1.0 USC per 0.00001 per 1.00 lot => 10.0 USC per pip per 1.00 lot
MONEY_PER_PRICE_PER_LOT = TICK_VAL / TICK_SIZE  # 100,000.0 USC per 1.00000 move per 1.00 lot
MIN_LOT = 0.01
LOT_STEP = 0.01
MAX_LOT = 200.0
CENT_REF_EQUITY = 1031.86

TEST_START_TS = int(datetime(2025, 12, 1, 0, 0, tzinfo=timezone.utc).timestamp())
HALF_SPLIT_TS = int(datetime(2026, 6, 16, 0, 0, tzinfo=timezone.utc).timestamp())
TEST_END_EXCL_TS = int(datetime(2026, 12, 30, 0, 0, tzinfo=timezone.utc).timestamp())

# Locked microstructure-calibrated guardrails (NOT tuned on PnL)
DEPOSIT_USC = 10000.0
RISK_PCT = 0.50
MAX_RISK_OVERSHOOT = 1.25
MAX_SPREAD_PIPS = 1.20
MAX_SPREAD_SL_RATIO = 0.10
SL_ATR_MULT = 2.00
MIN_SL_PIPS = 8.00
MAX_SL_PIPS = 20.00
MIN_TP_PIPS = 5.00
TIME_STOP_BARS = 9   # 45 minutes
COOLDOWN_BARS = 1


@dataclass(frozen=True)
class EurVariant:
    code: str
    family: str
    label: str
    bb_dev: float
    require_h1_ema50: bool
    max_adx14: float | None
    max_bar_range_atr: float | None
    session_label: str
    session_start_hour: int
    session_end_hour: int
    flat_hour: int
    flat_min: int
    delay_ms: int


@dataclass
class EurTrade:
    code: str
    delay_ms: int
    entry_time_msc: int
    exit_time_msc: int
    direction: int
    lot: float
    entry_fill_px: float
    exit_fill_px: float
    entry_spread_pips: float
    latency_slip_pips: float
    sl_dist_pips: float
    tp_dist_pips: float
    spread_cost_usc: float
    pnl_usc: float
    exit_reason: str
    equity_after: float
    entry_hour_utc: int
    min_floating_eq: float


class TickStore:
    """Zero-copy memmap store over monthly Exness EURUSDc real-tick .bin files."""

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
            raise RuntimeError(f"No tick .bin files found in {ticks_dir}")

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
        sl_px: float,
        tp_px: float,
        balance: float,
    ) -> tuple[bool, int, float, str, float]:
        mult = lot * MONEY_PER_PRICE_PER_LOT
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
                    hit_px = float(mtm_arr[k])
                else:
                    k = first_tp
                    hit_reason = "TP"
                    hit_px = tp_px

                sub = mtm_arr[: k + 1]
                worst_px = float(np.min(sub)) if direction > 0 else float(np.max(sub))
                min_eq = min(
                    min_eq,
                    balance + direction * (worst_px - fill_px) * mult,
                    balance + direction * (hit_px - fill_px) * mult,
                )
                return True, int(slc["time_msc"][k]), hit_px, hit_reason, min_eq

            worst_px = float(np.min(mtm_arr)) if direction > 0 else float(np.max(mtm_arr))
            min_eq = min(min_eq, balance + direction * (worst_px - fill_px) * mult)
            fi += 1
            idx0 = 0

        return False, 0, 0.0, "", min_eq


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


def precompute_indicators(m5: dict[str, np.ndarray], h1: dict[str, np.ndarray]) -> dict[str, np.ndarray]:
    times = m5["time"]
    highs = m5["high"]
    lows = m5["low"]
    closes = m5["close"]

    atr14 = mt5_atr(highs, lows, closes, 14)
    adx14, _, _ = mt5_adx(highs, lows, closes, 14)
    c_s = pd.Series(closes)
    bb_mid = c_s.rolling(20).mean().to_numpy(dtype=np.float64)
    bb_std = c_s.rolling(20).std(ddof=0).to_numpy(dtype=np.float64)

    # Strictly causal H1 closed bar: t_h1 + 3600 <= t_m5 + 300
    h1_closes = h1["close"]
    h1_ema50 = mt5_ema(h1_closes, 50)
    h1_close_times = h1["time"] + 3600
    h1_idxs = np.searchsorted(h1_close_times, times + 300, side="right") - 1

    h1_trend = np.zeros(len(times), dtype=np.int8)
    valid = h1_idxs >= 50
    v_idx = h1_idxs[valid]
    h1_trend[valid] = np.where(
        h1_closes[v_idx] > h1_ema50[v_idx],
        1,
        np.where(h1_closes[v_idx] < h1_ema50[v_idx], -1, 0),
    ).astype(np.int8)

    return {
        "atr14": atr14,
        "adx14": adx14,
        "bb_mid": bb_mid,
        "bb_std": bb_std,
        "h1_trend": h1_trend,
        "bar_range": highs - lows,
        "hours": ((times % 86400) // 3600).astype(np.int32),
        "minutes": ((times % 3600) // 60).astype(np.int32),
    }


def compute_safe_lot(equity: float, sl_price_dist: float) -> float:
    if equity <= 0.0 or sl_price_dist <= 0.0:
        return 0.0
    risk_money = equity * (RISK_PCT / 100.0)
    loss_per_lot = sl_price_dist * MONEY_PER_PRICE_PER_LOT
    if loss_per_lot <= 0.0:
        return 0.0
    lot = np.floor((risk_money / loss_per_lot) / LOT_STEP) * LOT_STEP
    lot = round(max(MIN_LOT, min(MAX_LOT, float(lot))), 2)
    actual_risk_pct = (lot * loss_per_lot / equity) * 100.0
    if MAX_RISK_OVERSHOOT > 0.0 and actual_risk_pct > RISK_PCT * MAX_RISK_OVERSHOOT:
        return 0.0
    return lot


def run_variant(
    store: TickStore,
    m5: dict[str, np.ndarray],
    ind: dict[str, np.ndarray],
    v: EurVariant,
) -> tuple[list[EurTrade], dict[str, Any]]:
    times = m5["time"]
    closes = m5["close"]
    first_fi = m5["first_fi"]
    first_idx = m5["first_idx"]
    first_msc = m5["first_msc"]
    n = len(times)

    atr14 = ind["atr14"]
    adx14 = ind["adx14"]
    bb_mid = ind["bb_mid"]
    bb_std = ind["bb_std"]
    bb_up = bb_mid + v.bb_dev * bb_std
    bb_lo = bb_mid - v.bb_dev * bb_std
    h1_trend = ind["h1_trend"]
    bar_range = ind["bar_range"]
    hours = ind["hours"]
    minutes = ind["minutes"]

    max_sp_px = MAX_SPREAD_PIPS * PIP_SIZE
    min_sl_px = MIN_SL_PIPS * PIP_SIZE
    max_sl_px = MAX_SL_PIPS * PIP_SIZE
    min_tp_px = MIN_TP_PIPS * PIP_SIZE

    balance = DEPOSIT_USC
    peak_eq = balance
    max_eq_dd_usc = 0.0
    max_eq_dd_pct = 0.0

    pos_open = False
    pos_dir = 0
    pos_lot = 0.0
    pos_fill_px = 0.0
    pos_entry_msc = 0
    pos_entry_spread_pips = 0.0
    pos_latency_slip_pips = 0.0
    pos_sl_dist_pips = 0.0
    pos_tp_dist_pips = 0.0
    pos_sl_px = 0.0
    pos_tp_px = 0.0
    pos_held_bars = 0
    pos_entry_hour = 0
    pos_min_eq = float("inf")
    pos_scan_fi = 0
    pos_scan_idx = 0

    last_exit_bar_time = 0
    trades: list[EurTrade] = []
    counters = {
        "spread_reject": 0,
        "tp_floor_reject": 0,
        "invalid_stops_delay": 0,
    }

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
        pnl = pos_dir * (exit_px - pos_fill_px) * pos_lot * MONEY_PER_PRICE_PER_LOT
        balance += pnl
        min_eq_final = min(min_eq_seen, balance)
        _rec_dd(min_eq_final)
        _rec_dd(balance)
        sp_cost = (pos_entry_spread_pips * PIP_SIZE) * pos_lot * MONEY_PER_PRICE_PER_LOT
        trades.append(
            EurTrade(
                code=v.code,
                delay_ms=v.delay_ms,
                entry_time_msc=pos_entry_msc,
                exit_time_msc=exit_msc,
                direction=pos_dir,
                lot=pos_lot,
                entry_fill_px=pos_fill_px,
                exit_fill_px=exit_px,
                entry_spread_pips=pos_entry_spread_pips,
                latency_slip_pips=pos_latency_slip_pips,
                sl_dist_pips=pos_sl_dist_pips,
                tp_dist_pips=pos_tp_dist_pips,
                spread_cost_usc=sp_cost,
                pnl_usc=pnl,
                exit_reason=reason,
                equity_after=balance,
                entry_hour_utc=pos_entry_hour,
                min_floating_eq=min_eq_final,
            )
        )
        last_exit_bar_time = int(((exit_msc // 1000) // 300) * 300)
        pos_open = False

    start_i = 25
    while start_i < n and times[start_i] < TEST_START_TS:
        start_i += 1

    for i in range(start_i, n):
        bar0_t = int(times[i])
        if bar0_t >= TEST_END_EXCL_TS:
            break
        bar0_msc = int(first_msc[i])
        fi0 = int(first_fi[i])
        idx0 = int(first_idx[i])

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
                _rec_dd(pos_min_eq)
            if hit:
                _close(hit_msc, hit_px, hit_reason, pos_min_eq)
            else:
                pos_scan_fi = fi0
                pos_scan_idx = idx0
                pos_held_bars += 1
                h1 = int(hours[i - 1])
                m1 = int(minutes[i - 1])
                is_flat = (h1 > v.flat_hour) or (h1 == v.flat_hour and m1 >= v.flat_min)
                is_ts = pos_held_bars >= TIME_STOP_BARS
                is_mid = False
                if np.isfinite(bb_mid[i - 1]):
                    c1_val = float(closes[i - 1])
                    if (pos_dir > 0 and c1_val >= bb_mid[i - 1]) or (pos_dir < 0 and c1_val <= bb_mid[i - 1]):
                        is_mid = True
                if is_flat or is_ts or is_mid:
                    why = "SESSION_FLAT" if is_flat else ("TIME_STOP" if is_ts else "MIDLINE_CLOSE")
                    _, _, ex_msc, ex_bid, ex_ask = store.quote_at_or_before(bar0_msc + v.delay_ms, fi0)
                    ex_px = ex_bid if pos_dir > 0 else ex_ask
                    _close(max(bar0_msc + v.delay_ms, ex_msc), ex_px, why, pos_min_eq)

        if pos_open:
            continue

        bar1_t = int(times[i - 1])
        if last_exit_bar_time > 0 and bar1_t < last_exit_bar_time + COOLDOWN_BARS * 300:
            continue

        h1 = int(hours[i - 1])
        if not (v.session_start_hour <= h1 < v.session_end_hour):
            continue

        a1 = float(atr14[i - 1])
        u1 = float(bb_up[i - 1])
        l1 = float(bb_lo[i - 1])
        m1_bb = float(bb_mid[i - 1])
        if not (np.isfinite(a1) and a1 > 0.0 and np.isfinite(u1) and np.isfinite(l1) and np.isfinite(m1_bb)):
            continue

        c1 = float(closes[i - 1])
        direction = 1 if c1 < l1 else (-1 if c1 > u1 else 0)
        if direction == 0:
            continue

        if v.require_h1_ema50 and int(h1_trend[i - 1]) != direction:
            continue
        if v.max_adx14 is not None and float(adx14[i - 1]) > v.max_adx14:
            continue
        if v.max_bar_range_atr is not None and float(bar_range[i - 1]) > v.max_bar_range_atr * a1:
            continue

        rec0 = store.mmaps[fi0][idx0]
        bid0 = float(rec0["bid"])
        ask0 = float(rec0["ask"])
        spread0 = ask0 - bid0
        if ask0 <= 0.0 or bid0 <= 0.0 or spread0 < 0.0:
            continue

        sl_dist = max(min_sl_px, min(max_sl_px, SL_ATR_MULT * a1))
        if spread0 > max_sp_px or spread0 > MAX_SPREAD_SL_RATIO * sl_dist:
            counters["spread_reject"] += 1
            continue

        entry_q0 = ask0 if direction > 0 else bid0
        sl_px = round(entry_q0 - direction * sl_dist, 5)
        tp_px = round(m1_bb, 5)
        tp_dist = direction * (tp_px - entry_q0)
        if tp_dist < min_tp_px:
            counters["tp_floor_reject"] += 1
            continue

        lot = compute_safe_lot(balance, sl_dist)
        if lot <= 0.0:
            continue

        fill_fi, fill_idx, _, fill_bid, fill_ask = store.quote_at_or_before(bar0_msc + v.delay_ms, fi0)
        fill_px = fill_ask if direction > 0 else fill_bid
        if (direction > 0 and (sl_px >= fill_bid or tp_px <= fill_ask)) or (
            direction < 0 and (sl_px <= fill_ask or tp_px >= fill_bid)
        ):
            counters["invalid_stops_delay"] += 1
            continue

        pos_open = True
        pos_dir = direction
        pos_lot = lot
        pos_fill_px = fill_px
        pos_entry_msc = bar0_msc + v.delay_ms
        pos_entry_spread_pips = spread0 / PIP_SIZE
        pos_latency_slip_pips = (direction * (fill_px - entry_q0)) / PIP_SIZE
        pos_sl_dist_pips = sl_dist / PIP_SIZE
        pos_tp_dist_pips = tp_dist / PIP_SIZE
        pos_sl_px = sl_px
        pos_tp_px = tp_px
        pos_held_bars = 0
        pos_entry_hour = h1
        init_mtm = fill_bid if direction > 0 else fill_ask
        pos_min_eq = balance + direction * (init_mtm - fill_px) * lot * MONEY_PER_PRICE_PER_LOT
        _rec_dd(pos_min_eq)
        pos_scan_fi = fill_fi
        pos_scan_idx = fill_idx + 1

    if pos_open:
        last_rec = store.mmaps[-1][-1]
        ex_px = float(last_rec["bid"]) if pos_dir > 0 else float(last_rec["ask"])
        _close(int(last_rec["time_msc"]), ex_px, "END_OF_TEST", pos_min_eq)

    def _count_mon_fri(ts_arr: np.ndarray) -> int:
        if len(ts_arr) == 0:
            return 1
        dti = pd.to_datetime(ts_arr, unit="s", utc=True)
        return max(1, int(dti[dti.day_of_week < 5].normalize().nunique()))

    meta = {
        "final_balance": balance,
        "net_pnl_usc": balance - DEPOSIT_USC,
        "max_eq_dd_usc": max_eq_dd_usc,
        "max_eq_dd_pct": max_eq_dd_pct,
        "trading_days_total": _count_mon_fri(times[(times >= TEST_START_TS) & (times < TEST_END_EXCL_TS)]),
        "trading_days_h1": _count_mon_fri(times[(times >= TEST_START_TS) & (times < HALF_SPLIT_TS)]),
        "trading_days_h2": _count_mon_fri(times[(times >= HALF_SPLIT_TS) & (times < TEST_END_EXCL_TS)]),
        **counters,
    }
    return trades, meta


def calc_pf(pnls: np.ndarray, drop_top: int = 0) -> float:
    wins = np.sort(pnls[pnls > 0.0])
    gross_loss = float(np.sum(np.abs(pnls[pnls <= 0.0])))
    keep = max(0, len(wins) - drop_top)
    gross_win = float(np.sum(wins[:keep])) if keep > 0 else 0.0
    if gross_loss <= 1e-9:
        return 99.99 if gross_win > 0 else 0.0
    return gross_win / gross_loss


def summarize(
    trades: list[EurTrade],
    trading_days: int,
    dd_override: tuple[float, float] | None = None,
) -> dict[str, Any]:
    n = len(trades)
    if n == 0:
        return {
            "trades": 0, "tr_day": 0.0, "wr": 0.0, "net": 0.0,
            "pf": 0.0, "pf1": 0.0, "pf2": 0.0, "pf0": 0.0,
            "hold_avg": 0.0, "hold_med": 0.0, "sp_avgwin": 0.0, "sp_gw": 0.0,
            "dd_u": 0.0, "dd_p": 0.0, "sl_p50": 0.0, "sl_p90": 0.0, "sl_max": 0.0,
            "buy_pf": 0.0, "sell_pf": 0.0, "exit_mix": "0/0/0/0%",
        }
    pnls = np.array([t.pnl_usc for t in trades], dtype=np.float64)
    holds = np.array([(t.exit_time_msc - t.entry_time_msc) / 60000.0 for t in trades], dtype=np.float64)
    sp_c = np.array([t.spread_cost_usc for t in trades], dtype=np.float64)
    sls = np.array([t.sl_dist_pips for t in trades], dtype=np.float64)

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
    sl_c = sum(1 for t in trades if t.exit_reason == "SL")
    md_c = sum(1 for t in trades if t.exit_reason == "MIDLINE_CLOSE")
    ts_c = sum(1 for t in trades if t.exit_reason == "TIME_STOP")

    buy_p = np.array([t.pnl_usc for t in trades if t.direction > 0], dtype=np.float64)
    sell_p = np.array([t.pnl_usc for t in trades if t.direction < 0], dtype=np.float64)

    return {
        "trades": n,
        "tr_day": n / max(trading_days, 1),
        "wr": 100.0 * n_w / n,
        "net": float(np.sum(pnls)),
        "pf": calc_pf(pnls, 0),
        "pf1": calc_pf(pnls, 1),
        "pf2": calc_pf(pnls, 2),
        "pf0": calc_pf(pnls + sp_c, 0),
        "hold_avg": float(np.mean(holds)),
        "hold_med": float(np.median(holds)),
        "sp_avgwin": (100.0 * float(np.mean(sp_c)) / avg_w) if avg_w > 1e-9 else 0.0,
        "sp_gw": (100.0 * float(np.sum(sp_c)) / gw) if gw > 1e-9 else 0.0,
        "dd_u": dd_u,
        "dd_p": dd_p,
        "sl_p50": float(np.median(sls)),
        "sl_p90": float(np.percentile(sls, 90)),
        "sl_max": float(np.max(sls)),
        "buy_pf": calc_pf(buy_p, 0) if len(buy_p) else 0.0,
        "sell_pf": calc_pf(sell_p, 0) if len(sell_p) else 0.0,
        "exit_mix": f"{100*tp_c/n:.0f}/{100*sl_c/n:.0f}/{100*md_c/n:.0f}/{100*ts_c/n:.0f}%",
    }


def build_report(
    rows: list[tuple[EurVariant, list[EurTrade], dict[str, Any]]],
    total_ticks: int,
) -> str:
    lines: list[str] = []
    now_str = datetime.now().strftime("%Y-%m-%d %H:%M")
    lines.append(f"# EURUSDc M5 Scalp Mean-Reversion Report — B1 vs B2 ({now_str})")
    lines.append("")
    lines.append("## 0. Verified EURUSDc Specs & Microstructure Calibration")
    lines.append("")
    lines.append("- **Live Exness Cent Specs (`EURUSDc`, `#443101362`):** `Digits = 5`, `Point = 0.00001`, `Contract = 1,000`, `TickSize = 0.00001`, `TickValue = 1.0 USC`, `MinLot = 0.01`, `LotStep = 0.01`, `StopsLevel = 0`")
    lines.append("- **Pip Value:** `1.00 lot = 10.0 USC/pip` → **`0.01 lot = 0.10 USC/pip`** (`10 pips = 1.00 USC = 0.097%` of `1,031.86 USC`; HMR `1:200` margin @ `0.01 lot` ≈ `5.3 USC` = `0.51%` equity)")
    lines.append(f"- **Real Tick Dataset:** `{total_ticks:,}` official Exness `EURUSDc` Real Ticks (`2025-11` warmup + `2025.12.01–2026.12.29` full 13 months incl. complete Mar 2026, packed in `Common\\Files\\aq_ticks_eurusdc\\` for 1-click `EURUSDc_REAL` import)")
    lines.append("- **Measured Real Spread & M5 ATR(14) (`2025.12–2026.12`):**")
    lines.append("  - Real Spread: `0.80 pips` constant across `01:00–20:00 UTC` (`p10=p50=p99=0.80p`; Dec 2026 `0.60p`); Rollover `20:00–00:59 UTC` spikes to `2.70–9.00 pips`")
    lines.append("  - M5 `ATR(14)`: `Asia 01–07` `p50 = 2.17p` (`p75 = 2.69p`) | `London/NY 07–16` `p50 = 3.76p` (`p75 = 4.79p`, `p90 = 6.21p`) | `NY PM 16–20` `p50 = 3.05p`")
    lines.append("- **Locked Cost Guardrails (`Spread <= 10% SL`):** `MaxSpread = 1.20 pips` & `<= 10% SL`, `SL = clamp(2.0×M5_ATR14, 8.0p, 20.0p)` (`0.80 / 8.0 = 10.0%` max!), `TP = BB_Mid (>= 5.0p floor)` + live Midline close, `Time-Stop = 45 min`, `Cooldown = 1 bar`, `10,000 USC`, `0.50%` risk, Non-Martingale")
    lines.append("- **Strict Pass Gate:** **`Half 1 PF >= 1.15`** AND **`Half 2 PF >= 1.15`** (after real spread) AND **`Max Equity DD <= 25.0%`**")
    lines.append("")

    # Section 1: Master Scorecard (100ms & 250ms, all 4 sessions)
    lines.append("## 1. Master Scorecard & Pass/Fail Verdict (All Sessions × `100ms` & `250ms`)")
    lines.append("")
    lines.append("| Variant | Session | Delay | Trades (Tr/d) | WR % | Sp % AvgWin | **PF Full** (ex1/ex2) | PF (0-Sp) | **H1 PF** | **H2 PF** | **Max Eq DD** | Exit (TP/SL/Mid/TS) | **Verdict** |")
    lines.append("| --- | --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | :---: | --- |")

    passed: list[str] = []
    for v, trs, meta in rows:
        st_f = summarize(trs, meta["trading_days_total"], dd_override=(meta["max_eq_dd_usc"], meta["max_eq_dd_pct"]))
        h1_trs = [t for t in trs if t.entry_time_msc < HALF_SPLIT_TS * 1000]
        h2_trs = [t for t in trs if t.entry_time_msc >= HALF_SPLIT_TS * 1000]
        st_h1 = summarize(h1_trs, meta["trading_days_h1"])
        st_h2 = summarize(h2_trs, meta["trading_days_h2"])

        ok_h1 = st_h1["pf"] >= 1.15
        ok_h2 = st_h2["pf"] >= 1.15
        ok_dd = st_f["dd_p"] <= 25.0
        ok = ok_h1 and ok_h2 and ok_dd and (st_f["trades"] >= 30)
        if ok:
            verdict = "**PASS**"
            passed.append(f"{v.code} `{v.session_label}` ({v.delay_ms}ms)")
        else:
            fails = []
            if not ok_h1:
                fails.append("H1<1.15")
            if not ok_h2:
                fails.append("H2<1.15")
            if not ok_dd:
                fails.append("DD>25%")
            if st_f["trades"] < 30:
                fails.append("n<30")
            verdict = "FAIL (" + ",".join(fails) + ")"

        lines.append(
            f"| {v.code}: {v.label} | `{v.session_label}` | {v.delay_ms}ms | {st_f['trades']} ({st_f['tr_day']:.2f}) | "
            f"{st_f['wr']:.1f}% | {st_f['sp_avgwin']:.2f}% | **{st_f['pf']:.3f}** ({st_f['pf1']:.3f}/{st_f['pf2']:.3f}) | "
            f"{st_f['pf0']:.3f} | **{st_h1['pf']:.3f}** | **{st_h2['pf']:.3f}** | "
            f"**{st_f['dd_p']:.2f}%** ({st_f['dd_u']:.0f}) | {st_f['exit_mix']} | {verdict} |"
        )
    lines.append("")
    if passed:
        lines.append(f"**Overall Gate Summary:** **{len(passed)}/{len(rows)} PASSED:** " + ", ".join(passed))
    else:
        lines.append(f"**Overall Gate Summary:** **0/{len(rows)} PASSED** — NONE met `H1 PF >= 1.15` AND `H2 PF >= 1.15` AND `Max Eq DD <= 25%`.")
    lines.append("")

    # Section 2: Half 1 vs Half 2 Detail (`100ms` & `250ms` for All / Asia / Lon-NY / NY-PM)
    lines.append("## 2. Detailed Half 1 (`Dec 1–Jun 15`) vs Half 2 (`Jun 16–Dec 29`) Breakdown (`100ms` Runs)")
    lines.append("")
    lines.append("| Variant | Session | Half | Trades (Tr/d) | WR % | Hold Avg/Med | Sp % AvgWin (GW) | **PF** (ex1/ex2) | PF (0-Sp) | Net (USC) | Max Eq DD | BUY / SELL PF |")
    lines.append("| --- | --- | --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: |")
    for v, trs, meta in rows:
        if v.delay_ms != 100:
            continue
        h1_trs = [t for t in trs if t.entry_time_msc < HALF_SPLIT_TS * 1000]
        h2_trs = [t for t in trs if t.entry_time_msc >= HALF_SPLIT_TS * 1000]
        for h_lbl, sub, td in [("H1 (Dec–Jun15)", h1_trs, meta["trading_days_h1"]), ("H2 (Jun16–Dec29)", h2_trs, meta["trading_days_h2"])]:
            st = summarize(sub, td)
            lines.append(
                f"| {v.code} | `{v.session_label}` | {h_lbl} | {st['trades']} ({st['tr_day']:.2f}) | {st['wr']:.1f}% | "
                f"{st['hold_avg']:.1f}m / {st['hold_med']:.1f}m | {st['sp_avgwin']:.2f}% ({st['sp_gw']:.1f}%) | "
                f"**{st['pf']:.3f}** ({st['pf1']:.3f}/{st['pf2']:.3f}) | {st['pf0']:.3f} | {st['net']:+.1f} | "
                f"{st['dd_p']:.2f}% | {st['buy_pf']:.2f} / {st['sell_pf']:.2f} |"
            )
    lines.append("")

    # Section 3: Real Risk @ 0.01 lot vs 1,031.86 USC
    lines.append("## 3. Real SL & Risk at `0.01 lot` vs `1,031.86 USC` Live Cent Account (`100ms` Runs)")
    lines.append("")
    lines.append("| Variant | Session | SL p50 / p90 / Max (pips) | Risk @ `0.01 lot` (USC) | Risk % of `1,031.86 USC` (p50 / p90 / Max) | Lot for 0.50% Risk (`5.16 USC`) | Hold Avg / Med |")
    lines.append("| --- | --- | --- | --- | --- | ---: | ---: |")
    for v, trs, meta in rows:
        if v.delay_ms != 100 or v.session_label not in ("Lon/NY 07-16", "All 01-20", "Asia 01-07"):
            continue
        st = summarize(trs, meta["trading_days_total"])
        u50, u90, umax = st["sl_p50"] * 0.10, st["sl_p90"] * 0.10, st["sl_max"] * 0.10
        lot_target = np.floor(((CENT_REF_EQUITY * 0.005) / max(st["sl_p50"] * 10.0, 1e-9)) / 0.01) * 0.01 if st["sl_p50"] > 0 else 0.0
        lines.append(
            f"| {v.code}: {v.label} | `{v.session_label}` | **{st['sl_p50']:.1f}p** / {st['sl_p90']:.1f}p / {st['sl_max']:.1f}p | "
            f"**{u50:.2f}** / {u90:.2f} / {umax:.2f} USC | "
            f"**{100*u50/CENT_REF_EQUITY:.3f}%** / {100*u90/CENT_REF_EQUITY:.3f}% / {100*umax/CENT_REF_EQUITY:.3f}% | "
            f"{lot_target:.2f} lot | {st['hold_avg']:.1f}m / {st['hold_med']:.1f}m |"
        )
    lines.append("")
    return "\n".join(lines)


def main() -> None:
    parser = argparse.ArgumentParser(description="EURUSDc M5 Scalp B1 vs B2 Real-Tick Evaluator")
    parser.add_argument("--ticks-dir", type=Path, default=TICKS_DIR_DEFAULT)
    parser.add_argument("--report-out", type=Path, default=Path("reports/scalp_eurusd_m5_report.md"))
    args = parser.parse_args()

    store = TickStore(args.ticks_dir)
    try:
        print(f"Loaded {len(store.mmaps)} EURUSDc tick files ({store.total_ticks:,} real ticks)")
        m5 = build_ohlc(store, 300, track_first_tick=True)
        h1 = build_ohlc(store, 3600, track_first_tick=False)
        ind = precompute_indicators(m5, h1)
        print(f"Built M5 ({len(m5['time']):,} bars) + H1 ({len(h1['time']):,} bars) causal indicators.")

        concepts = [
            ("B1a", "B1_PULLBACK", "Pullback BB(20,2.0)+H1 EMA50", 2.0, True, None, None),
            ("B1b", "B1_PULLBACK", "Pullback BB(20,2.2)+H1 EMA50", 2.2, True, None, None),
            ("B2a", "B2_EXTREME", "Extreme BB(20,2.2)+ADX<=30+NoSpike", 2.2, False, 30.0, 2.0),
            ("B2b", "B2_EXTREME", "Extreme BB(20,2.5)+ADX<=30+NoSpike", 2.5, False, 30.0, 2.0),
        ]
        sessions = [
            ("All 01-20", 1, 20, 20, 45),
            ("Asia 01-07", 1, 7, 7, 55),
            ("Lon/NY 07-16", 7, 16, 16, 55),
            ("NY PM 16-20", 16, 20, 20, 45),
        ]
        delays = [100, 250]

        variants = [
            EurVariant(code, fam, lbl, dev, req_h1, max_adx, max_rng, s_lbl, s_lo, s_hi, f_h, f_m, d_ms)
            for code, fam, lbl, dev, req_h1, max_adx, max_rng in concepts
            for s_lbl, s_lo, s_hi, f_h, f_m in sessions
            for d_ms in delays
        ]

        rows: list[tuple[EurVariant, list[EurTrade], dict[str, Any]]] = []
        for v in variants:
            trs, meta = run_variant(store, m5, ind, v)
            rows.append((v, trs, meta))
            st_f = summarize(trs, meta["trading_days_total"], dd_override=(meta["max_eq_dd_usc"], meta["max_eq_dd_pct"]))
            st_h1 = summarize([t for t in trs if t.entry_time_msc < HALF_SPLIT_TS * 1000], meta["trading_days_h1"])
            st_h2 = summarize([t for t in trs if t.entry_time_msc >= HALF_SPLIT_TS * 1000], meta["trading_days_h2"])
            ok = (st_h1["pf"] >= 1.15) and (st_h2["pf"] >= 1.15) and (st_f["dd_p"] <= 25.0) and (st_f["trades"] >= 30)
            print(
                f"  {v.code} [{v.session_label:12s} {v.delay_ms:3d}ms] n={st_f['trades']:4d} ({st_f['tr_day']:.2f}/d) | "
                f"PF={st_f['pf']:.3f} (H1={st_h1['pf']:.3f}, H2={st_h2['pf']:.3f}, ex1={st_f['pf1']:.3f}, ex2={st_f['pf2']:.3f}, 0sp={st_f['pf0']:.3f}) | "
                f"Sp%W={st_f['sp_avgwin']:4.1f}% | DD={st_f['dd_p']:5.2f}% | {'PASS' if ok else 'FAIL'}"
            )

        md = build_report(rows, store.total_ticks)
        args.report_out.parent.mkdir(parents=True, exist_ok=True)
        args.report_out.write_text(md, encoding="utf-8")
        print(f"\nSaved report -> {args.report_out}")
    finally:
        store.close()


if __name__ == "__main__":
    main()
