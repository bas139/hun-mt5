"""Non-Overlapping Gold-Only (XAUUSDc) Walk-Forward Forensics + Dual Bootstrap Monte Carlo.

Diagnostic-only script (no EA modifications, no retraining). Enforces 100% realistic
non-overlapping execution (1 active position at a time using each exit mode's own exact
exit bar timestamp, plus post-SL cooldown matching MT5 live behavior):
1. Purged Rolling Walk-Forward (8 folds, 24h Embargo, MT5-parity indicators) on XAUUSDc M15 (60k bars).
2. Side-by-side Non-Overlapping comparison for Baseline, Simple BE, and 5-Step (both 2-TF and Quad-TF,
   with and without post-SL 3-bar cooldown).
3. Non-Overlapping Buy vs Sell split + Session observation (unfiltered) + Fold Regime table.
4. True Bootstrap Monte Carlo (replace=True, 3,000 runs) separately for BOTH Baseline AND Simple BE
   (Realistic: Slippage 0.02-0.06R, Drop 0% AND Harsh: Slippage 0.02-0.08R, Drop 7.5%).
5. Strict Hard Gate Verdict: PF >= 1.25 AND Max DD <= 25R on Non-Overlapping trades.
"""

from __future__ import annotations

import argparse
from datetime import datetime, timezone
from pathlib import Path
from typing import Any

import numpy as np
import pandas as pd

from src.backtest.quant_validation import (
    TF_SECONDS,
    compute_exit_metrics,
    filter_non_overlapping_trades,
    load_live_mt5_validation_dataset,
    run_monte_carlo_stress_test,
    run_rolling_walk_forward,
)


def _session_label(hour_utc: int) -> str:
    if 0 <= hour_utc < 7:
        return "Asia (00-06 UTC)"
    if 7 <= hour_utc < 13:
        return "London (07-12 UTC)"
    if 13 <= hour_utc < 21:
        return "New York (13-20 UTC)"
    return "Late/Roll (21-23 UTC)"


def _classify_regime(ret_pct: float, mean_adx: float, mean_chop: float) -> str:
    if abs(ret_pct) >= 4.0 and mean_adx >= 23.0:
        return "Strong Trend (" + ("UP" if ret_pct > 0 else "DN") + ")"
    if mean_chop >= 3.3 or mean_adx < 20.0:
        return "Choppy / Sideway"
    if ret_pct <= -1.5:
        return "Pullback / Reversal DN"
    if ret_pct >= 1.5:
        return "Grinding UP"
    return "Mixed / Transition"


def _fmt_row(label: str, m: Any) -> str:
    return (
        f"| {label} | {m.trades} | {m.win_rate_pct:.1f}% | {m.avg_win_r:+.3f}R | {m.avg_loss_r:+.3f}R | "
        f"**{m.expectancy_r:+.4f}R** | **{m.profit_factor:.3f}** | {m.total_r:+.2f}R | **{m.max_dd_r:.2f}R** |"
    )


def _run_strict_quad_filter(oos_df: pd.DataFrame) -> pd.DataFrame:
    if oos_df.empty:
        return oos_df
    mask = (
        (oos_df["dir_htf2_align"] > 0.0)
        & (oos_df["htf1_adx"] >= 20.0)
        & (oos_df["htf2_adx"] >= 18.0)
    )
    return oos_df.loc[mask].reset_index(drop=True)


def _fold_regime_table(
    folds: list[Any], no_df: pd.DataFrame, bars_df: pd.DataFrame, mode_col: str
) -> list[str]:
    lines = [
        "| Fold | Test Window (OOS) | Gold Move % | Avg ADX14 | Avg Chop6 | Regime | Trades | WR % | PF | Total R | Max DD (R) |",
        "| ---: | --- | ---: | ---: | ---: | --- | ---: | ---: | ---: | ---: | ---: |",
    ]
    b_times = bars_df["time"].to_numpy(dtype=np.int64)
    b_closes = bars_df["close"].to_numpy(dtype=np.float64)

    for f in folds:
        sub = no_df[no_df["wf_fold"] == f.fold_idx]
        m = compute_exit_metrics(mode_col, sub[mode_col].to_numpy() if len(sub) else np.array([]))
        t0 = int(datetime.strptime(f.test_start, "%Y-%m-%d").replace(tzinfo=timezone.utc).timestamp())
        t1 = int(datetime.strptime(f.test_end, "%Y-%m-%d").replace(tzinfo=timezone.utc).timestamp()) + 86400
        b_mask = (b_times >= t0) & (b_times <= t1)
        ret_pct = ((float(b_closes[b_mask][-1]) / float(b_closes[b_mask][0]) - 1.0) * 100.0) if np.any(b_mask) else 0.0
        mean_adx = float(sub["adx14"].mean()) if len(sub) else 0.0
        mean_chop = float(sub["chop6"].mean()) if len(sub) else 0.0
        regime = _classify_regime(ret_pct, mean_adx, mean_chop)
        lines.append(
            f"| {f.fold_idx} | {f.test_start}..{f.test_end} | {ret_pct:+.2f}% | {mean_adx:.1f} | {mean_chop:.2f} | "
            f"{regime} | {m.trades} | {m.win_rate_pct:.1f}% | {m.profit_factor:.2f} | {m.total_r:+.2f}R | {m.max_dd_r:.2f}R |"
        )
    return lines


