"""Train-Only (<= 2025-11-30) Research Benchmark for Pure Rule-Based XAUUSDc M15 Core Strategies.

STRICT RULE: Truncates ALL data strictly to `time < 2025-12-01 00:00 UTC` BEFORE any indicator
or strategy runs. OOS (`>= 2025-12-01`) is NEVER loaded, NEVER inspected, NEVER leaked!
"""

from __future__ import annotations

from datetime import datetime, timezone
from pathlib import Path

import numpy as np

from src.backtest.core_strategies import (
    CoreTrade,
    prepare_m15_market_arrays,
    run_s1_donchian_trail,
    run_s2_session_orb,
    run_s3_trend_pullback,
    summarize_core_trades,
)
from src.backtest.quant_validation import run_monte_carlo_stress_test
from src.data.market_feed import MarketDataFeed
from src.ml.mt5_ea_trainer import _fetch_mt5_or_feed

ROOT = Path(__file__).resolve().parent
REPORT_PATH = ROOT / "reports" / "core_strategy_train_research.md"
TRAIN_END_EXCLUSIVE_TS = int(datetime(2025, 12, 1, 0, 0, tzinfo=timezone.utc).timestamp())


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
    feed = MarketDataFeed()
    # Fetch deepest available history, then IMMEDIATELY hard-truncate strictly to Train (<= 2025-11-30)
    raw_m15, src = _fetch_mt5_or_feed("XAUUSDc", "M15", 60000, feed, allow_network=False)
    raw_h1, _ = _fetch_mt5_or_feed("XAUUSDc", "H1", 30000, feed, allow_network=False)
    raw_h4, _ = _fetch_mt5_or_feed("XAUUSDc", "H4", 15000, feed, allow_network=False)

    m15_tr = _truncate_train_only(raw_m15)
    h1_tr = _truncate_train_only(raw_h1)
    h4_tr = _truncate_train_only(raw_h4)

    t0 = int(m15_tr["time"].iloc[0])
    t1 = int(m15_tr["time"].iloc[-1])
    d0 = datetime.fromtimestamp(t0, tz=timezone.utc).strftime("%Y-%m-%d")
    d1 = datetime.fromtimestamp(t1, tz=timezone.utc).strftime("%Y-%m-%d")
    months = (t1 - t0) / (86400.0 * 30.4)
    print(f"STRICT TRAIN-ONLY DATA: XAUUSDc M15 | {len(m15_tr):,} bars ({d0} .. {d1} = {months:.1f} mo) | src={src}")
    assert t1 < TRAIN_END_EXCLUSIVE_TS, "OOS leak guard tripped!"

    arr = prepare_m15_market_arrays(m15_tr, h1_tr, h4_tr)

    # Evaluate 3 core strategy families (NO ML, NO Gemini, NO grid-search; clean textbook defaults)
    candidates: list[tuple[str, list[CoreTrade], list[CoreTrade]]] = [
        (
            "S1a: Donchian-20 Breakout + Chandelier Trail (2.5 ATR)",
            run_s1_donchian_trail(arr, total_cost_px=0.40, fixed_tp_r=None, name="S1a_DonchianTrail"),
            run_s1_donchian_trail(arr, total_cost_px=0.60, fixed_tp_r=None, name="S1a_DonchianTrail_Harsh"),
        ),
        (
            "S1b: Donchian-20 Breakout + Fixed TP 2.0R",
            run_s1_donchian_trail(arr, total_cost_px=0.40, fixed_tp_r=2.0, name="S1b_DonchianFixed2R"),
            run_s1_donchian_trail(arr, total_cost_px=0.60, fixed_tp_r=2.0, name="S1b_DonchianFixed2R_Harsh"),
        ),
        (
            "S2a: Asian Box ORB (00-06 UTC) + Fixed 2.0R + EOD Flat",
            run_s2_session_orb(arr, total_cost_px=0.40, tp_r=2.0, be_trigger_r=None, name="S2a_SessionORB"),
            run_s2_session_orb(arr, total_cost_px=0.60, tp_r=2.0, be_trigger_r=None, name="S2a_SessionORB_Harsh"),
        ),
        (
            "S2b: Asian Box ORB + Simple BE (1.0R) + 2.0R + EOD Flat",
            run_s2_session_orb(arr, total_cost_px=0.40, tp_r=2.0, be_trigger_r=1.0, name="S2b_SessionORB_BE"),
            run_s2_session_orb(arr, total_cost_px=0.60, tp_r=2.0, be_trigger_r=1.0, name="S2b_SessionORB_BE_Harsh"),
        ),
        (
            "S3a: H1+H4 Trend EMA Pullback + Fixed 2.0R",
            run_s3_trend_pullback(arr, total_cost_px=0.40, tp_r=2.0, be_trigger_r=None, name="S3a_TrendPullback"),
            run_s3_trend_pullback(arr, total_cost_px=0.60, tp_r=2.0, be_trigger_r=None, name="S3a_TrendPullback_Harsh"),
        ),
        (
            "S3b: H1+H4 Trend EMA Pullback + Simple BE (1.0R) + 2.0R",
            run_s3_trend_pullback(arr, total_cost_px=0.40, tp_r=2.0, be_trigger_r=1.0, name="S3b_TrendPullback_BE"),
            run_s3_trend_pullback(arr, total_cost_px=0.60, tp_r=2.0, be_trigger_r=1.0, name="S3b_TrendPullback_BE_Harsh"),
        ),
    ]

    lines: list[str] = [
        f"# Core Strategy Research Report — Strictly TRAIN ONLY ({datetime.now().strftime('%Y-%m-%d %H:%M')})",
        "",
        f"- **Window:** `XAUUSDc M15` `{d0}` .. `{d1}` (`{len(m15_tr):,}` bars ≈ `{months:.1f}` months) — **ZERO OOS (`>= 2025-12-01`) TOUCHED**",
        "- **Execution Model:** Next-bar Open (`opens[t+1]`), Strict 1 Active Trade, Conservative Intrabar (SL before TP), Spread+Slippage = `0.40 USD` (Normal) / `0.60 USD` (Harsh)",
        "- **Design:** Pure Rule-Based (NO ML, NO Gemini, 100% MT5-parity indicators, textbook defaults — NO parameter grid-search)",
        "",
        "## 1. Head-to-Head Comparison (Normal Cost = `0.40 USD` | Harsh Cost = `0.60 USD`)",
        "| Strategy | Trades | WR % | AvgWin | AvgLoss | Expectancy | **PF (0.40)** | **PF (0.60)** | Total R | **Max DD (R)** | BUY (n / PF) | SELL (n / PF) |",
        "| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: |",
    ]

    for label, tr_norm, tr_harsh in candidates:
        sn = summarize_core_trades(label, tr_norm)
        sh = summarize_core_trades(label, tr_harsh)
        row = (
            f"| {label} | {sn.trades} | {sn.win_rate_pct:.1f}% | {sn.avg_win_r:+.2f}R | {sn.avg_loss_r:+.2f}R | "
            f"**{sn.expectancy_r:+.4f}R** | **{sn.profit_factor:.3f}** | {sh.profit_factor:.3f} | "
            f"{sn.total_r:+.2f}R | **{sn.max_dd_r:.2f}R** | {sn.buy_trades} / {sn.buy_pf:.2f} | {sn.sell_trades} / {sn.sell_pf:.2f} |"
        )
        lines.append(row)
        print(
            f"{label:55s} | n={sn.trades:4d} WR={sn.win_rate_pct:5.1f}% PF={sn.profit_factor:.3f} "
            f"(harsh {sh.profit_factor:.3f}) Tot={sn.total_r:+6.2f}R DD={sn.max_dd_r:5.2f}R "
            f"| B:{sn.buy_trades}/{sn.buy_pf:.2f} S:{sn.sell_trades}/{sn.sell_pf:.2f}"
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

    REPORT_PATH.parent.mkdir(parents=True, exist_ok=True)
    REPORT_PATH.write_text("\n".join(lines), encoding="utf-8")
    print(f"\nSaved Train-only report -> {REPORT_PATH}")


if __name__ == "__main__":
    main()
