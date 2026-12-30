"""Train-Only (<= 2025-11-30) Research Benchmark for Pure Rule-Based XAUUSDc M15 Core Strategies.

STRICT RULE: Truncates ALL data strictly to `time < 2025-12-01 00:00 UTC` BEFORE any indicator
or strategy runs. OOS (`>= 2025-12-01`) is NEVER loaded, NEVER inspected, NEVER leaked!
"""

from __future__ import annotations

import argparse
from datetime import datetime, timezone
from pathlib import Path

import numpy as np

from src.backtest.core_strategies import (
    CoreTrade,
    prepare_m15_market_arrays,
    run_s1_donchian_trail,
    run_s2_session_orb,
    run_s3_trend_pullback,
    run_s4_h1_pullback,
    run_s5_stop_hunt_reversal,
    run_s6_squeeze_breakout,
    summarize_core_trades,
)
from src.backtest.quant_validation import run_monte_carlo_stress_test
from src.data.market_feed import MarketDataFeed
from src.ml.mt5_ea_trainer import _fetch_mt5_or_feed, _get_live_mt5_spread, get_symbol_spec

ROOT = Path(__file__).resolve().parent
REPORT_PATH = ROOT / "reports" / "core_strategy_train_research.md"
# Strictly <= 2025-11-29 23:59:59 UTC (keeps 2025-11-30 embargo + >= 2025-12-01 OOS 100% untouched!)
TRAIN_END_EXCLUSIVE_TS = int(datetime(2025, 11, 30, 0, 0, tzinfo=timezone.utc).timestamp())


def _truncate_train_only(df):
    return df[df["time"] < TRAIN_END_EXCLUSIVE_TS].reset_index(drop=True)


