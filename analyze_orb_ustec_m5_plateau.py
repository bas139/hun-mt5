"""Final Decision Plateau Check on exp/orb-ustec-m5: BodyRatio(bar1) >= T.

Tests ONLY the single causal breakout-bar filter `BodyRatio(bar1) >= T` (NO HH/HL or LH/LL filter)
across T in {0.00 (ref), 0.50, 0.55, 0.60, 0.65} on two bases:
  1) Baseline + BodyRatio
  2) +Trend (H1 EMA50[1] + Slope_3, strictly closed shift 1) + BodyRatio
for both O1 (Fixed RR 2.0:1) & O2 (Uncapped Trail 2.5x M15 ATR) at 100ms & 250ms on 245.7M USTECm real ticks.

Strict Pass Criteria (after real spread, BOTH 100ms & 250ms):
  H1 PF >= 1.15 AND H2 PF >= 1.15 AND PF ex-Top2 >= 1.10 AND Max Eq DD <= 25.0%
  + Plateau stability across neighboring T (+-0.05) + sufficient trade count.
"""

from __future__ import annotations

from datetime import datetime
from pathlib import Path
from typing import Any

import pandas as pd

import analyze_orb_ustec_m5 as core

THRESHOLDS = [0.00, 0.50, 0.55, 0.60, 0.65]
REPORT_OUT = Path("reports/orb_ustec_m5_bodyratio_plateau.md")


def _gate_verdict(st_f: dict[str, Any], st_h1: dict[str, Any], st_h2: dict[str, Any]) -> tuple[bool, str]:
    ok_h1 = st_h1["pf"] >= 1.15
    ok_h2 = st_h2["pf"] >= 1.15
    ok_ex2 = st_f["pf2"] >= 1.10
    ok_dd = st_f["dd_p"] <= 25.0
    if ok_h1 and ok_h2 and ok_ex2 and ok_dd:
        return True, "**PASS (4/4)**"
    fails = []
    if not ok_h1:
        fails.append("H1<1.15")
    if not ok_h2:
        fails.append("H2<1.15")
    if not ok_ex2:
        fails.append("ex2<1.10")
    if not ok_dd:
        fails.append("DD>25%")
    return False, "FAIL (" + ", ".join(fails) + ")"


