"""Mode B Focused Follow-Up Study: B1 (Trend Pullback) vs B2 (Extreme Mean-Reversion + Regime Guard).

Runs strictly on the exact Exness Real Tick dataset (`XAUUSDc_REAL`, 2025-11 warmup +
2025.12.01-2026.12.29 test window) with millisecond Execution Delay (100 ms & 250 ms)
and compares two session windows (`07:00-16:00 UTC` vs `01:00-20:00 UTC`) across
Half 1 (`Dec 1 - Jun 15`) and Half 2 (`Jun 16 - Dec 29`) with zero parameter optimization.

Pass Gate (strict, after real spread):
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

from analyze_scalp_ab import (
    CENT_REF_EQUITY,
    HALF_SPLIT_TS,
    MONEY_PER_USD_PER_LOT,
    TEST_END_EXCL_TS,
    TEST_START_TS,
    TICKS_DIR_DEFAULT,
    MultiFileTickStore,
    ScalpConfig,
    ScalpTrade,
    build_ohlc_from_ticks,
    compute_s2c2_intervals,
    compute_s2c2_overlap,
    compute_safe_lot,
    compute_subset_metrics,
)
from src.ml.indicators import mt5_adx, mt5_atr, mt5_ema


@dataclass(frozen=True)
class ModeBVariant:
    code: str          # e.g. B1a, B1b, B2a, B2b
    family: str        # "B1_PULLBACK" or "B2_EXTREME_GUARD"
    label: str
    bb_dev: float
    require_h1_ema50: bool
    max_adx14: float | None
    max_bar_range_atr: float | None
    session_label: str  # "07-16" or "01-20"
    session_start_hour: int
    session_end_hour: int
    flat_hour: int
    flat_min: int
    delay_ms: int


def precompute_m5_b_indicators(
    m5: dict[str, np.ndarray],
    h1: dict[str, np.ndarray],
) -> dict[str, np.ndarray]:
    """Precompute exact MT5-parity M5 indicators and causal H1 EMA50 alignment once."""
    times = m5["time"]
    highs = m5["high"]
    lows = m5["low"]
    closes = m5["close"]

    atr14 = mt5_atr(highs, lows, closes, 14)
    adx14, _, _ = mt5_adx(highs, lows, closes, 14)
    c_s = pd.Series(closes)
    bb_mid = c_s.rolling(20).mean().to_numpy(dtype=np.float64)
    bb_std = c_s.rolling(20).std(ddof=0).to_numpy(dtype=np.float64)

    # Strictly causal H1 bar closed at or before M5 bar1 close (t_h1 + 3600 <= t_m5 + 300)
    h1_times = h1["time"]
    h1_closes = h1["close"]
    h1_ema50 = mt5_ema(h1_closes, 50)
    h1_close_times = h1_times + 3600

    m5_close_times = times + 300
    h1_idxs = np.searchsorted(h1_close_times, m5_close_times, side="right") - 1

    n = len(times)
    h1_trend = np.zeros(n, dtype=np.int8)
    valid = h1_idxs >= 50  # require full 50-bar EMA50 warmup on H1
    v_idx = h1_idxs[valid]
    c_h1 = h1_closes[v_idx]
    e_h1 = h1_ema50[v_idx]
    h1_trend[valid] = np.where(c_h1 > e_h1, 1, np.where(c_h1 < e_h1, -1, 0)).astype(np.int8)

    hours = ((times % 86400) // 3600).astype(np.int32)
    minutes = ((times % 3600) // 60).astype(np.int32)

    return {
        "atr14": atr14,
        "adx14": adx14,
        "bb_mid": bb_mid,
        "bb_std": bb_std,
        "h1_trend": h1_trend,
        "bar_range": highs - lows,
        "hours": hours,
        "minutes": minutes,
    }


def run_mode_b_variant(
    store: MultiFileTickStore,
    m5: dict[str, np.ndarray],
    ind: dict[str, np.ndarray],
    v: ModeBVariant,
) -> tuple[list[ScalpTrade], dict[str, Any]]:
    """Run exact real-tick simulation for a Mode B1 or B2 variant."""
    base_cfg = ScalpConfig(
        mode="B",
        name=v.label,
        magic=202652,
        deposit_usc=10000.0,
        risk_pct=0.50,
        max_lot=10.00,
        max_risk_overshoot=1.25,
        max_spread_usd=0.50,
        max_spread_sl_ratio=0.10,
        atr_period=14,
        sl_atr_mult=1.50,
        min_sl_usd=5.00,
        max_sl_usd=15.00,
        min_tp_usd=5.00,
        time_stop_bars=9,
        cooldown_bars=1,
        session_start_hour=v.session_start_hour,
        session_end_hour=v.session_end_hour,
        flat_hour=v.flat_hour,
        flat_min=v.flat_min,
        bb_period=20,
        bb_dev=v.bb_dev,
        mode_b_dynamic_mid=True,
        delay_ms=v.delay_ms,
    )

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

    balance = base_cfg.deposit_usc
    peak_eq = balance
    max_eq_dd_usc = 0.0
    max_eq_dd_pct = 0.0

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
        "filter_reject_trend": 0,
        "filter_reject_adx": 0,
        "filter_reject_spike": 0,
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
                mode=v.code,
                delay_ms=v.delay_ms,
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

        # 1. Open position tick scan & OnNewBar exit rules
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
                pos_scan_fi = fi0
                pos_scan_idx = idx0
                pos_held_bars += 1
                h1 = int(hours[i - 1])
                m1 = int(minutes[i - 1])
                is_flat = (h1 > v.flat_hour) or (h1 == v.flat_hour and m1 >= v.flat_min)
                is_time_stop = pos_held_bars >= base_cfg.time_stop_bars
                is_mid_close = False
                if np.isfinite(bb_mid[i - 1]):
                    c1_val = float(closes[i - 1])
                    if (pos_dir > 0 and c1_val >= bb_mid[i - 1]) or (pos_dir < 0 and c1_val <= bb_mid[i - 1]):
                        is_mid_close = True

                if is_flat or is_time_stop or is_mid_close:
                    why = "SESSION_FLAT" if is_flat else ("TIME_STOP" if is_time_stop else "MIDLINE_CLOSE")
                    _, _, ex_msc, ex_bid, ex_ask = store.quote_at_or_before(bar0_msc + v.delay_ms, fi0)
                    ex_px = ex_bid if pos_dir > 0 else ex_ask
                    _close_pos(max(bar0_msc + v.delay_ms, ex_msc), ex_px, why, pos_min_eq)

        if pos_open:
            continue

        # 2. Cooldown & Session Window
        bar1_t = int(times[i - 1])
        if last_exit_bar_time > 0 and bar1_t < last_exit_bar_time + base_cfg.cooldown_bars * 300:
            continue

        h1 = int(hours[i - 1])
        if not (v.session_start_hour <= h1 < v.session_end_hour):
            continue

        # 3. Core BB outer close trigger on bar1
        a1 = float(atr14[i - 1])
        u1 = float(bb_up[i - 1])
        l1 = float(bb_lo[i - 1])
        m1_bb = float(bb_mid[i - 1])
        if not (np.isfinite(a1) and a1 > 0.0 and np.isfinite(u1) and np.isfinite(l1) and np.isfinite(m1_bb)):
            continue

        c1 = float(closes[i - 1])
        direction = 0
        if c1 < l1:
            direction = 1
        elif c1 > u1:
            direction = -1
        if direction == 0:
            continue

        # 4. Concept-Specific Filter (B1 or B2)
        if v.require_h1_ema50:
            tr_h1 = int(h1_trend[i - 1])
            if tr_h1 != direction:
                counters["filter_reject_trend"] += 1
                continue

        if v.max_adx14 is not None:
            if float(adx14[i - 1]) > v.max_adx14:
                counters["filter_reject_adx"] += 1
                continue

        if v.max_bar_range_atr is not None:
            if float(bar_range[i - 1]) > v.max_bar_range_atr * a1:
                counters["filter_reject_spike"] += 1
                continue

        # 5. Real-Time Spread & SL/TP Guardrails
        rec0 = store.mmaps[fi0][idx0]
        bid0 = float(rec0["bid"])
        ask0 = float(rec0["ask"])
        spread0 = ask0 - bid0
        if ask0 <= 0.0 or bid0 <= 0.0 or spread0 < 0.0:
            continue

        sl_dist = max(base_cfg.min_sl_usd, min(base_cfg.max_sl_usd, base_cfg.sl_atr_mult * a1))
        if spread0 > base_cfg.max_spread_usd or spread0 > base_cfg.max_spread_sl_ratio * sl_dist:
            counters["spread_reject"] += 1
            continue

        entry_quote0 = ask0 if direction > 0 else bid0
        sl_px = round(entry_quote0 - direction * sl_dist, 3)
        tp_px = round(m1_bb, 3)
        tp_dist = direction * (tp_px - entry_quote0)
        if tp_dist < base_cfg.min_tp_usd:
            counters["tp_floor_reject"] += 1
            continue

        lot = compute_safe_lot(balance, sl_dist, base_cfg)
        if lot <= 0.0:
            counters["risk_reject"] += 1
            continue

        # 6. Millisecond Execution Delay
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
        pos_entry_quote = entry_quote0
        pos_fill_px = fill_px
        pos_entry_msc = bar0_msc + v.delay_ms
        pos_entry_spread = spread0
        pos_latency_slip = direction * (fill_px - entry_quote0)
        pos_sl_dist = sl_dist
        pos_tp_dist = tp_dist
        pos_sl_px = sl_px
        pos_tp_px = tp_px
        pos_held_bars = 0
        pos_entry_hour = h1
        init_mtm = fill_bid if direction > 0 else fill_ask
        pos_min_eq = balance + direction * (init_mtm - fill_px) * lot * MONEY_PER_USD_PER_LOT
        _record_eq_dd(pos_min_eq)
        pos_scan_fi = fill_fi
        pos_scan_idx = fill_idx + 1

    if pos_open:
        last_rec = store.mmaps[-1][-1]
        ex_px = float(last_rec["bid"]) if pos_dir > 0 else float(last_rec["ask"])
        _close_pos(int(last_rec["time_msc"]), ex_px, "END_OF_TEST", pos_min_eq)

    def _count_mon_fri(ts_arr: np.ndarray) -> int:
        if len(ts_arr) == 0:
            return 1
        dti = pd.to_datetime(ts_arr, unit="s", utc=True)
        return max(1, int(dti[dti.day_of_week < 5].normalize().nunique()))

    meta = {
        "final_balance": balance,
        "net_pnl_usc": balance - base_cfg.deposit_usc,
        "max_eq_dd_usc": max_eq_dd_usc,
        "max_eq_dd_pct": max_eq_dd_pct,
        "trading_days_total": _count_mon_fri(times[(times >= TEST_START_TS) & (times < TEST_END_EXCL_TS)]),
        "trading_days_h1": _count_mon_fri(times[(times >= TEST_START_TS) & (times < HALF_SPLIT_TS)]),
        "trading_days_h2": _count_mon_fri(times[(times >= HALF_SPLIT_TS) & (times < TEST_END_EXCL_TS)]),
        **counters,
    }
    return trades, meta


def exit_mix_str(trades: list[ScalpTrade]) -> str:
    n = max(len(trades), 1)
    tp = sum(1 for t in trades if t.exit_reason == "TP")
    sl = sum(1 for t in trades if t.exit_reason == "SL")
    mid = sum(1 for t in trades if t.exit_reason == "MIDLINE_CLOSE")
    ts = sum(1 for t in trades if t.exit_reason == "TIME_STOP")
    return f"{100*tp/n:.0f}% / {100*sl/n:.0f}% / {100*mid/n:.0f}% / {100*ts/n:.0f}%"


def build_report(
    rows: list[tuple[ModeBVariant, list[ScalpTrade], dict[str, Any], dict[str, Any]]],
    s2_live_cnt: int,
    total_ticks: int,
) -> str:
    lines: list[str] = []
    now_str = datetime.now().strftime("%Y-%m-%d %H:%M")
    lines.append(f"# Mode B Focused Follow-Up Report: B1 (Trend Pullback) vs B2 (Extreme MR + Regime Guard) ({now_str})")
    lines.append("")
    lines.append(f"- **Dataset:** Exact Exness Real Ticks (`XAUUSDc_REAL`, `{total_ticks:,}` ticks; test `2025.12.01–2026.12.29` = `278` Mon–Fri trading days; note `2026-03` missing Mar 30–31)")
    lines.append("- **Shared Cost & Risk Rules (Locked):** `10,000 USC`, `0.50%` risk, `Spread <= 0.50 USD` & `<= 10% SL`, `SL = clamp(1.5×M5_ATR14, 5–15 USD)`, `TP = BB_Mid (>= 5.0 USD)` + live Midline close, `Time-Stop = 45 min`, `Cooldown = 1 bar`, Non-Martingale 1 pos max")
    lines.append("- **Concepts Tested (Canonical, Zero Grid Tuning):**")
    lines.append("  - **B1a / B1b (Trend Pullback):** M5 close outside `BB(20, 2.0)` or `BB(20, 2.2)` **ONLY in direction of causal closed H1 `EMA(50)`** (`H1 Close > EMA50` → BUY only, `H1 Close < EMA50` → SELL only)")
    lines.append("  - **B2a / B2b (Extreme Mean-Reversion + Regime Guard):** M5 close outside `BB(20, 2.3)` or `BB(20, 2.5)` + **`M5 ADX(14) <= 30`** + **Anti-Spike `BarRange <= 2.0 × M5_ATR14`**")
    lines.append("- **Strict Pass Gate:** **`Half 1 PF >= 1.15`** AND **`Half 2 PF >= 1.15`** (after real spread) AND **`Max Equity DD <= 25.0%`**")
    lines.append("")

    # Section 1: Full Scorecard & Pass/Fail Verdict (100ms and 250ms)
    lines.append("## 1. Master Scorecard & Pass/Fail Gate Verdict (`2025.12.01–2026.12.29`)")
    lines.append("")
    lines.append("| Variant | Session | Delay | Trades (Tr/d) | WR % | **PF Full** | PF ex1 / ex2 | PF (0-Sp) | **H1 PF** | **H2 PF** | **Max Eq DD** | Exit Mix (TP/SL/Mid/TS) | S2c2 Ov (Same) | **Gate Verdict** |")
    lines.append("| --- | --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | --- | ---: | --- |")

    passed_cases: list[str] = []
    for v, trs, meta, ov_live in rows:
        st_full = compute_subset_metrics(
            trs,
            meta["trading_days_total"],
            10000.0,
            true_eq_dd_override=(meta["max_eq_dd_usc"], meta["max_eq_dd_pct"]),
        )
        h1_trs = [t for t in trs if t.entry_time_msc < HALF_SPLIT_TS * 1000]
        h2_trs = [t for t in trs if t.entry_time_msc >= HALF_SPLIT_TS * 1000]
        st_h1 = compute_subset_metrics(h1_trs, meta["trading_days_h1"], 10000.0)
        st_h2 = compute_subset_metrics(h2_trs, meta["trading_days_h2"], 10000.0)

        pass_h1 = st_h1["pf"] >= 1.15
        pass_h2 = st_h2["pf"] >= 1.15
        pass_dd = st_full["max_eq_dd_pct"] <= 25.0
        ok = pass_h1 and pass_h2 and pass_dd
        if ok:
            verdict = "**PASS**"
            passed_cases.append(f"{v.code} {v.session_label} ({v.delay_ms}ms)")
        else:
            fails = []
            if not pass_h1:
                fails.append(f"H1<1.15")
            if not pass_h2:
                fails.append(f"H2<1.15")
            if not pass_dd:
                fails.append(f"DD>25%")
            verdict = "FAIL (" + ", ".join(fails) + ")"

        lines.append(
            f"| {v.code}: {v.label} | `{v.session_label}` | {v.delay_ms}ms | {st_full['trades']} ({st_full['trades_per_day']:.2f}) | "
            f"{st_full['wr_pct']:.1f}% | **{st_full['pf']:.3f}** | {st_full['pf_ex1']:.3f} / {st_full['pf_ex2']:.3f} | "
            f"{st_full['pf_no_spread']:.3f} | **{st_h1['pf']:.3f}** | **{st_h2['pf']:.3f}** | "
            f"**{st_full['max_eq_dd_pct']:.2f}%** ({st_full['max_eq_dd_usc']:.0f}) | {exit_mix_str(trs)} | "
            f"{ov_live['overlap_scalp_pct']:.1f}% ({ov_live['same_dir_pct']:.1f}%) | {verdict} |"
        )
    lines.append("")
    if passed_cases:
        lines.append(f"**Overall Gate Summary:** {len(passed_cases)}/{len(rows)} cases PASSED: " + ", ".join(passed_cases))
    else:
        lines.append(f"**Overall Gate Summary:** **0/{len(rows)} cases PASSED** — NONE met `H1 PF >= 1.15` AND `H2 PF >= 1.15` AND `Max Eq DD <= 25%`.")
    lines.append("")

    # Section 2: Detailed Half 1 vs Half 2 Table for ALL cases
    lines.append("## 2. Detailed Half 1 (`Dec 1–Jun 15`) vs Half 2 (`Jun 16–Dec 29`) Breakdown (All 16 Runs)")
    lines.append("")
    lines.append("| Variant | Session | Delay | Half | Trades (Tr/d) | WR % | Hold Avg/Med | Sp % AvgWin | **PF** | PF ex1 / ex2 | Net (USC) | Max Eq DD | BUY / SELL (PF) |")
    lines.append("| --- | --- | ---: | --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: |")
    for v, trs, meta, _ in rows:
        h1_trs = [t for t in trs if t.entry_time_msc < HALF_SPLIT_TS * 1000]
        h2_trs = [t for t in trs if t.entry_time_msc >= HALF_SPLIT_TS * 1000]
        for h_lbl, sub, td in [("H1 (Dec–Jun15)", h1_trs, meta["trading_days_h1"]), ("H2 (Jun16–Dec29)", h2_trs, meta["trading_days_h2"])]:
            st = compute_subset_metrics(sub, td, 10000.0)
            lines.append(
                f"| {v.code} | `{v.session_label}` | {v.delay_ms}ms | {h_lbl} | {st['trades']} ({st['trades_per_day']:.2f}) | "
                f"{st['wr_pct']:.1f}% | {st['avg_hold_min']:.1f}m / {st['med_hold_min']:.1f}m | {st['sp_pct_avg_win']:.2f}% | "
                f"**{st['pf']:.3f}** | {st['pf_ex1']:.3f} / {st['pf_ex2']:.3f} | {st['net_usc']:+.1f} | "
                f"{st['max_eq_dd_pct']:.2f}% | {st['buy_pf']:.2f} / {st['sell_pf']:.2f} |"
            )
    lines.append("")

    # Section 3: S2c2 Live Overlap & 0.01 lot Risk on 1,031.86 USC (100ms summary)
    lines.append(f"## 3. S2c2 Live Overlap (`{s2_live_cnt}` trades passing 1,031.86 USC Hard-Reject) & Real SL @ `0.01 lot` (`100ms`)")
    lines.append("")
    lines.append("| Variant | Session | SL p50 / p90 / Max (USD = USC) | Risk % of 1,031.86 (p50 / Max) | Overlap Live S2c2 | Same-Dir w/ S2c2 | Max Combined SL @0.01 (% of 1,031) | Avg Hold (Avg/Med) |")
    lines.append("| --- | --- | --- | --- | ---: | ---: | ---: | ---: |")
    for v, trs, meta, ov_live in rows:
        if v.delay_ms != 100:
            continue
        st = compute_subset_metrics(trs, meta["trading_days_total"], 10000.0)
        lines.append(
            f"| {v.code}: {v.label} | `{v.session_label}` | **{st['sl_p50']:.2f}** / {st['sl_p90']:.2f} / {st['sl_max']:.2f} | "
            f"**{100*st['sl_p50']/CENT_REF_EQUITY:.2f}%** / {100*st['sl_max']/CENT_REF_EQUITY:.2f}% | "
            f"{ov_live['overlap_scalp_cnt']} ({ov_live['overlap_scalp_pct']:.1f}%) | "
            f"{ov_live['same_dir_cnt']} ({ov_live['same_dir_pct']:.1f}%) | "
            f"{ov_live['max_combined_sl_usc_001']:.1f} USC ({ov_live['max_combined_sl_pct_1031']:.2f}%) | "
            f"{st['avg_hold_min']:.1f}m / {st['med_hold_min']:.1f}m |"
        )
    lines.append("")
    return "\n".join(lines)


def main() -> None:
    parser = argparse.ArgumentParser(description="Mode B Focused Follow-Up: B1 Trend Pullback vs B2 Extreme MR + Regime Guard")
    parser.add_argument("--ticks-dir", type=Path, default=TICKS_DIR_DEFAULT)
    parser.add_argument("--report-out", type=Path, default=Path("reports/scalp_mode_b_followup_report.md"))
    args = parser.parse_args()

    store = MultiFileTickStore(args.ticks_dir)
    try:
        print(f"Loaded {len(store.mmaps)} tick files ({store.total_ticks:,} ticks)")
        s2_raw = compute_s2c2_intervals(store)
        s2_live = [t for t in s2_raw if t.sl_dist <= CENT_REF_EQUITY * 0.025 * 1.25]
        print(f"S2c2 reference: {len(s2_raw)} raw | {len(s2_live)} live-filtered (1,031.86 USC Hard-Reject)")

        m5 = build_ohlc_from_ticks(store, 300, track_first_tick=True)
        h1 = build_ohlc_from_ticks(store, 3600, track_first_tick=False)
        ind = precompute_m5_b_indicators(m5, h1)
        print(f"Precomputed M5 ({len(m5['time']):,} bars) + H1 ({len(h1['time']):,} bars) causal indicators.")

        concept_specs = [
            ("B1a", "B1_PULLBACK", "Pullback BB(20,2.0)+H1 EMA50", 2.0, True, None, None),
            ("B1b", "B1_PULLBACK", "Pullback BB(20,2.2)+H1 EMA50", 2.2, True, None, None),
            ("B2a", "B2_EXTREME_GUARD", "Extreme BB(20,2.3)+ADX<=30+NoSpike", 2.3, False, 30.0, 2.0),
            ("B2b", "B2_EXTREME_GUARD", "Extreme BB(20,2.5)+ADX<=30+NoSpike", 2.5, False, 30.0, 2.0),
        ]
        sessions = [
            ("07-16", 7, 16, 16, 55),
            ("01-20", 1, 20, 20, 45),
        ]
        delays = [100, 250]

        variants: list[ModeBVariant] = []
        for code, fam, lbl, dev, req_h1, max_adx, max_rng in concept_specs:
            for s_lbl, s_lo, s_hi, f_h, f_m in sessions:
                for d_ms in delays:
                    variants.append(
                        ModeBVariant(
                            code=code,
                            family=fam,
                            label=lbl,
                            bb_dev=dev,
                            require_h1_ema50=req_h1,
                            max_adx14=max_adx,
                            max_bar_range_atr=max_rng,
                            session_label=s_lbl,
                            session_start_hour=s_lo,
                            session_end_hour=s_hi,
                            flat_hour=f_h,
                            flat_min=f_m,
                            delay_ms=d_ms,
                        )
                    )

        rows: list[tuple[ModeBVariant, list[ScalpTrade], dict[str, Any], dict[str, Any]]] = []
        for v in variants:
            trs, meta = run_mode_b_variant(store, m5, ind, v)
            ov_live = compute_s2c2_overlap(trs, s2_live)
            rows.append((v, trs, meta, ov_live))

            st_f = compute_subset_metrics(
                trs, meta["trading_days_total"], 10000.0,
                true_eq_dd_override=(meta["max_eq_dd_usc"], meta["max_eq_dd_pct"]),
            )
            st_h1 = compute_subset_metrics([t for t in trs if t.entry_time_msc < HALF_SPLIT_TS * 1000], meta["trading_days_h1"], 10000.0)
            st_h2 = compute_subset_metrics([t for t in trs if t.entry_time_msc >= HALF_SPLIT_TS * 1000], meta["trading_days_h2"], 10000.0)
            ok = (st_h1["pf"] >= 1.15) and (st_h2["pf"] >= 1.15) and (st_f["max_eq_dd_pct"] <= 25.0)
            print(
                f"  {v.code} [{v.session_label} {v.delay_ms:3d}ms] n={st_f['trades']:4d} ({st_f['trades_per_day']:.2f}/d) | "
                f"PF={st_f['pf']:.3f} (H1={st_h1['pf']:.3f}, H2={st_h2['pf']:.3f}, ex1={st_f['pf_ex1']:.3f}, ex2={st_f['pf_ex2']:.3f}) | "
                f"DD={st_f['max_eq_dd_pct']:5.2f}% | S2Ov={ov_live['overlap_scalp_pct']:4.1f}% | {'PASS' if ok else 'FAIL'}"
            )

        md = build_report(rows, len(s2_live), store.total_ticks)
        args.report_out.parent.mkdir(parents=True, exist_ok=True)
        args.report_out.write_text(md, encoding="utf-8")
        print(f"\nSaved report -> {args.report_out}")
    finally:
        store.close()


if __name__ == "__main__":
    main()