def main() -> None:
    parser = argparse.ArgumentParser(description="Non-Overlapping Gold-Only Walk-Forward + Bootstrap MC")
    parser.add_argument("--symbol", type=str, default="XAUUSDc")
    parser.add_argument("--tf", type=str, default="M15")
    parser.add_argument("--bars", type=int, default=60000)
    parser.add_argument("--folds", type=int, default=8)
    parser.add_argument("--embargo-hours", type=float, default=24.0)
    parser.add_argument("--mc-runs", type=int, default=3000)
    args = parser.parse_args()

    sym = args.symbol
    tf_up = args.tf.upper()
    bar_sec = TF_SECONDS.get(tf_up, 900)
    report_path = Path(__file__).resolve().parent / "reports" / f"gold_{tf_up.lower()}_nonoverlap_report.md"

    print(f"Loading {sym} {tf_up} ({args.bars:,} bars, Gold-ONLY, Strict Non-Overlapping)...")
    gold_df, gold_bars, gold_src = load_live_mt5_validation_dataset(
        [(sym, tf_up)], bars_per_pair=args.bars, tp_r=1.50, allow_network=False
    )
    if gold_df.empty:
        print("No samples extracted.")
        return
    print(f"Extracted {len(gold_df):,} causal samples | sources={gold_src}")

    g_folds, g_oos = run_rolling_walk_forward(
        gold_df, n_folds=args.folds, embargo_hours=args.embargo_hours, top_quantile=0.75
    )
    g_quad_oos = _run_strict_quad_filter(g_oos)

    # Strict Non-Overlapping (1 position at a time) + MT5-exact (with 3-bar post-SL cooldown, 2x on streak)
    no_2tf: dict[str, pd.DataFrame] = {}
    no_quad: dict[str, pd.DataFrame] = {}
    no_quad_cd: dict[str, pd.DataFrame] = {}

    for mode in ("baseline", "simple_be", "step_lock_5"):
        no_2tf[mode] = filter_non_overlapping_trades(g_oos, mode, cooldown_bars_after_loss=0, bar_seconds=bar_sec)
        no_quad[mode] = filter_non_overlapping_trades(g_quad_oos, mode, cooldown_bars_after_loss=0, bar_seconds=bar_sec)
        no_quad_cd[mode] = filter_non_overlapping_trades(
            g_quad_oos, mode, cooldown_bars_after_loss=3, double_cooldown_on_streak=True, bar_seconds=bar_sec
        )

    m_2tf = {m: compute_exit_metrics(m, no_2tf[m][f"r_{m}"].to_numpy()) for m in ("baseline", "simple_be", "step_lock_5")}
    m_quad = {m: compute_exit_metrics(m, no_quad[m][f"r_{m}"].to_numpy()) for m in ("baseline", "simple_be", "step_lock_5")}
    m_quad_cd = {m: compute_exit_metrics(m, no_quad_cd[m][f"r_{m}"].to_numpy()) for m in ("baseline", "simple_be", "step_lock_5")}

    g_raw_bars = gold_bars[(sym, tf_up)]
    oos_start_ts = int(g_oos["time"].iloc[0])
    oos_bars = g_raw_bars[g_raw_bars["time"] >= oos_start_ts]
    spot_start, spot_end = float(oos_bars["close"].iloc[0]), float(oos_bars["close"].iloc[-1])
    spot_ret_pct = (spot_end / spot_start - 1.0) * 100.0
    span_start = datetime.fromtimestamp(int(g_raw_bars["time"].iloc[0]), tz=timezone.utc).strftime("%Y-%m-%d")
    span_end = datetime.fromtimestamp(int(g_raw_bars["time"].iloc[-1]), tz=timezone.utc).strftime("%Y-%m-%d")
    oos_span_start = datetime.fromtimestamp(oos_start_ts, tz=timezone.utc).strftime("%Y-%m-%d")
    total_mo = (int(g_raw_bars["time"].iloc[-1]) - int(g_raw_bars["time"].iloc[0])) / (86400.0 * 30.4)
    oos_mo = (int(g_raw_bars["time"].iloc[-1]) - oos_start_ts) / (86400.0 * 30.4)

    lines: list[str] = [
        f"# AuraQuant Non-Overlapping Gold-Only ({sym} {tf_up}) Report ({datetime.now().strftime('%Y-%m-%d %H:%M')})",
        "",
        f"- **History:** `{len(g_raw_bars):,}` {tf_up} bars (`{span_start}` .. `{span_end}` = `{total_mo:.1f}` months) | `{len(gold_df):,}` samples | **Gold-Only, NO Forex, NO Session Filter**",
        f"- **OOS Span:** `{oos_span_start}` .. `{span_end}` (`{oos_mo:.1f}` months) | `{len(g_folds)}` rolling folds (`Embargo = {args.embargo_hours:.0f}h`, `TP = 1.50R`, MT5-parity)",
        f"- **Gold Spot Move in OOS:** `{spot_start:.2f}` -> `{spot_end:.2f}` (**`{spot_ret_pct:+.2f}%`**)",
        f"- **Overlap Reduction:** Raw OOS signals (`2-TF={len(g_oos)}`, `Quad-TF={len(g_quad_oos)}`) -> Strict 1-Trade-at-a-Time Non-Overlapping",
        "",
        "## 1. Strict Non-Overlapping Walk-Forward Results (1 Active Position Max, Identical to MT5)",
        "| Configuration | Trades | WR % | Avg Win | Avg Loss | Expectancy | Profit Factor | Total R | Max DD (R) |",
        "| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: |",
        _fmt_row("2-TF Non-Overlap — Baseline (1.5R)", m_2tf["baseline"]),
        _fmt_row("2-TF Non-Overlap — Simple BE (1.0R->+0.05R)", m_2tf["simple_be"]),
        _fmt_row("2-TF Non-Overlap — 5-Step Ladder", m_2tf["step_lock_5"]),
        _fmt_row("Quad-TF Non-Overlap — Baseline (1.5R)", m_quad["baseline"]),
        _fmt_row("Quad-TF Non-Overlap — Simple BE (1.0R->+0.05R)", m_quad["simple_be"]),
        _fmt_row("Quad-TF Non-Overlap — 5-Step Ladder", m_quad["step_lock_5"]),
        _fmt_row("Quad-TF Non-Overlap + 3-Bar Loss CD — Baseline", m_quad_cd["baseline"]),
        _fmt_row("Quad-TF Non-Overlap + 3-Bar Loss CD — Simple BE", m_quad_cd["simple_be"]),
        _fmt_row("Quad-TF Non-Overlap + 3-Bar Loss CD — 5-Step", m_quad_cd["step_lock_5"]),
        "",
        "## 2. Non-Overlapping Buy vs Sell Split (Quad-TF Strict: Baseline & Simple BE)",
        "| Direction / Exit Mode | Trades | WR % | Avg Win | Avg Loss | Expectancy | Profit Factor | Total R | Max DD (R) |",
        "| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: |",
    ]

    for mode, label in [("baseline", "Baseline"), ("simple_be", "Simple BE")]:
        frame = no_quad[mode]
        for d_val, d_name in [(1, "BUY"), (-1, "SELL")]:
            sub = frame[frame["direction"] == d_val]
            m = compute_exit_metrics(f"{d_name}_{mode}", sub[f"r_{mode}"].to_numpy() if len(sub) else np.array([]))
            lines.append(_fmt_row(f"Quad-TF Non-Overlap {d_name} ({label})", m))

    lines += [
        "",
        "## 3. Non-Overlapping Session Observation (Unfiltered | Quad-TF Baseline & Simple BE)",
        "| Mode / Session (UTC) | Trades | WR % | Avg Win | Avg Loss | Expectancy | Profit Factor | Total R | Max DD (R) |",
        "| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: |",
    ]
    for mode, label in [("baseline", "Baseline"), ("simple_be", "Simple BE")]:
        tmp = no_quad[mode].copy()
        tmp["session"] = tmp["hour_utc"].map(_session_label)
        for sess_name in ["Asia (00-06 UTC)", "London (07-12 UTC)", "New York (13-20 UTC)", "Late/Roll (21-23 UTC)"]:
            sub = tmp[tmp["session"] == sess_name]
            m = compute_exit_metrics(sess_name, sub[f"r_{mode}"].to_numpy() if len(sub) else np.array([]))
            lines.append(_fmt_row(f"{label} | {sess_name}", m))

    lines += [
        "",
        "## 4. Non-Overlapping Fold-by-Fold Market Regime (Quad-TF `Simple BE`)",
        *_fold_regime_table(g_folds, no_quad["simple_be"], g_raw_bars, "r_simple_be"),
        "",
        f"## 5. True Bootstrap Monte Carlo (replace=True | {args.mc_runs:,} runs | BOTH Baseline & Simple BE)",
        "| Non-Overlap Strategy | Scenario | Risk/Trade | **Prob(Profit)** | Median Ret | 5th Pct Ret | Median Max DD | **95th Pct Max DD** | 99th Pct Max DD |",
        "| --- | --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: |",
    ]

    mc_targets = [
        ("Quad-TF Non-Overlap Baseline", no_quad["baseline"]["r_baseline"].to_numpy()),
        ("Quad-TF Non-Overlap Simple BE", no_quad["simple_be"]["r_simple_be"].to_numpy()),
        ("2-TF Non-Overlap Baseline", no_2tf["baseline"]["r_baseline"].to_numpy()),
        ("2-TF Non-Overlap Simple BE", no_2tf["simple_be"]["r_simple_be"].to_numpy()),
    ]
    for ds_label, r_arr in mc_targets:
        if len(r_arr) == 0:
            continue
        for scen_name, slip_rng, drop_pct in [
            ("Realistic (Slip 0.02-0.06R, Drop 0%)", (0.02, 0.06), 0.0),
            ("Harsh (Slip 0.02-0.08R, Drop 7.5%)", (0.02, 0.08), 7.5),
        ]:
            for rpct in (0.50, 1.00):
                mc = run_monte_carlo_stress_test(
                    r_arr,
                    n_runs=args.mc_runs,
                    risk_pct=rpct,
                    slippage_range_r=slip_rng,
                    drop_win_pct=drop_pct,
                    bootstrap=True,
                )
                lines.append(
                    f"| {ds_label} (n={len(r_arr)}) | {scen_name} | {mc.risk_pct:.2f}% | **{mc.prob_profit_pct:.1f}%** | "
                    f"{mc.median_return_pct:+.2f}% | {mc.p05_return_pct:+.2f}% | {mc.median_max_dd_pct:.2f}% | "
                    f"**{mc.p95_max_dd_pct:.2f}%** | {mc.p99_max_dd_pct:.2f}% |"
                )

    lines += ["", "## 6. Hard Gate Verdict (`PF >= 1.25` AND `Max DD <= 25R` on Non-Overlapping OOS)"]
    for label, m in [
        ("2-TF Non-Overlap Baseline", m_2tf["baseline"]),
        ("2-TF Non-Overlap Simple BE", m_2tf["simple_be"]),
        ("Quad-TF Non-Overlap Baseline", m_quad["baseline"]),
        ("Quad-TF Non-Overlap Simple BE", m_quad["simple_be"]),
        ("Quad-TF Non-Overlap + 3-Bar CD Baseline", m_quad_cd["baseline"]),
        ("Quad-TF Non-Overlap + 3-Bar CD Simple BE", m_quad_cd["simple_be"]),
    ]:
        ok = (m.profit_factor >= 1.25) and (m.max_dd_r <= 25.0)
        lines.append(f"- **{label}:** Trades=`{m.trades}` | PF=`{m.profit_factor:.3f}` | Max DD=`{m.max_dd_r:.2f}R` -> **{'PASS' if ok else 'FAIL'}**")

    md = "\n".join(lines) + "\n"
    report_path.parent.mkdir(parents=True, exist_ok=True)
    report_path.write_text(md, encoding="utf-8")
    print("\n" + md)
    print(f"Saved -> {report_path}")


if __name__ == "__main__":
    main()