def main() -> None:
    print(f"Loading XAUUSDc_REAL (read-only) for Live Gold S2c2 reference...")
    xau_store = core.TickStore(core.XAU_TICKS_DIR)
    try:
        xau_m15 = core.build_ohlc(xau_store, 900, track_first_tick=False)
        xau_h1 = core.build_ohlc(xau_store, 3600, track_first_tick=False)
        xau_h4 = core.build_ohlc(xau_store, 14400, track_first_tick=False)
        arr_s2 = core.prepare_m15_market_arrays(pd.DataFrame(xau_m15), pd.DataFrame(xau_h1), pd.DataFrame(xau_h4))
        s2_all = core.run_s2_session_orb(arr_s2, total_cost_px=0.25, tp_r=None, trail_atr_mult=2.5, be_trigger_r=None, name="S2c2")
        s2_live = [
            t for t in s2_all
            if core.TEST_START_TS <= t.entry_time < core.TEST_END_EXCL_TS
            and t.sl_dist <= core.CENT_REF_EQUITY * 0.025 * 1.25
        ]
        print(f"  Live Gold S2c2 reference: {len(s2_live)} trades")
    finally:
        xau_store.close()

    print(f"\nLoading USTEC Real Ticks from {core.USTEC_TICKS_DIR}...")
    store = core.TickStore(core.USTEC_TICKS_DIR)
    try:
        total_ticks = store.total_ticks
        print(f"  Loaded {total_ticks:,} real ticks.")
        m5 = core.build_ohlc(store, 300, track_first_tick=True)
        m15 = core.build_ohlc(store, 900, track_first_tick=False)
        h1 = core.build_ohlc(store, 3600, track_first_tick=False)
        arr = core.prepare_m5_orb_arrays(m5, m15, h1)

        bases = [
            ("Baseline + BodyRatio", False),
            ("+Trend (H1 EMA50+Slope) + BodyRatio", True),
        ]
        exits = [
            ("O1", "O1 (RR 2.0:1)"),
            ("O2", "O2 (Trail 2.5x M15 ATR)"),
        ]

        rows_by_group: dict[tuple[str, str], list[dict[str, Any]]] = {}
        passed_nonref: list[dict[str, Any]] = []

        for base_lbl, use_tf in bases:
            for mode, exit_lbl in exits:
                key = (base_lbl, exit_lbl)
                rows_by_group[key] = []
                print(f"\n=== {base_lbl} | {exit_lbl} ===")
                for thr in THRESHOLDS:
                    for d_ms in (100, 250):
                        trs, meta = core.run_orb_ustec_m5(
                            store,
                            arr,
                            mode=mode,
                            delay_ms=d_ms,
                            use_trend_filter=use_tf,
                            min_body_ratio=thr,
                            trail_start_r=1.0,
                        )
                        st_f = core.summarize_trades(trs, core.MONTHS_TOTAL, dd_override=(meta["max_eq_dd_usc"], meta["max_eq_dd_pct"]))
                        st_h1 = core.summarize_trades([t for t in trs if t.entry_time_msc < core.HALF_SPLIT_TS * 1000], core.MONTHS_HALF)
                        st_h2 = core.summarize_trades([t for t in trs if t.entry_time_msc >= core.HALF_SPLIT_TS * 1000], core.MONTHS_HALF)
                        ov = core.analyze_s2c2_overlap(trs, s2_live) if d_ms == 100 else None
                        ok, verdict = _gate_verdict(st_f, st_h1, st_h2)
                        rec = {
                            "base": base_lbl,
                            "exit": exit_lbl,
                            "thr": thr,
                            "delay_ms": d_ms,
                            "st_f": st_f,
                            "st_h1": st_h1,
                            "st_h2": st_h2,
                            "meta": meta,
                            "ov": ov,
                            "ok": ok,
                            "verdict": verdict,
                        }
                        rows_by_group[key].append(rec)
                        if thr > 0.0 and ok:
                            passed_nonref.append(rec)
                        print(
                            f"  T={thr:.2f} | {d_ms:3d}ms | n={st_f['trades']:3d} ({st_f['tr_mo']:4.1f}/m) WR={st_f['wr']:4.1f}% "
                            f"PF={st_f['pf']:.3f} (ex1={st_f['pf1']:.3f} ex2={st_f['pf2']:.3f} 0Sp={st_f['pf0']:.3f}) | "
                            f"H1={st_h1['pf']:.3f} H2={st_h2['pf']:.3f} | B/S={st_f['buy_pf']:.2f}/{st_f['sell_pf']:.2f} | "
                            f"DD={st_f['dd_p']:4.2f}% ({st_f['dd_u']:5.0f}) | Net={st_f['net']:+6.1f} | {verdict}"
                        )
    finally:
        store.close()

    # Build Markdown report
    lines: list[str] = []
    now_str = datetime.now().strftime("%Y-%m-%d %H:%M")
    lines.append(f"# USTECc M5 ORB Final Decision Plateau Check: `BodyRatio(bar1) >= T` ({now_str})")
    lines.append("")
    lines.append("- **Dataset:** `245,711,148` official Exness `USTECm` Real Ticks (`2025-11` warmup + `2025.12.01–2026.12.29`), Deposit `10,000 USC`, Risk `0.50%`, Magic `202661`.")
    lines.append("- **Zero-Lookahead & Live-EA Execution Semantics:** Strictly closed `bar1` (`M5`), closed `H1 shift 1`, closed `M15 shift 1`. No HH/HL or LH/LL structure filter added. When `BodyRatio(bar1) < T`, that bar is skipped live (the day remains eligible if a later closed M5 bar inside `10:00–12:00 ET` breaks out with `BodyRatio >= T`).")
    lines.append("- **Plateau Grid:** `T = 0.00 (ref), 0.50, 0.55, 0.60, 0.65` across `Baseline + BodyRatio` and `+Trend + BodyRatio`, exits `O1` & `O2`, delays `100ms` & `250ms` (**32 plateau runs** + 8 reference runs).")
    lines.append("- **Pass Gates:** `H1 PF >= 1.15`, `H2 PF >= 1.15`, `PF ex-Top2 >= 1.10`, `Max Eq DD <= 25.0%` (BOTH `100ms` & `250ms`), plus neighboring-`T` (`+-0.05`) plateau stability and sufficient trade count.")
    lines.append("")
    lines.append(f"**Overall 4-Gate Pass Count (across 32 `T >= 0.50` runs):** **{len(passed_nonref)} / 32 PASSED**")
    lines.append("")

    for (base_lbl, exit_lbl), recs in rows_by_group.items():
        lines.append(f"## {base_lbl} — {exit_lbl}")
        lines.append("")
        lines.append("| T | Delay | Trades (Tr/Mo) | WR % | **PF Full** | **PF ex1 / ex2** | PF (0-Sp) | **H1 PF** (n) | **H2 PF** (n) | BUY / SELL PF | **Max Eq DD** | Net (USC) | BR Rej | **Verdict** |")
        lines.append("| ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | --- |")
        for r in recs:
            sf, s1, s2, m = r["st_f"], r["st_h1"], r["st_h2"], r["meta"]
            t_lbl = "**0.00 (ref)**" if r["thr"] == 0.0 else f"**{r['thr']:.2f}**"
            lines.append(
                f"| {t_lbl} | {r['delay_ms']}ms | {sf['trades']} ({sf['tr_mo']:.1f}) | {sf['wr']:.1f}% | "
                f"**{sf['pf']:.3f}** | {sf['pf1']:.3f} / **{sf['pf2']:.3f}** | {sf['pf0']:.3f} | "
                f"**{s1['pf']:.3f}** ({s1['trades']}) | **{s2['pf']:.3f}** ({s2['trades']}) | "
                f"{sf['buy_pf']:.2f} / {sf['sell_pf']:.2f} | **{sf['dd_p']:.2f}%** ({sf['dd_u']:.0f}) | "
                f"{sf['net']:+.1f} | {m['body_ratio_reject']} | {r['verdict']} |"
            )
        lines.append("")

    if passed_nonref:
        lines.append("## Passing Candidates — Real `0.05 MinLot` Risk & Gold S2c2 Overlap (`100ms`)")
        lines.append("")
        lines.append("| Candidate | Trades | SL p50/p90/Max | Risk @0.05 (p50/Max USC & %) | Time Overlap w/ S2c2 | Max Comb SL (% 1,031) | Daily R Corr (All / Ov) |")
        lines.append("| --- | ---: | ---: | ---: | ---: | ---: | ---: |")
        for r in passed_nonref:
            if r["delay_ms"] != 100 or r["ov"] is None:
                continue
            sf, ov = r["st_f"], r["ov"]
            p50p = 100.0 * sf["risk_minlot_p50"] / core.CENT_REF_EQUITY
            maxp = 100.0 * sf["risk_minlot_max"] / core.CENT_REF_EQUITY
            lines.append(
                f"| {r['base']} {r['exit']} T={r['thr']:.2f} | {sf['trades']} | {sf['sl_p50']:.1f}/{sf['sl_p90']:.1f}/{sf['sl_max']:.1f} | "
                f"{sf['risk_minlot_p50']:.2f} ({p50p:.2f}%) / {sf['risk_minlot_max']:.2f} ({maxp:.2f}%) | "
                f"{ov['time_ov_cnt']} ({ov['time_ov_pct']:.1f}%) | {ov['max_comb_sl_usc']:.1f} ({ov['max_comb_sl_pct']:.2f}%) | "
                f"{ov['daily_r_corr_all']:+.3f} / {ov['daily_r_corr_ov']:+.3f} |"
            )
        lines.append("")

    REPORT_OUT.parent.mkdir(parents=True, exist_ok=True)
    REPORT_OUT.write_text("\n".join(lines) + "\n", encoding="utf-8")
    print(f"\nReport written -> {REPORT_OUT}")


if __name__ == "__main__":
    main()
