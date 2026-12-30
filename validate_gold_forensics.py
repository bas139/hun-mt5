"""Deep Gold-Only (XAUUSDc) Walk-Forward Forensics with True Bootstrap Monte Carlo.

Diagnostic-only script (no EA modifications). Evaluates XAUUSDc alone (no Forex mixed in,
no post-hoc session filter applied) on deep MT5 history:
1. Purged Rolling Walk-Forward (8 folds, 24h Embargo, MT5-parity indicators) on XAUUSDc (default M15, 60k bars)
   comparing standard 2-TF vs strict Quad-TF production filter across Baseline / Simple BE / 5-Step.
2. Buy vs Sell split + underlying Gold spot move during OOS.
3. Trading Session breakdown (Asia / London / New York / Late UTC — observation only, unfiltered).
4. Fold-by-Fold Market Regime diagnosis.
5. True Bootstrap Monte Carlo (replace=True, 3,000 runs): Realistic (Slippage 0.02-0.06R, 0% win drop) vs Harsh.
6. Strict Hard Gate Verdict: PF >= 1.25 AND Max DD <= 25R.
"""

from __future__ import annotations

import argparse
from datetime import datetime, timezone
from pathlib import Path
from typing import Any

import numpy as np
import pandas as pd

from src.backtest.quant_validation import (
    compare_exit_modes_ab,
    compute_exit_metrics,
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


def _format_metrics_row(label: str, m: Any) -> str:
    return (
        f"| {label} | {m.trades} | {m.win_rate_pct:.1f}% | {m.avg_win_r:+.3f}R | {m.avg_loss_r:+.3f}R | "
        f"**{m.expectancy_r:+.4f}R** | **{m.profit_factor:.3f}** | {m.total_r:+.2f}R | **{m.max_dd_r:.2f}R** |"
    )


def _fold_regime_table(
    folds: list[Any], oos_df: pd.DataFrame, bars_df: pd.DataFrame, mode_col: str
) -> list[str]:
    lines = [
        "| Fold | Test Window (OOS) | Gold Move % | Avg ADX14 | Avg Chop6 | Regime | Trades | WR % | PF | Total R | Max DD (R) |",
        "| ---: | --- | ---: | ---: | ---: | --- | ---: | ---: | ---: | ---: | ---: |",
    ]
    b_times = bars_df["time"].to_numpy(dtype=np.int64)
    b_closes = bars_df["close"].to_numpy(dtype=np.float64)

    for f in folds:
        sub = oos_df[oos_df["wf_fold"] == f.fold_idx]
        m = compute_exit_metrics(mode_col, sub[mode_col].to_numpy() if len(sub) else np.array([]))
        t0 = int(datetime.strptime(f.test_start, "%Y-%m-%d").replace(tzinfo=timezone.utc).timestamp())
        t1 = int(datetime.strptime(f.test_end, "%Y-%m-%d").replace(tzinfo=timezone.utc).timestamp()) + 86400
        b_mask = (b_times >= t0) & (b_times <= t1)
        if np.any(b_mask):
            c_sub = b_closes[b_mask]
            ret_pct = (float(c_sub[-1]) / float(c_sub[0]) - 1.0) * 100.0
        else:
            ret_pct = 0.0
        mean_adx = float(sub["adx14"].mean()) if len(sub) else 0.0
        mean_chop = float(sub["chop6"].mean()) if len(sub) else 0.0
        regime = _classify_regime(ret_pct, mean_adx, mean_chop)
        lines.append(
            f"| {f.fold_idx} | {f.test_start}..{f.test_end} | {ret_pct:+.2f}% | {mean_adx:.1f} | {mean_chop:.2f} | "
            f"{regime} | {m.trades} | {m.win_rate_pct:.1f}% | {m.profit_factor:.2f} | {m.total_r:+.2f}R | {m.max_dd_r:.2f}R |"
        )
    return lines


def _run_strict_quad_filter(oos_df: pd.DataFrame) -> pd.DataFrame:
    if oos_df.empty:
        return oos_df
    mask = (
        (oos_df["dir_htf2_align"] > 0.0)
        & (oos_df["htf1_adx"] >= 20.0)
        & (oos_df["htf2_adx"] >= 18.0)
    )
    return oos_df.loc[mask].reset_index(drop=True)


def main() -> None:
    parser = argparse.ArgumentParser(description="Gold-Only Walk-Forward Forensics + Bootstrap Monte Carlo")
    parser.add_argument("--symbol", type=str, default="XAUUSDc", help="MT5 symbol (default XAUUSDc)")
    parser.add_argument("--tf", type=str, default="M15", help="Timeframe (default M15)")
    parser.add_argument("--bars", type=int, default=60000, help="Historical bars to load from MT5")
    parser.add_argument("--folds", type=int, default=8, help="Number of rolling OOS folds")
    parser.add_argument("--embargo-hours", type=float, default=24.0, help="Purge embargo gap in hours")
    parser.add_argument("--mc-runs", type=int, default=3000, help="Bootstrap Monte Carlo runs")
    args = parser.parse_args()

    sym = args.symbol
    tf_up = args.tf.upper()
    report_path = Path(__file__).resolve().parent / "reports" / f"gold_{tf_up.lower()}_forensics_report.md"

    print(f"Loading {sym} {tf_up} ({args.bars:,} bars requested, Gold-ONLY, no Forex, no Session filter)...")
    gold_df, gold_bars, gold_src = load_live_mt5_validation_dataset(
        [(sym, tf_up)], bars_per_pair=args.bars, tp_r=1.50, allow_network=False
    )
    if gold_df.empty:
        print(f"No samples extracted for {sym} {tf_up}.")
        return
    print(f"Extracted {len(gold_df):,} causal samples | sources={gold_src}")

    g_folds, g_oos = run_rolling_walk_forward(
        gold_df, n_folds=args.folds, embargo_hours=args.embargo_hours, top_quantile=0.75
    )
    g_ab = compare_exit_modes_ab(g_oos)

    g_quad_oos = _run_strict_quad_filter(g_oos)
    g_quad_ab = compare_exit_modes_ab(g_quad_oos)

    best_g_key = max(g_ab.keys(), key=lambda k: g_ab[k].expectancy_r)
    best_g_col = f"r_{best_g_key}"
    best_g_m = g_ab[best_g_key]

    best_q_key = max(g_quad_ab.keys(), key=lambda k: g_quad_ab[k].expectancy_r)
    best_q_col = f"r_{best_q_key}"
    best_q_m = g_quad_ab[best_q_key]

    g_raw_bars = gold_bars[(sym, tf_up)]
    oos_start_ts = int(g_oos["time"].iloc[0]) if not g_oos.empty else int(g_raw_bars["time"].iloc[0])
    oos_bars = g_raw_bars[g_raw_bars["time"] >= oos_start_ts]
    spot_start = float(oos_bars["close"].iloc[0])
    spot_end = float(oos_bars["close"].iloc[-1])
    spot_ret_pct = (spot_end / spot_start - 1.0) * 100.0
    span_start = datetime.fromtimestamp(int(g_raw_bars["time"].iloc[0]), tz=timezone.utc).strftime("%Y-%m-%d")
    span_end = datetime.fromtimestamp(int(g_raw_bars["time"].iloc[-1]), tz=timezone.utc).strftime("%Y-%m-%d")
    oos_span_start = datetime.fromtimestamp(oos_start_ts, tz=timezone.utc).strftime("%Y-%m-%d")
    total_days = (int(g_raw_bars["time"].iloc[-1]) - int(g_raw_bars["time"].iloc[0])) / 86400.0
    oos_days = (int(g_raw_bars["time"].iloc[-1]) - oos_start_ts) / 86400.0

    lines: list[str] = [
        f"# AuraQuant Gold-Only ({sym} {tf_up}) Forensics Report ({datetime.now().strftime('%Y-%m-%d %H:%M')})",
        "",
        f"- **History Loaded:** `{len(g_raw_bars):,}` {tf_up} bars (`{span_start}` .. `{span_end}` = `{total_days/30.4:.1f}` months) | `{len(gold_df):,}` causal samples | **Gold-Only (no Forex, no Session filter)**",
        f"- **OOS Span:** `{oos_span_start}` .. `{span_end}` (`{oos_days/30.4:.1f}` months) across `{len(g_folds)}` rolling folds (`Embargo = {args.embargo_hours:.0f}h`, `TP = 1.50R`, MT5-parity indicators)",
        f"- **Underlying Gold Spot Move during OOS:** `{spot_start:.2f}` -> `{spot_end:.2f}` (**`{spot_ret_pct:+.2f}%`**)",
        "",
        f"## 1. {sym} {tf_up} Gold-Only — 3-Way Exit A/B (Standard 2-TF vs Strict Quad-TF)",
        "| Filter / Exit Mode | Trades | WR % | Avg Win | Avg Loss | Expectancy | Profit Factor | Total R | Max DD (R) |",
        "| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: |",
        _format_metrics_row(f"{sym} {tf_up} (2-TF) — Baseline (1.5R)", g_ab["baseline"]),
        _format_metrics_row(f"{sym} {tf_up} (2-TF) — Simple BE (1.0R->+0.05R)", g_ab["simple_be"]),
        _format_metrics_row(f"{sym} {tf_up} (2-TF) — 5-Step Ladder", g_ab["step_lock_5"]),
        _format_metrics_row(f"{sym} {tf_up} (Quad-TF Strict) — Baseline", g_quad_ab["baseline"]),
        _format_metrics_row(f"{sym} {tf_up} (Quad-TF Strict) — Simple BE", g_quad_ab["simple_be"]),
        _format_metrics_row(f"{sym} {tf_up} (Quad-TF Strict) — 5-Step", g_quad_ab["step_lock_5"]),
        "",
        "## 2. Gold Buy vs Sell Split (2-TF All & Quad-TF Strict)",
        "| Direction / Mode | Trades | WR % | Avg Win | Avg Loss | Expectancy | Profit Factor | Total R | Max DD (R) |",
        "| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: |",
    ]

    for tag, frame in [("2-TF", g_oos), ("Quad-TF", g_quad_oos)]:
        for d_val, d_name in [(1, "BUY"), (-1, "SELL")]:
            sub = frame[frame["direction"] == d_val]
            for col, m_label in [("r_baseline", "Baseline"), ("r_simple_be", "Simple BE"), ("r_step_lock_5", "5-Step")]:
                m = compute_exit_metrics(f"{tag}_{d_name}_{col}", sub[col].to_numpy() if len(sub) else np.array([]))
                lines.append(_format_metrics_row(f"{tag} {d_name} ({m_label})", m))

    lines += [
        "",
        f"## 3. Gold Session Breakdown (Unfiltered Observation | 2-TF `{best_g_key}` & Quad-TF `{best_q_key}`)",
        "| Filter / Session (UTC) | Trades | WR % | Avg Win | Avg Loss | Expectancy | Profit Factor | Total R | Max DD (R) |",
        "| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: |",
    ]
    for tag, frame, col in [("2-TF", g_oos, best_g_col), ("Quad-TF", g_quad_oos, best_q_col)]:
        tmp = frame.copy()
        tmp["session"] = tmp["hour_utc"].map(_session_label)
        for sess_name in ["Asia (00-06 UTC)", "London (07-12 UTC)", "New York (13-20 UTC)", "Late/Roll (21-23 UTC)"]:
            sub = tmp[tmp["session"] == sess_name]
            m = compute_exit_metrics(sess_name, sub[col].to_numpy() if len(sub) else np.array([]))
            lines.append(_format_metrics_row(f"{tag} | {sess_name}", m))

    lines += [
        "",
        f"## 4. Fold-by-Fold Market Regime Diagnosis (2-TF `{best_g_key}`)",
        *_fold_regime_table(g_folds, g_oos, g_raw_bars, best_g_col),
        "",
        f"## 5. True Bootstrap Monte Carlo (replace=True | {args.mc_runs:,} runs)",
        "| Dataset | Scenario | Risk/Trade | **Prob(Profit)** | Median Ret | 5th Pct Ret | Median Max DD | **95th Pct Max DD** | 99th Pct Max DD |",
        "| --- | --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: |",
    ]

    r_2tf = g_oos[best_g_col].to_numpy() if not g_oos.empty else np.array([])
    r_quad = g_quad_oos[best_q_col].to_numpy() if not g_quad_oos.empty else np.array([])

    for ds_label, r_arr in [
        (f"2-TF `{best_g_key}` (n={len(r_2tf)})", r_2tf),
        (f"Quad-TF `{best_q_key}` (n={len(r_quad)})", r_quad),
    ]:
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
                    f"| {ds_label} | {scen_name} | {mc.risk_pct:.2f}% | **{mc.prob_profit_pct:.1f}%** | "
                    f"{mc.median_return_pct:+.2f}% | {mc.p05_return_pct:+.2f}% | {mc.median_max_dd_pct:.2f}% | "
                    f"**{mc.p95_max_dd_pct:.2f}%** | {mc.p99_max_dd_pct:.2f}% |"
                )

    gate_2tf = (best_g_m.profit_factor >= 1.25) and (best_g_m.max_dd_r <= 25.0)
    gate_quad = (best_q_m.profit_factor >= 1.25) and (best_q_m.max_dd_r <= 25.0)
    lines += [
        "",
        "## 6. Hard Gate Verdict (`PF >= 1.25` AND `Max DD <= 25R`)",
        f"- **{sym} {tf_up} Standard 2-TF (`{best_g_key}`):** PF=`{best_g_m.profit_factor:.3f}`, Max DD=`{best_g_m.max_dd_r:.2f}R` -> **{'PASS' if gate_2tf else 'FAIL'}**",
        f"- **{sym} {tf_up} Quad-TF Strict (`{best_q_key}`):** PF=`{best_q_m.profit_factor:.3f}`, Max DD=`{best_q_m.max_dd_r:.2f}R` -> **{'PASS' if gate_quad else 'FAIL'}**",
    ]

    md = "\n".join(lines) + "\n"
    report_path.parent.mkdir(parents=True, exist_ok=True)
    report_path.write_text(md, encoding="utf-8")
    print("\n" + md)
    print(f"Saved -> {report_path}")


if __name__ == "__main__":
    main()