def _subperiod_table(trades: list[CoreTrade], t_min: int, t_max: int) -> list[str]:
    span = max(1, t_max - t_min)
    edges = [t_min, t_min + span // 3, t_min + (2 * span) // 3, t_max + 1]
    rows: list[str] = []
    for k in range(3):
        a, b = edges[k], edges[k + 1]
        sub = [t for t in trades if a <= t.entry_time < b]
        st = summarize_core_trades(f"P{k+1}", sub)
        d0 = datetime.fromtimestamp(a, tz=timezone.utc).strftime("%Y-%m-%d")
        d1 = datetime.fromtimestamp(min(b, t_max), tz=timezone.utc).strftime("%Y-%m-%d")
        rows.append(
            f"| Block {k+1} ({d0}..{d1}) | {st.trades} | {st.win_rate_pct:.1f}% | "
            f"{st.expectancy_r:+.4f}R | **{st.profit_factor:.3f}** | {st.total_r:+.2f}R | {st.max_dd_r:.2f}R |"
        )
    return rows


def main() -> None:
    parser = argparse.ArgumentParser(description="Strictly Train-Only (<=2025-11-29) Core Strategy Research")
    parser.add_argument("--round", type=int, default=1, choices=[1, 2], help="1 = S1/S2/S3, 2 = Final Round S2c/S4/S5/S6 (NO BE)")
    args = parser.parse_args()

    report_path = (
        ROOT / "reports" / "core_strategy_train_round2_final.md"
        if args.round == 2
        else REPORT_PATH
    )

    feed = MarketDataFeed()
    # Fetch deepest available history, then IMMEDIATELY hard-truncate strictly to Train (<= 2025-11-30)
    raw_m15, src = _fetch_mt5_or_feed("XAUUSDc", "M15", 60000, feed, allow_network=False)
    raw_h1, _ = _fetch_mt5_or_feed("XAUUSDc", "H1", 30000, feed, allow_network=False)
    raw_h4, _ = _fetch_mt5_or_feed("XAUUSDc", "H4", 15000, feed, allow_network=False)

    m15_tr = _truncate_train_only(raw_m15)
    h1_tr = _truncate_train_only(raw_h1)
    h4_tr = _truncate_train_only(raw_h4)

    spec = get_symbol_spec("XAUUSDc")
    live_spread = _get_live_mt5_spread("XAUUSDc", spec.typical_spread_points * spec.point)
    normal_cost = round(live_spread + 0.20, 4)  # live Exness spread + 0.20 USD round-trip slippage
    harsh_cost = round(live_spread + 0.40, 4)   # live Exness spread + 0.40 USD harsh slippage

    t0 = int(m15_tr["time"].iloc[0])
    t1 = int(m15_tr["time"].iloc[-1])
    d0 = datetime.fromtimestamp(t0, tz=timezone.utc).strftime("%Y-%m-%d")
    d1 = datetime.fromtimestamp(t1, tz=timezone.utc).strftime("%Y-%m-%d")
    years = max((t1 - t0) / (86400.0 * 365.25), 1e-6)
    months = years * 12.0
    print(
        f"STRICT TRAIN-ONLY DATA (<= 2025-11-29): XAUUSDc M15 | {len(m15_tr):,} bars "
        f"({d0} .. {d1} = {months:.1f} mo / {years:.2f} yr) | src={src} | spread={live_spread:.2f} | cost={normal_cost:.2f}/{harsh_cost:.2f}"
    )
    assert t1 < TRAIN_END_EXCLUSIVE_TS, "Embargo/OOS leak guard tripped!"

    arr = prepare_m15_market_arrays(m15_tr, h1_tr, h4_tr)

    if args.round == 2:
        # Final Train Selection Round: S2c (Uncapped ORB), S4 (H1 Pullback), S5 (Pure OHLC Stop-Hunt), S6 (Squeeze)
        # NO Simple BE — Fixed TP / Trailing / EOD ONLY, NO Grid Search!
        candidates: list[tuple[str, list[CoreTrade], list[CoreTrade]]] = [
            (
                "S2c1: Asian Box ORB (Uncapped -> EOD Flat Only)",
                run_s2_session_orb(arr, total_cost_px=normal_cost, tp_r=None, trail_atr_mult=None, be_trigger_r=None, name="S2c1_ORB_EOD"),
                run_s2_session_orb(arr, total_cost_px=harsh_cost, tp_r=None, trail_atr_mult=None, be_trigger_r=None, name="S2c1_ORB_EOD_Harsh"),
            ),
            (
                "S2c2: Asian Box ORB (Uncapped -> Trail 2.5 ATR + EOD)",
                run_s2_session_orb(arr, total_cost_px=normal_cost, tp_r=None, trail_atr_mult=2.5, be_trigger_r=None, name="S2c2_ORB_TrailEOD"),
                run_s2_session_orb(arr, total_cost_px=harsh_cost, tp_r=None, trail_atr_mult=2.5, be_trigger_r=None, name="S2c2_ORB_TrailEOD_Harsh"),
            ),
            (
                "S4a: Single-HTF H1 EMA Pullback + Fixed TP 2.0R",
                run_s4_h1_pullback(arr, total_cost_px=normal_cost, tp_r=2.0, trail_atr_mult=None, name="S4a_H1Pullback_2R"),
                run_s4_h1_pullback(arr, total_cost_px=harsh_cost, tp_r=2.0, trail_atr_mult=None, name="S4a_H1Pullback_2R_Harsh"),
            ),
            (
                "S4b: Single-HTF H1 EMA Pullback + Trail 2.5 ATR",
                run_s4_h1_pullback(arr, total_cost_px=normal_cost, tp_r=None, trail_atr_mult=2.5, name="S4b_H1Pullback_Trail"),
                run_s4_h1_pullback(arr, total_cost_px=harsh_cost, tp_r=None, trail_atr_mult=2.5, name="S4b_H1Pullback_Trail_Harsh"),
            ),
            (
                "S5a: Pure OHLC Stop-Hunt Sweep Reversal + Fixed 2.0R",
                run_s5_stop_hunt_reversal(arr, total_cost_px=normal_cost, tp_r=2.0, name="S5a_StopHunt_2R"),
                run_s5_stop_hunt_reversal(arr, total_cost_px=harsh_cost, tp_r=2.0, name="S5a_StopHunt_2R_Harsh"),
            ),
            (
                "S5b: Pure OHLC Stop-Hunt Sweep Reversal + Fixed 1.5R",
                run_s5_stop_hunt_reversal(arr, total_cost_px=normal_cost, tp_r=1.5, name="S5b_StopHunt_15R"),
                run_s5_stop_hunt_reversal(arr, total_cost_px=harsh_cost, tp_r=1.5, name="S5b_StopHunt_15R_Harsh"),
            ),
            (
                "S6a: Volatility Squeeze Breakout + Trail 2.5 ATR",
                run_s6_squeeze_breakout(arr, total_cost_px=normal_cost, tp_r=None, trail_atr_mult=2.5, name="S6a_Squeeze_Trail"),
                run_s6_squeeze_breakout(arr, total_cost_px=harsh_cost, tp_r=None, trail_atr_mult=2.5, name="S6a_Squeeze_Trail_Harsh"),
            ),
            (
                "S6b: Volatility Squeeze Breakout + Fixed TP 2.0R",
                run_s6_squeeze_breakout(arr, total_cost_px=normal_cost, tp_r=2.0, trail_atr_mult=None, name="S6b_Squeeze_2R"),
                run_s6_squeeze_breakout(arr, total_cost_px=harsh_cost, tp_r=2.0, trail_atr_mult=None, name="S6b_Squeeze_2R_Harsh"),
            ),
        ]
    else:
        # Round 1: Evaluate 3 core strategy families (NO ML, NO Gemini, NO grid-search; clean textbook defaults)
        candidates = [
            (
                "S1a: Donchian-20 Breakout + Chandelier Trail (2.5 ATR)",
                run_s1_donchian_trail(arr, total_cost_px=normal_cost, fixed_tp_r=None, name="S1a_DonchianTrail"),
                run_s1_donchian_trail(arr, total_cost_px=harsh_cost, fixed_tp_r=None, name="S1a_DonchianTrail_Harsh"),
            ),
            (
                "S1b: Donchian-20 Breakout + Fixed TP 2.0R",
                run_s1_donchian_trail(arr, total_cost_px=normal_cost, fixed_tp_r=2.0, name="S1b_DonchianFixed2R"),
                run_s1_donchian_trail(arr, total_cost_px=harsh_cost, fixed_tp_r=2.0, name="S1b_DonchianFixed2R_Harsh"),
            ),
            (
                "S2a: Asian Box ORB (00-06 UTC) + Fixed 2.0R + EOD Flat",
                run_s2_session_orb(arr, total_cost_px=normal_cost, tp_r=2.0, be_trigger_r=None, name="S2a_SessionORB"),
                run_s2_session_orb(arr, total_cost_px=harsh_cost, tp_r=2.0, be_trigger_r=None, name="S2a_SessionORB_Harsh"),
            ),
            (
                "S2b: Asian Box ORB + Simple BE (1.0R) + 2.0R + EOD Flat",
                run_s2_session_orb(arr, total_cost_px=normal_cost, tp_r=2.0, be_trigger_r=1.0, name="S2b_SessionORB_BE"),
                run_s2_session_orb(arr, total_cost_px=harsh_cost, tp_r=2.0, be_trigger_r=1.0, name="S2b_SessionORB_BE_Harsh"),
            ),
            (
                "S3a: H1+H4 Trend EMA Pullback + Fixed 2.0R",
                run_s3_trend_pullback(arr, total_cost_px=normal_cost, tp_r=2.0, be_trigger_r=None, name="S3a_TrendPullback"),
                run_s3_trend_pullback(arr, total_cost_px=harsh_cost, tp_r=2.0, be_trigger_r=None, name="S3a_TrendPullback_Harsh"),
            ),
            (
                "S3b: H1+H4 Trend EMA Pullback + Simple BE (1.0R) + 2.0R",
                run_s3_trend_pullback(arr, total_cost_px=normal_cost, tp_r=2.0, be_trigger_r=1.0, name="S3b_TrendPullback_BE"),
                run_s3_trend_pullback(arr, total_cost_px=harsh_cost, tp_r=2.0, be_trigger_r=1.0, name="S3b_TrendPullback_BE_Harsh"),
            ),
        ]

    lines: list[str] = [
        f"# Core Strategy Research Report — Strictly TRAIN ONLY <= 2025-11-29 ({datetime.now().strftime('%Y-%m-%d %H:%M')})",
        "",
        f"- **Window:** `XAUUSDc M15` `{d0}` .. `{d1}` (`{len(m15_tr):,}` bars = `{months:.1f}` mo / `{years:.2f}` yr) — **ZERO Embargo (`2025-11-30`) & ZERO OOS (`>= 2025-12-01`) TOUCHED**",
        f"- **Execution Model:** Next-bar Open (`opens[t+1]`), Strict Non-Overlapping (1 Active Trade), Conservative Intrabar (SL before TP), Live Spread `{live_spread:.2f} USD` + Slippage `0.20` (`{normal_cost:.2f} USD` Normal) / `+0.40` (`{harsh_cost:.2f} USD` Harsh)",
        "- **Selection Gates (Pure Rules, Pre-ML):** `PF >= 1.20` AND `Max DD <= 20R` AND `Trades/Yr >= 100` AND `Both BUY & SELL PF >= 1.00`",
        "",
        f"## 1. Head-to-Head Comparison & 4-Gate Scorecard (Normal `{normal_cost:.2f}` | Harsh `{harsh_cost:.2f} USD`)",
        "| Strategy | Trades | **Tr/Yr** | WR % | Expectancy | **PF (Norm)** | PF (Harsh) | Total R | **Max DD** | BUY (n/PF) | SELL (n/PF) | **4-Gate Verdict** |",
        "| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | --- |",
    ]

    for label, tr_norm, tr_harsh in candidates:
        sn = summarize_core_trades(label, tr_norm)
        sh = summarize_core_trades(label, tr_harsh)
        tr_yr = sn.trades / years
        g_pf = sn.profit_factor >= 1.20
        g_dd = sn.max_dd_r <= 20.0
        g_tr = tr_yr >= 100.0
        g_dir = (sn.buy_pf >= 1.00) and (sn.sell_pf >= 1.00)
        fails = []
        if not g_pf:
            fails.append("PF<1.20")
        if not g_dd:
            fails.append("DD>20R")
        if not g_tr:
            fails.append("Tr/Yr<100")
        if not g_dir:
            fails.append("1-SideOnly")
        verdict = "PASS (4/4)" if not fails else ("FAIL: " + ", ".join(fails))

        row = (
            f"| {label} | {sn.trades} | **{tr_yr:.0f}** | {sn.win_rate_pct:.1f}% | "
            f"{sn.expectancy_r:+.4f}R | **{sn.profit_factor:.3f}** | {sh.profit_factor:.3f} | "
            f"{sn.total_r:+.2f}R | **{sn.max_dd_r:.2f}R** | {sn.buy_trades}/{sn.buy_pf:.2f} | {sn.sell_trades}/{sn.sell_pf:.2f} | **{verdict}** |"
        )
        lines.append(row)
        print(
            f"{label:55s} | n={sn.trades:3d} ({tr_yr:5.0f}/yr) PF={sn.profit_factor:.3f} "
            f"DD={sn.max_dd_r:5.2f}R | B:{sn.buy_trades}/{sn.buy_pf:.2f} S:{sn.sell_trades}/{sn.sell_pf:.2f} | {verdict}"
        )

    lines += [
        "",
        "## 2. True Bootstrap Monte Carlo (3,000 runs, replace=True, 0.50% Risk/Trade, Normal Cost 0.40 USD)",
        "| Strategy | Trades | **Prob(Profit)** | Median Ret | 5th Pct Ret | Median Max DD | **95th Pct Max DD** |",
        "| --- | ---: | ---: | ---: | ---: | ---: | ---: |",
    ]
    for label, tr_norm, _ in candidates:
        r_arr = np.array([t.r_multiple for t in tr_norm], dtype=np.float64)
        mc = run_monte_carlo_stress_test(
            r_arr, risk_pct=0.50, n_runs=3000, slippage_range_r=(0.0, 0.04), drop_win_pct=0.0, bootstrap=True, seed=2026
        )
        lines.append(
            f"| {label} | {mc.trades} | **{mc.prob_profit_pct:.1f}%** | {mc.median_return_pct:+.2f}% | "
            f"{mc.p05_return_pct:+.2f}% | {mc.median_max_dd_pct:.2f}% | **{mc.p95_max_dd_pct:.2f}%** |"
        )

    lines += ["", "## 3. Chronological 3-Block Stability Inside Train (<= 2025-11-30)"]
    for label, tr_norm, _ in candidates:
        lines += [
            f"### {label}",
            "| Train Sub-Period | Trades | WR % | Expectancy | PF | Total R | Max DD (R) |",
            "| --- | ---: | ---: | ---: | ---: | ---: | ---: |",
            *_subperiod_table(tr_norm, t0, t1),
            "",
        ]

    report_path.parent.mkdir(parents=True, exist_ok=True)
    report_path.write_text("\n".join(lines), encoding="utf-8")
    print(f"\nSaved Train-only report -> {report_path}")


if __name__ == "__main__":
    main()
