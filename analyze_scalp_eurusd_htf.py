"""EURUSDc M15 & M30 Mean-Reversion / Pullback Real-Tick Study (B1 vs B2).

Moves the exact canonical B1 (Trend Pullback + H1 EMA50) and B2 (Extreme BB + ADX<=30 + Anti-Spike)
rules up from M5 to M15 and M30 on the 14,150,747 official Exness EURUSDc Real Ticks
(`2025-11` warmup + `2025.12.01-2026.12.29` full 13 months, 100ms & 250ms Execution Delay)
to check whether larger per-trade moves overcome the 0.80 pip Standard Cent spread cleanly.

Strict Pass Gate (after real spread, zero fine-tuning):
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

from analyze_scalp_eurusd_m5 import (
    CENT_REF_EQUITY,
    DEPOSIT_USC,
    HALF_SPLIT_TS,
    MAX_SPREAD_PIPS,
    MAX_SPREAD_SL_RATIO,
    MONEY_PER_PRICE_PER_LOT,
    PIP_SIZE,
    TEST_END_EXCL_TS,
    TEST_START_TS,
    TICKS_DIR_DEFAULT,
    EurTrade,
    TickStore,
    build_ohlc,
    calc_pf,
    compute_safe_lot,
)
from src.ml.indicators import mt5_adx, mt5_atr, mt5_ema


@dataclass(frozen=True)
class TfSpec:
    name: str
    bar_seconds: int
    sl_atr_mult: float
    min_sl_pips: float
    max_sl_pips: float
    min_tp_pips: float
    time_stop_bars: int
    flat_hour: int
    flat_min: int
    cooldown_bars: int = 1


@dataclass(frozen=True)
class HtfVariant:
    tf: TfSpec
    code: str
    label: str
    bb_dev: float
    require_h1_ema50: bool
    max_adx14: float | None
    max_bar_range_atr: float | None
    session_label: str
    session_start_hour: int
    session_end_hour: int
    delay_ms: int


def precompute_tf_indicators(
    bars: dict[str, np.ndarray],
    h1: dict[str, np.ndarray],
    bar_seconds: int,
) -> dict[str, np.ndarray]:
    times = bars["time"]
    highs = bars["high"]
    lows = bars["low"]
    closes = bars["close"]

    atr14 = mt5_atr(highs, lows, closes, 14)
    adx14, _, _ = mt5_adx(highs, lows, closes, 14)
    c_s = pd.Series(closes)
    bb_mid = c_s.rolling(20).mean().to_numpy(dtype=np.float64)
    bb_std = c_s.rolling(20).std(ddof=0).to_numpy(dtype=np.float64)

    # Strictly causal H1 bar closed at or before signal bar close: t_h1 + 3600 <= t_bar + bar_seconds
    h1_closes = h1["close"]
    h1_ema50 = mt5_ema(h1_closes, 50)
    h1_close_times = h1["time"] + 3600
    h1_idxs = np.searchsorted(h1_close_times, times + bar_seconds, side="right") - 1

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


def run_htf_variant(
    store: TickStore,
    bars: dict[str, np.ndarray],
    ind: dict[str, np.ndarray],
    v: HtfVariant,
) -> tuple[list[EurTrade], dict[str, Any]]:
    tf = v.tf
    bar_sec = tf.bar_seconds
    times = bars["time"]
    closes = bars["close"]
    first_fi = bars["first_fi"]
    first_idx = bars["first_idx"]
    first_msc = bars["first_msc"]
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
    min_sl_px = tf.min_sl_pips * PIP_SIZE
    max_sl_px = tf.max_sl_pips * PIP_SIZE
    min_tp_px = tf.min_tp_pips * PIP_SIZE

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
                code=f"{tf.name}_{v.code}",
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
        last_exit_bar_time = int(((exit_msc // 1000) // bar_sec) * bar_sec)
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
                is_flat = (h1 > tf.flat_hour) or (h1 == tf.flat_hour and m1 >= tf.flat_min)
                is_ts = pos_held_bars >= tf.time_stop_bars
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
        if last_exit_bar_time > 0 and bar1_t < last_exit_bar_time + tf.cooldown_bars * bar_sec:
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

        sl_dist = max(min_sl_px, min(max_sl_px, tf.sl_atr_mult * a1))
        if spread0 > max_sp_px or spread0 > MAX_SPREAD_SL_RATIO * sl_dist:
            continue

        entry_q0 = ask0 if direction > 0 else bid0
        sl_px = round(entry_q0 - direction * sl_dist, 5)
        tp_px = round(m1_bb, 5)
        tp_dist = direction * (tp_px - entry_q0)
        if tp_dist < min_tp_px:
            continue

        lot = compute_safe_lot(balance, sl_dist)
        if lot <= 0.0:
            continue

        fill_fi, fill_idx, _, fill_bid, fill_ask = store.quote_at_or_before(bar0_msc + v.delay_ms, fi0)
        fill_px = fill_ask if direction > 0 else fill_bid
        if (direction > 0 and (sl_px >= fill_bid or tp_px <= fill_ask)) or (
            direction < 0 and (sl_px <= fill_ask or tp_px >= fill_bid)
        ):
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

    weeks_total = (TEST_END_EXCL_TS - TEST_START_TS) / (7.0 * 86400.0)
    weeks_h1 = (HALF_SPLIT_TS - TEST_START_TS) / (7.0 * 86400.0)
    weeks_h2 = (TEST_END_EXCL_TS - HALF_SPLIT_TS) / (7.0 * 86400.0)

    return trades, {
        "final_balance": balance,
        "net_pnl_usc": balance - DEPOSIT_USC,
        "max_eq_dd_usc": max_eq_dd_usc,
        "max_eq_dd_pct": max_eq_dd_pct,
        "weeks_total": weeks_total,
        "weeks_h1": weeks_h1,
        "weeks_h2": weeks_h2,
    }


def summarize_htf(
    trades: list[EurTrade],
    weeks: float,
    dd_override: tuple[float, float] | None = None,
) -> dict[str, Any]:
    n = len(trades)
    if n == 0:
        return {
            "trades": 0, "tr_wk": 0.0, "wr": 0.0, "net": 0.0,
            "pf": 0.0, "pf1": 0.0, "pf2": 0.0, "pf0": 0.0,
            "hold_avg": 0.0, "hold_med": 0.0, "sp_avgwin": 0.0, "sp_gw": 0.0,
            "dd_u": 0.0, "dd_p": 0.0, "sl_p50": 0.0, "sl_max": 0.0,
            "buy_pf": 0.0, "sell_pf": 0.0, "exit_mix": "0/0/0/0%",
        }
    pnls = np.array([t.pnl_usc for t in trades], dtype=np.float64)
    holds_min = np.array([(t.exit_time_msc - t.entry_time_msc) / 60000.0 for t in trades], dtype=np.float64)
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
        "tr_wk": n / max(weeks, 1e-6),
        "wr": 100.0 * n_w / n,
        "net": float(np.sum(pnls)),
        "pf": calc_pf(pnls, 0),
        "pf1": calc_pf(pnls, 1),
        "pf2": calc_pf(pnls, 2),
        "pf0": calc_pf(pnls + sp_c, 0),
        "hold_avg": float(np.mean(holds_min)),
        "hold_med": float(np.median(holds_min)),
        "sp_avgwin": (100.0 * float(np.mean(sp_c)) / avg_w) if avg_w > 1e-9 else 0.0,
        "sp_gw": (100.0 * float(np.sum(sp_c)) / gw) if gw > 1e-9 else 0.0,
        "dd_u": dd_u,
        "dd_p": dd_p,
        "sl_p50": float(np.median(sls)),
        "sl_max": float(np.max(sls)),
        "buy_pf": calc_pf(buy_p, 0) if len(buy_p) else 0.0,
        "sell_pf": calc_pf(sell_p, 0) if len(sell_p) else 0.0,
        "exit_mix": f"{100*tp_c/n:.0f}/{100*sl_c/n:.0f}/{100*md_c/n:.0f}/{100*ts_c/n:.0f}%",
    }


def build_report(
    rows: list[tuple[HtfVariant, list[EurTrade], dict[str, Any]]],
    total_ticks: int,
) -> str:
    lines: list[str] = []
    now_str = datetime.now().strftime("%Y-%m-%d %H:%M")
    lines.append(f"# EURUSDc M15 & M30 Mean-Reversion / Pullback Report — B1 vs B2 ({now_str})")
    lines.append("")
    lines.append("## 0. Microstructure-Calibrated Guardrails (Zero Fine-Tuning)")
    lines.append("")
    lines.append(f"- **Dataset:** `{total_ticks:,}` official Exness `EURUSDc` Real Ticks (`2025-11` warmup + `2025.12.01–2026.12.29` = `56.3` weeks; normal spread `0.80 pips`, Delay `100ms` & `250ms`)")
    lines.append("- **M15 Guardrails** (`ATR14` median `5.48–6.16p`, `BB_Mid` dist `11.6–13.5p`): `SL = clamp(2.0×ATR14, 12.0p, 30.0p)`, `MinTP = 10.0p`, `Time-Stop = 12 bars (3.0h)`, `Flat = 20:45 UTC`")
    lines.append("- **M30 Guardrails** (`ATR14` median `7.64–8.04p`, `BB_Mid` dist `16.1–17.6p`): `SL = clamp(2.0×ATR14, 15.0p, 40.0p)`, `MinTP = 14.0p`, `Time-Stop = 10 bars (5.0h)`, `Flat = 20:30 UTC`")
    lines.append("- **Shared Rules:** `MaxSpread = 1.20p` & `<= 10% SL`, `10,000 USC`, `0.50%` risk, `Cooldown = 1 bar`, Non-Martingale 1 pos max")
    lines.append("- **Strict Pass Gate:** **`H1 PF >= 1.15`** AND **`H2 PF >= 1.15`** (after real spread) AND **`Max Equity DD <= 25.0%`**")
    lines.append("")

    lines.append("## 1. Master Scorecard & Gate Verdict (`M15` & `M30` × `100ms` & `250ms`)")
    lines.append("")
    lines.append("| TF | Variant | Session | Delay | Trades (Tr/Wk) | WR % | Hold Avg / Med | Sp % AvgWin | **PF Full** (ex1/ex2) | PF (0-Sp) | **H1 PF** | **H2 PF** | **Max Eq DD** | Exit (TP/SL/Mid/TS) | **Verdict** |")
    lines.append("| :---: | --- | --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | :---: | --- |")

    passed: list[str] = []
    for v, trs, meta in rows:
        st_f = summarize_htf(trs, meta["weeks_total"], dd_override=(meta["max_eq_dd_usc"], meta["max_eq_dd_pct"]))
        h1_trs = [t for t in trs if t.entry_time_msc < HALF_SPLIT_TS * 1000]
        h2_trs = [t for t in trs if t.entry_time_msc >= HALF_SPLIT_TS * 1000]
        st_h1 = summarize_htf(h1_trs, meta["weeks_h1"])
        st_h2 = summarize_htf(h2_trs, meta["weeks_h2"])

        ok_h1 = st_h1["pf"] >= 1.15
        ok_h2 = st_h2["pf"] >= 1.15
        ok_dd = st_f["dd_p"] <= 25.0
        ok = ok_h1 and ok_h2 and ok_dd and (st_f["trades"] >= 30)
        if ok:
            verdict = "**PASS**"
            passed.append(f"{v.tf.name} {v.code} `{v.session_label}` ({v.delay_ms}ms)")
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
            f"| **{v.tf.name}** | {v.code}: {v.label} | `{v.session_label}` | {v.delay_ms}ms | {st_f['trades']} ({st_f['tr_wk']:.2f}) | "
            f"{st_f['wr']:.1f}% | {st_f['hold_avg']:.0f}m / {st_f['hold_med']:.0f}m | {st_f['sp_avgwin']:.2f}% | "
            f"**{st_f['pf']:.3f}** ({st_f['pf1']:.3f}/{st_f['pf2']:.3f}) | {st_f['pf0']:.3f} | "
            f"**{st_h1['pf']:.3f}** | **{st_h2['pf']:.3f}** | **{st_f['dd_p']:.2f}%** ({st_f['dd_u']:.0f}) | "
            f"{st_f['exit_mix']} | {verdict} |"
        )
    lines.append("")
    if passed:
        lines.append(f"**Overall Gate Summary:** **{len(passed)}/{len(rows)} PASSED:** " + ", ".join(passed))
    else:
        lines.append(f"**Overall Gate Summary:** **0/{len(rows)} PASSED** — NONE met `H1 PF >= 1.15` AND `H2 PF >= 1.15` AND `Max Eq DD <= 25%`.")
    lines.append("")

    # Section 2: Detailed H1 vs H2 Breakdown (100ms)
    lines.append("## 2. Detailed Half 1 (`Dec 1–Jun 15`) vs Half 2 (`Jun 16–Dec 29`) Breakdown (`100ms` Runs)")
    lines.append("")
    lines.append("| TF | Variant | Session | Half | Trades (Tr/Wk) | WR % | Hold Avg/Med | Sp % AvgWin (GW) | **PF** (ex1/ex2) | PF (0-Sp) | Net (USC) | Max Eq DD | BUY / SELL PF |")
    lines.append("| :---: | --- | --- | --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: |")
    for v, trs, meta in rows:
        if v.delay_ms != 100:
            continue
        h1_trs = [t for t in trs if t.entry_time_msc < HALF_SPLIT_TS * 1000]
        h2_trs = [t for t in trs if t.entry_time_msc >= HALF_SPLIT_TS * 1000]
        for h_lbl, sub, wk in [("H1 (Dec–Jun15)", h1_trs, meta["weeks_h1"]), ("H2 (Jun16–Dec29)", h2_trs, meta["weeks_h2"])]:
            st = summarize_htf(sub, wk)
            lines.append(
                f"| {v.tf.name} | {v.code} | `{v.session_label}` | {h_lbl} | {st['trades']} ({st['tr_wk']:.2f}) | {st['wr']:.1f}% | "
                f"{st['hold_avg']:.0f}m / {st['hold_med']:.0f}m | {st['sp_avgwin']:.2f}% ({st['sp_gw']:.1f}%) | "
                f"**{st['pf']:.3f}** ({st['pf1']:.3f}/{st['pf2']:.3f}) | {st['pf0']:.3f} | {st['net']:+.1f} | "
                f"{st['dd_p']:.2f}% | {st['buy_pf']:.2f} / {st['sell_pf']:.2f} |"
            )
    lines.append("")

    # Section 3: Real Risk @ 0.01 lot vs 1,031.86 USC
    lines.append("## 3. Real SL & Risk at `0.01 lot` vs `1,031.86 USC` Live Cent Account (`100ms`)")
    lines.append("")
    lines.append("| TF | Variant | Session | SL p50 / Max (pips) | Risk @ `0.01 lot` (USC) | Risk % of `1,031.86 USC` (p50 / Max) | Lot for 0.50% Risk (`5.16 USC`) |")
    lines.append("| :---: | --- | --- | --- | --- | --- | ---: |")
    for v, trs, meta in rows:
        if v.delay_ms != 100:
            continue
        st = summarize_htf(trs, meta["weeks_total"])
        u50, umax = st["sl_p50"] * 0.10, st["sl_max"] * 0.10
        lot_t = np.floor(((CENT_REF_EQUITY * 0.005) / max(st["sl_p50"] * 10.0, 1e-9)) / 0.01) * 0.01 if st["sl_p50"] > 0 else 0.0
        lines.append(
            f"| {v.tf.name} | {v.code} | `{v.session_label}` | **{st['sl_p50']:.1f}p** / {st['sl_max']:.1f}p | "
            f"**{u50:.2f}** / {umax:.2f} USC | **{100*u50/CENT_REF_EQUITY:.3f}%** / {100*umax/CENT_REF_EQUITY:.3f}% | {lot_t:.2f} lot |"
        )
    lines.append("")
    return "\n".join(lines)


def main() -> None:
    parser = argparse.ArgumentParser(description="EURUSDc M15 & M30 B1 vs B2 Real-Tick Evaluator")
    parser.add_argument("--ticks-dir", type=Path, default=TICKS_DIR_DEFAULT)
    parser.add_argument("--report-out", type=Path, default=Path("reports/scalp_eurusd_m15_m30_report.md"))
    args = parser.parse_args()

    store = TickStore(args.ticks_dir)
    try:
        print(f"Loaded {len(store.mmaps)} EURUSDc tick files ({store.total_ticks:,} real ticks)")
        h1 = build_ohlc(store, 3600, track_first_tick=False)

        tf_specs = [
            TfSpec("M15", 900,  sl_atr_mult=2.0, min_sl_pips=12.0, max_sl_pips=30.0, min_tp_pips=10.0, time_stop_bars=12, flat_hour=20, flat_min=45),
            TfSpec("M30", 1800, sl_atr_mult=2.0, min_sl_pips=15.0, max_sl_pips=40.0, min_tp_pips=14.0, time_stop_bars=10, flat_hour=20, flat_min=30),
        ]
        concepts = [
            ("B1a", "Pullback BB(20,2.0)+H1 EMA50", 2.0, True, None, None),
            ("B1b", "Pullback BB(20,2.2)+H1 EMA50", 2.2, True, None, None),
            ("B2a", "Extreme BB(20,2.2)+ADX<=30+NoSpike", 2.2, False, 30.0, 2.0),
            ("B2b", "Extreme BB(20,2.5)+ADX<=30+NoSpike", 2.5, False, 30.0, 2.0),
        ]
        sessions = [
            ("All 01-20", 1, 20),
            ("Lon/NY 07-16", 7, 16),
        ]
        delays = [100, 250]

        rows: list[tuple[HtfVariant, list[EurTrade], dict[str, Any]]] = []
        for tf in tf_specs:
            bars = build_ohlc(store, tf.bar_seconds, track_first_tick=True)
            ind = precompute_tf_indicators(bars, h1, tf.bar_seconds)
            print(f"\n=== Testing {tf.name} ({len(bars['time']):,} bars) ===")
            for code, lbl, dev, req_h1, max_adx, max_rng in concepts:
                for s_lbl, s_lo, s_hi in sessions:
                    for d_ms in delays:
                        v = HtfVariant(tf, code, lbl, dev, req_h1, max_adx, max_rng, s_lbl, s_lo, s_hi, d_ms)
                        trs, meta = run_htf_variant(store, bars, ind, v)
                        rows.append((v, trs, meta))
                        st_f = summarize_htf(trs, meta["weeks_total"], dd_override=(meta["max_eq_dd_usc"], meta["max_eq_dd_pct"]))
                        st_h1 = summarize_htf([t for t in trs if t.entry_time_msc < HALF_SPLIT_TS * 1000], meta["weeks_h1"])
                        st_h2 = summarize_htf([t for t in trs if t.entry_time_msc >= HALF_SPLIT_TS * 1000], meta["weeks_h2"])
                        ok = (st_h1["pf"] >= 1.15) and (st_h2["pf"] >= 1.15) and (st_f["dd_p"] <= 25.0) and (st_f["trades"] >= 30)
                        print(
                            f"  {tf.name} {code} [{s_lbl:12s} {d_ms:3d}ms] n={st_f['trades']:3d} ({st_f['tr_wk']:.2f}/wk) | "
                            f"PF={st_f['pf']:.3f} (H1={st_h1['pf']:.3f}, H2={st_h2['pf']:.3f}, ex1={st_f['pf1']:.3f}, ex2={st_f['pf2']:.3f}, 0sp={st_f['pf0']:.3f}) | "
                            f"Sp%W={st_f['sp_avgwin']:4.1f}% | Hold={st_f['hold_avg']:4.0f}m | DD={st_f['dd_p']:5.2f}% | {'PASS' if ok else 'FAIL'}"
                        )

        md = build_report(rows, store.total_ticks)
        args.report_out.parent.mkdir(parents=True, exist_ok=True)
        args.report_out.write_text(md, encoding="utf-8")
        print(f"\nSaved report -> {args.report_out}")
    finally:
        store.close()


if __name__ == "__main__":
    main()
