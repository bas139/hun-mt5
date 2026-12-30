"""CLI runner for Purged Rolling Walk-Forward, Monte Carlo Stress Test, Step-Lock A/B & Gemini A/B."""

from __future__ import annotations

import argparse
from datetime import datetime
from pathlib import Path

from src.backtest.quant_validation import (
    compute_exit_metrics,
    compare_exit_modes_ab,
    evaluate_gemini_ab_csv,
    load_live_mt5_validation_dataset,
    run_monte_carlo_stress_test,
    run_rolling_walk_forward,
)

COMMON_FILES = Path(r"C:\Users\Admin\AppData\Roaming\MetaQuotes\Terminal\Common\Files")
DEFAULT_AB_CSV = COMMON_FILES / "aq_gemini_ab_log.csv"
REPORT_PATH = Path(__file__).resolve().parent / "reports" / "quant_validation_report.md"


def main() -> None:
    parser = argparse.ArgumentParser(description="AuraQuant Walk-Forward + Monte Carlo + A/B Validation")
    parser.add_argument("--tf", type=str, default="M5", help="Timeframe to validate (e.g. M5, M15, H1)")
    parser.add_argument("--bars", type=int, default=8000, help="Historical bars per pair")
    parser.add_argument("--folds", type=int, default=5, help="Rolling Walk-Forward OOS folds")
    parser.add_argument("--embargo-hours", type=float, default=24.0, help="Purge gap between Train and Test (hours)")
    parser.add_argument("--mc-runs", type=int, default=3000, help="Monte Carlo resampling runs")
    parser.add_argument(
        "--mc-mode",
        type=str,
        default="baseline",
        choices=["baseline", "simple_be", "step_lock_5", "best"],
        help="Exit mode used for Monte Carlo stress test (default: baseline)",
    )
    parser.add_argument("--risk-pct", type=float, default=0.50, help="Risk per trade (%) for Monte Carlo DD")
    parser.add_argument("--tp-r", type=float, default=1.50, help="Target R-multiple for A/B comparison")
    parser.add_argument("--ab-csv", type=Path, default=DEFAULT_AB_CSV, help="Path to aq_gemini_ab_log.csv")
    parser.add_argument("--report", type=Path, default=None, help="Output markdown report path")
    args = parser.parse_args()

    tf = args.tf.upper()
    report_path = args.report or (
        REPORT_PATH if tf == "M5" else REPORT_PATH.with_name(f"quant_validation_report_{tf}.md")
    )

    pairs = [
        ("XAUUSDc", tf),
        ("EURUSDc", tf),
        ("USDJPYc", tf),
        ("AUDUSDc", tf),
    ]
    print(f"Loading MT5 {tf} bars ({args.bars}/pair) for Walk-Forward + Monte Carlo + 3-Way Step-Lock A/B...")
    df, bars_cache, sources = load_live_mt5_validation_dataset(
        pairs,
        bars_per_pair=args.bars,
        tp_r=args.tp_r,
        allow_network=False,
    )
    if df.empty:
        print("No samples extracted. Ensure MT5 is open and connected.")
        return

    print(f"Extracted {len(df):,} causal pattern samples | Sources: {sources}")
    folds, oos_df = run_rolling_walk_forward(
        df,
        n_folds=args.folds,
        embargo_hours=args.embargo_hours,
        top_quantile=0.75,
    )
    ab_res = compare_exit_modes_ab(oos_df)
    best_mode_key = max(ab_res.keys(), key=lambda k: ab_res[k].expectancy_r)
    mc_mode_key = best_mode_key if args.mc_mode == "best" else args.mc_mode
    mc_r = oos_df[f"r_{mc_mode_key}"].to_numpy() if not oos_df.empty else []

    mc_05 = run_monte_carlo_stress_test(mc_r, n_runs=args.mc_runs, risk_pct=args.risk_pct)
    mc_10 = run_monte_carlo_stress_test(mc_r, n_runs=args.mc_runs, risk_pct=1.00)
    gem_ab = evaluate_gemini_ab_csv(args.ab_csv, bars_by_sym_tf=bars_cache)

    oos_span_str = "N/A"
    if folds:
        try:
            d0 = datetime.strptime(folds[0].test_start, "%Y-%m-%d")
            d1 = datetime.strptime(folds[-1].test_end, "%Y-%m-%d")
            days = max(1, (d1 - d0).days)
            months = days / 30.4375
            oos_span_str = f"`{folds[0].test_start}` → `{folds[-1].test_end}` ({days} days ≈ **{months:.1f} months**)"
        except Exception:
            pass

    lines = [
        f"# AuraQuant Quant Validation Report — {tf} ({datetime.now().strftime('%Y-%m-%d %H:%M')})",
        "",
        f"- **Timeframe:** `{tf}` | **Dataset:** `{len(df):,}` causal samples (`{sources}`) | TP=`{args.tp_r:.2f}R` | Embargo=`{args.embargo_hours:.0f}h`",
        f"- **Total Concatenated OOS Trades:** `{len(oos_df)}` across `{len(folds)}` sequential rolling folds | **OOS Span:** {oos_span_str}",
        "",
        "## 1. Rolling Walk-Forward (Purged Out-of-Sample Folds)",
        "| Fold | Train Window | Test Window (OOS) | Embargo Purged | Thr | OOS Trades | WR % | PF | Expectancy (R) | Total R |",
        "| --- | --- | --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: |",
    ]
    for f in folds:
        lines.append(
            f"| {f.fold_idx} | {f.train_start}..{f.train_end} | {f.test_start}..{f.test_end} | "
            f"{f.embargo_dropped} | {f.threshold:.4f} | {f.test_trades} | {f.win_rate_pct:.1f}% | "
            f"{f.profit_factor:.2f} | {f.expectancy_r:+.3f}R | {f.total_r:+.2f}R |"
        )

    lines += [
        "",
        "## 2. 3-Way Exit A/B Test (Identical OOS Signals)",
        "| Exit Mode | Trades | Win Rate | Avg Win (R) | Avg Loss (R) | Expectancy (R) | Profit Factor | Total R | Max DD (R) |",
        "| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: |",
    ]
    for key, label in [
        ("baseline", "Baseline (Fixed SL/TP 1.5R)"),
        ("simple_be", "Simple BE (1.0R -> +0.05R)"),
        ("step_lock_5", "5-Step Profit-Trap Ladder"),
    ]:
        m = ab_res[key]
        lines.append(
            f"| {label} | {m.trades} | {m.win_rate_pct:.1f}% | {m.avg_win_r:+.3f}R | {m.avg_loss_r:+.3f}R | "
            f"**{m.expectancy_r:+.4f}R** | **{m.profit_factor:.3f}** | {m.total_r:+.2f}R | {m.max_dd_r:.2f}R |"
        )
    lines.append(f"\n> **Best Expectancy Exit Mode on OOS:** `{best_mode_key}` (`{ab_res[best_mode_key].expectancy_r:+.4f}R/trade`, PF `{ab_res[best_mode_key].profit_factor:.3f}`)")

    if not oos_df.empty and "symbol" in oos_df.columns:
        lines += [
            "",
            f"## 2B. Per-Symbol OOS Breakdown (Mode: `{mc_mode_key}`)",
            "| Symbol | OOS Trades | Win Rate | Avg Win (R) | Avg Loss (R) | Expectancy (R) | Profit Factor | Total R | Max DD (R) | MC Prob(Profit) @0.5% |",
            "| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: |",
        ]
        col_r = f"r_{mc_mode_key}"
        for sym in [p[0] for p in pairs]:
            sub = oos_df[oos_df["symbol"] == sym]
            arr = sub[col_r].to_numpy() if not sub.empty else []
            sm = compute_exit_metrics(sym, arr)
            smc = run_monte_carlo_stress_test(arr, n_runs=args.mc_runs, risk_pct=args.risk_pct)
            lines.append(
                f"| {sym} | {sm.trades} | {sm.win_rate_pct:.1f}% | {sm.avg_win_r:+.3f}R | {sm.avg_loss_r:+.3f}R | "
                f"**{sm.expectancy_r:+.4f}R** | **{sm.profit_factor:.3f}** | {sm.total_r:+.2f}R | {sm.max_dd_r:.2f}R | {smc.prob_profit_pct:.1f}% |"
            )

    lines += [
        "",
        f"## 3. Monte Carlo Stress Test ({args.mc_runs:,} runs | Mode: `{mc_mode_key}` | Slippage 0.02–0.08R | Drop 7.5% Winners)",
        "| Risk / Trade | Prob(Profit) | Median Return | 5th Pct Return | Median Max DD | **95th Pct Max DD** | 99th Pct Max DD |",
        "| ---: | ---: | ---: | ---: | ---: | ---: | ---: |",
        f"| {mc_05.risk_pct:.2f}% | {mc_05.prob_profit_pct:.1f}% | {mc_05.median_return_pct:+.2f}% | {mc_05.p05_return_pct:+.2f}% | {mc_05.median_max_dd_pct:.2f}% | **{mc_05.p95_max_dd_pct:.2f}%** | {mc_05.p99_max_dd_pct:.2f}% |",
        f"| {mc_10.risk_pct:.2f}% | {mc_10.prob_profit_pct:.1f}% | {mc_10.median_return_pct:+.2f}% | {mc_10.p05_return_pct:+.2f}% | {mc_10.median_max_dd_pct:.2f}% | **{mc_10.p95_max_dd_pct:.2f}%** | {mc_10.p99_max_dd_pct:.2f}% |",
    ]

    lines += ["", "## 4. Gemini API Critic Counterfactual A/B Log"]
    if not gem_ab.get("exists") or gem_ab.get("rows", 0) == 0:
        lines.append(
            f"- Log file `{args.ab_csv}` currently has `0` entries — once `AuraQuant v5.16` runs, every Gemini APPROVE/REJECT/DOWNGRADE is automatically logged here for counterfactual A/B scoring."
        )
    else:
        ap = gem_ab["approved"]
        rj = gem_ab["rejected_counterfactual"]
        dw = gem_ab["downgraded"]
        lines += [
            f"- Logged Decisions: `{gem_ab['rows']}` | Avg Latency: `{gem_ab['avg_latency_ms']} ms` | Avg Drift: `{gem_ab['avg_drift_sl_pct']}% SL` | Drift Aborts: `{gem_ab['drift_aborts']}`",
            f"- **Gemini Approved:** `{ap.trades}` trades | WR `{ap.win_rate_pct:.1f}%` | Expectancy `{ap.expectancy_r:+.3f}R` | PF `{ap.profit_factor:.2f}`",
            f"- **Gemini Rejected (Counterfactual):** `{rj.trades}` trades | WR `{rj.win_rate_pct:.1f}%` | Expectancy `{rj.expectancy_r:+.3f}R` | PF `{rj.profit_factor:.2f}`",
            f"- **Gemini Downgraded:** `{dw.trades}` trades | WR `{dw.win_rate_pct:.1f}%` | Expectancy `{dw.expectancy_r:+.3f}R` | PF `{dw.profit_factor:.2f}`",
        ]

    report_md = "\n".join(lines) + "\n"
    report_path.parent.mkdir(parents=True, exist_ok=True)
    report_path.write_text(report_md, encoding="utf-8")
    print("\n" + report_md)
    print(f"Saved report -> {report_path}")


if __name__ == "__main__":
    main()
