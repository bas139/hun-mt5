"""Strictly Train-Only (<= 2026-08-31) Research Benchmark for Exness BTCUSDm M5 (H1-H4 HTF).

STRICT ANTI-OVERFIT PROTOCOL:
- Uses 100% official Exness `BTCUSDm` real Bid/Ask ticks (2025-11 .. 2026-12).
- Hard-truncates ALL strategy selection data to `time < 2026-09-01 00:00 UTC` (10 full months).
- 7-day Embargo (`2026-09-01 .. 2026-09-07`) and OOS (`2026-09-08 .. 2026-12-31`) are NEVER
  used for selection unless explicitly invoked with `--eval-oos <strategy_key>` AFTER locking.
"""

from __future__ import annotations

import argparse
from datetime import datetime, timezone
from pathlib import Path

import numpy as np

from src.backtest.btc_m5_strategies import (
    CoreTrade,
    prepare_btc_m5_arrays,
    resample_exness_ticks_to_m5,
    resample_m5_to_htf,
    run_b1_dual_htf_pullback,
    run_b2_htf_sweep_reclaim,
    run_b3_htf_squeeze_breakout,
    run_b4_htf_donchian_momentum,
    run_btc_c3i_h1_donchian,
    run_btc_c4f_htf_pullback,
    summarize_core_trades,
    summarize_spreads,
)
from src.backtest.quant_validation import run_monte_carlo_stress_test

ROOT = Path(__file__).resolve().parent
RAW_DIR = ROOT / "data" / "exness_ticks" / "raw"
CACHE_M5_CSV = ROOT / "data" / "exness_ticks" / "btc_m5_exness.csv"
TRAIN_REPORT = ROOT / "reports" / "btc_m5_train_research.md"
OOS_REPORT = ROOT / "reports" / "btc_m5_oos_validation.md"

TRAIN_END_EXCL_TS = int(datetime(2026, 9, 1, 0, 0, tzinfo=timezone.utc).timestamp())
OOS_START_INCL_TS = int(datetime(2026, 9, 8, 0, 0, tzinfo=timezone.utc).timestamp())


def _subperiod_rows(trades: list[CoreTrade], t_min: int, t_max: int) -> list[str]:
    span = max(1, t_max - t_min)
    edges = [t_min, t_min + span // 3, t_min + (2 * span) // 3, t_max + 1]
    rows: list[str] = []
    for k in range(3):
        a, b = edges[k], edges[k + 1]
        sub = [t for t in trades if a <= t.entry_time < b]
        st = summarize_core_trades(f"B{k+1}", sub)
        d0 = datetime.fromtimestamp(a, tz=timezone.utc).strftime("%Y-%m-%d")
        d1 = datetime.fromtimestamp(min(b, t_max), tz=timezone.utc).strftime("%Y-%m-%d")
        rows.append(
            f"| Block {k+1} ({d0}..{d1}) | {st.trades} | {st.win_rate_pct:.1f}% | "
            f"{st.expectancy_r:+.4f}R | **{st.profit_factor:.3f}** | {st.total_r:+.2f}R | {st.max_dd_r:.2f}R |"
        )
    return rows


def _candidate_builders(extra_slip: float) -> list[tuple[str, str, callable]]:
    """Fixed textbook parameter sets — NO grid-search overfitting."""
    return [
        (
            "B1a",
            "B1a: Dual-HTF (H4+H1) EMA Pullback + Fixed 2.0R",
            lambda a, s=extra_slip: run_b1_dual_htf_pullback(
                a, extra_slip_px=s, tp_r=2.0, trail_atr_mult=None, require_h4=True, name="B1a"
            ),
        ),
        (
            "B1b",
            "B1b: Dual-HTF (H4+H1) EMA Pullback + Trail 2.5 ATR",
            lambda a, s=extra_slip: run_b1_dual_htf_pullback(
                a, extra_slip_px=s, tp_r=None, trail_atr_mult=2.5, require_h4=True, name="B1b"
            ),
        ),
        (
            "B1c",
            "B1c: H1-Only EMA Pullback + Trail 2.5 ATR",
            lambda a, s=extra_slip: run_b1_dual_htf_pullback(
                a, extra_slip_px=s, tp_r=None, trail_atr_mult=2.5, require_h4=False, name="B1c"
            ),
        ),
        (
            "B2a",
            "B2a: Dual-HTF (H4+H1) M5 Sweep Reclaim + Fixed 2.0R",
            lambda a, s=extra_slip: run_b2_htf_sweep_reclaim(
                a, extra_slip_px=s, tp_r=2.0, trail_atr_mult=None, require_h4=True, name="B2a"
            ),
        ),
        (
            "B2b",
            "B2b: Dual-HTF (H4+H1) M5 Sweep Reclaim + Trail 2.5 ATR",
            lambda a, s=extra_slip: run_b2_htf_sweep_reclaim(
                a, extra_slip_px=s, tp_r=None, trail_atr_mult=2.5, require_h4=True, name="B2b"
            ),
        ),
        (
            "B2c",
            "B2c: H1-Only M5 Sweep Reclaim + Trail 2.5 ATR",
            lambda a, s=extra_slip: run_b2_htf_sweep_reclaim(
                a, extra_slip_px=s, tp_r=None, trail_atr_mult=2.5, require_h4=False, name="B2c"
            ),
        ),
        (
            "B3a",
            "B3a: Dual-HTF (H4+H1) Squeeze Breakout + Trail 2.5 ATR",
            lambda a, s=extra_slip: run_b3_htf_squeeze_breakout(
                a, extra_slip_px=s, tp_r=None, trail_atr_mult=2.5, require_h4=True, name="B3a"
            ),
        ),
        (
            "B3b",
            "B3b: Dual-HTF (H4+H1) Squeeze Breakout + Fixed 2.0R",
            lambda a, s=extra_slip: run_b3_htf_squeeze_breakout(
                a, extra_slip_px=s, tp_r=2.0, trail_atr_mult=None, require_h4=True, name="B3b"
            ),
        ),
        (
            "B4a",
            "B4a: Dual-HTF (H4+H1) Donchian-20 Momentum + Trail 2.5 ATR",
            lambda a, s=extra_slip: run_b4_htf_donchian_momentum(
                a, extra_slip_px=s, tp_r=None, trail_atr_mult=2.5, require_h4=True, name="B4a"
            ),
        ),
        (
            "B4b",
            "B4b: Dual-HTF (H4+H1) Donchian-20 Momentum + Fixed 2.5R",
            lambda a, s=extra_slip: run_b4_htf_donchian_momentum(
                a, extra_slip_px=s, tp_r=2.5, trail_atr_mult=None, require_h4=True, name="B4b"
            ),
        ),
        (
            "B4c",
            "B4c: H1-Only Donchian-20 Momentum + Trail 2.5 ATR",
            lambda a, s=extra_slip: run_b4_htf_donchian_momentum(
                a, extra_slip_px=s, tp_r=None, trail_atr_mult=2.5, require_h4=False, name="B4c"
            ),
        ),
        (
            "C4f",
            "C4f: H4(20/50/100)+H1(20/50,ADX>=20) Active-Session M5 Pullback + 1.2H1 SL + 2.0H1 Trail",
            lambda a, s=extra_slip: run_btc_c4f_htf_pullback(a, extra_slip_px=s, name="C4f"),
        ),
        (
            "C3i",
            "C3i: H4(20/50/200)+H1(20/50,ADX>=18) Active-Session M5 H1-Donch20 + 1.5H1 SL + 2.0H1 Trail",
            lambda a, s=extra_slip: run_btc_c3i_h1_donchian(a, extra_slip_px=s, name="C3i"),
        ),
    ]


def main() -> None:
    parser = argparse.ArgumentParser(description="Exness BTCUSDm M5 (H1-H4 HTF) Research & OOS Validator")
    parser.add_argument("--eval-oos", type=str, default="", help="Locked strategy key (e.g. B4a) for 1-shot OOS check")
    args = parser.parse_args()

    zips = sorted(RAW_DIR.glob("Exness_BTCUSDm_*.zip"))
    if not zips:
        raise FileNotFoundError(f"No Exness_BTCUSDm_*.zip files found in {RAW_DIR}")

    print(f"Loading/resampling {len(zips)} Exness BTCUSDm real-tick archives -> M5 BID OHLC + real spreads...")
    m5_all = resample_exness_ticks_to_m5(zips, cache_csv=CACHE_M5_CSV)
    sp_all = summarize_spreads(m5_all)
    print(
        f"Total M5 bars: {len(m5_all):,} | Real Spread (USD): median=${sp_all.median_spread:.2f}, "
        f"p75=${sp_all.p75_spread:.2f}, p90=${sp_all.p90_spread:.2f}, p95=${sp_all.p95_spread:.2f}, max=${sp_all.max_spread:.2f}"
    )

    if args.eval_oos:
        key = args.eval_oos.strip()
        # Causal indicators computed on full history (zero lookahead), trades evaluated strictly on OOS window
        h1_all = resample_m5_to_htf(m5_all, 3600)
        h4_all = resample_m5_to_htf(m5_all, 14400)
        arr_all = prepare_btc_m5_arrays(m5_all, h1_all, h4_all)

        b_norm = {k: (lbl, fn) for k, lbl, fn in _candidate_builders(10.0)}
        b_harsh = {k: (lbl, fn) for k, lbl, fn in _candidate_builders(25.0)}
        if key not in b_norm:
            raise ValueError(f"Unknown strategy key {key!r}. Valid: {sorted(b_norm)}")

        label, fn_norm = b_norm[key]
        _, fn_harsh = b_harsh[key]
        tr_all_norm = fn_norm(arr_all)
        tr_all_harsh = fn_harsh(arr_all)

        tr_oos_norm = [t for t in tr_all_norm if t.entry_time >= OOS_START_INCL_TS]
        tr_oos_harsh = [t for t in tr_all_harsh if t.entry_time >= OOS_START_INCL_TS]

        sn = summarize_core_trades(label, tr_oos_norm)
        sh = summarize_core_trades(label, tr_oos_harsh)
        oos_df = m5_all[m5_all["time"] >= OOS_START_INCL_TS]
        t0, t1 = int(oos_df["time"].iloc[0]), int(oos_df["time"].iloc[-1])
        d0 = datetime.fromtimestamp(t0, tz=timezone.utc).strftime("%Y-%m-%d")
        d1 = datetime.fromtimestamp(t1, tz=timezone.utc).strftime("%Y-%m-%d")
        years = max((t1 - t0) / (86400.0 * 365.25), 1e-6)
        mc = run_monte_carlo_stress_test(
            [t.r_multiple for t in tr_oos_norm],
            risk_pct=1.0,
            n_runs=3000,
            slippage_range_r=(0.0, 0.0),
            drop_win_pct=0.0,
            seed=42,
        )

        lines = [
            f"# BTCUSDm M5 Locked One-Shot OOS Validation ({datetime.now().strftime('%Y-%m-%d %H:%M')})",
            "",
            f"- **Locked Strategy:** `{label}`",
            f"- **OOS Window (post 7-day embargo):** `{d0}` .. `{d1}` (`{len(oos_df):,}` M5 bars = `{years*12:.1f}` mo)",
            "- **Execution:** Official Exness `BTCUSDm` Real Per-Bar Bid/Ask Spread + `$10` Normal / `$25` Harsh extra slippage",
            "",
            "| Cost Regime | Trades | Tr/Yr | WR % | Expectancy | **PF** | Total R | Max DD (R) | BUY (n/PF) | SELL (n/PF) |",
            "| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: |",
            f"| Normal (Real Spread + $10) | {sn.trades} | {sn.trades/years:.0f} | {sn.win_rate_pct:.1f}% | {sn.expectancy_r:+.4f}R | **{sn.profit_factor:.3f}** | {sn.total_r:+.2f}R | {sn.max_dd_r:.2f}R | {sn.buy_trades}/{sn.buy_pf:.2f} | {sn.sell_trades}/{sn.sell_pf:.2f} |",
            f"| Harsh (Real Spread + $25) | {sh.trades} | {sh.trades/years:.0f} | {sh.win_rate_pct:.1f}% | {sh.expectancy_r:+.4f}R | **{sh.profit_factor:.3f}** | {sh.total_r:+.2f}R | {sh.max_dd_r:.2f}R | {sh.buy_trades}/{sh.buy_pf:.2f} | {sh.sell_trades}/{sh.sell_pf:.2f} |",
            "",
            f"- **OOS Bootstrap MC (3,000 runs @ 1.0% Risk/Trade):** Prob(Profit) = **{mc.prob_profit_pct:.1f}%**, Median Return = `{mc.median_return_pct:+.2f}%`, 5th Pct = `{mc.p05_return_pct:+.2f}%`, Median MaxDD = `{mc.median_max_dd_pct:.2f}%`, 95th Pct MaxDD = **{mc.p95_max_dd_pct:.2f}%**",
        ]
        OOS_REPORT.write_text("\n".join(lines) + "\n", encoding="utf-8")
        print("\n".join(lines))
        return

    # --- STRICT TRAIN-ONLY RESEARCH (<= 2026-08-31) ---
    m5_tr = m5_all[m5_all["time"] < TRAIN_END_EXCL_TS].reset_index(drop=True)
    t0, t1 = int(m5_tr["time"].iloc[0]), int(m5_tr["time"].iloc[-1])
    assert t1 < TRAIN_END_EXCL_TS, "Embargo/OOS leak guard tripped!"
    h1_tr = resample_m5_to_htf(m5_tr, 3600)
    h4_tr = resample_m5_to_htf(m5_tr, 14400)
    arr_tr = prepare_btc_m5_arrays(m5_tr, h1_tr, h4_tr)
    sp_tr = summarize_spreads(m5_tr)

    d0 = datetime.fromtimestamp(t0, tz=timezone.utc).strftime("%Y-%m-%d")
    d1 = datetime.fromtimestamp(t1, tz=timezone.utc).strftime("%Y-%m-%d")
    years = max((t1 - t0) / (86400.0 * 365.25), 1e-6)
    months = years * 12.0

    # Also inspect latest closed bars snapshot from full feed (pure market readout, not strategy tuning)
    h1_full = resample_m5_to_htf(m5_all, 3600)
    h4_full = resample_m5_to_htf(m5_all, 14400)
    last_m5 = m5_all.iloc[-1]
    last_dt = datetime.fromtimestamp(int(last_m5["time"]), tz=timezone.utc).strftime("%Y-%m-%d %H:%M UTC")
    print(f"Latest real Exness BTCUSDm bar: {last_dt} | Close=${last_m5['close']:.2f} | Spread=${last_m5['spread_close']:.2f}")

    builders_norm = _candidate_builders(10.0)
    builders_harsh = {k: fn for k, _, fn in _candidate_builders(25.0)}

    lines: list[str] = [
        f"# BTCUSDm M5 (H1–H4 HTF) Research Report — Strictly TRAIN ONLY <= 2026-08-31 ({datetime.now().strftime('%Y-%m-%d %H:%M')})",
        "",
        f"- **Window:** Official Exness `BTCUSDm` Real Ticks -> M5 `{d0}` .. `{d1}` (`{len(m5_tr):,}` M5 bars = `{months:.1f}` mo / `{years:.2f}` yr)",
        "- **Leakage Guard:** Embargo (`2026-09-01..2026-09-07`) & OOS (`2026-09-08..2026-12-31`) strictly excluded!",
        f"- **Real Exness Spread (Train):** Median `${sp_tr.median_spread:.2f}` | P75 `${sp_tr.p75_spread:.2f}` | P90 `${sp_tr.p90_spread:.2f}` | P95 `${sp_tr.p95_spread:.2f}` | Max `${sp_tr.max_spread:.2f}`",
        "- **Execution:** Next-bar Open (`opens[t+1]`), Exact Per-Bar Bid/Ask Spread + `$10` Normal / `$25` Harsh extra slippage, SL-before-TP conservative intrabar, Daily `-2R` Kill Switch",
        "- **4-Gate Criteria:** `PF (Norm) >= 1.20` AND `Max DD <= 20R` AND `Trades/Yr >= 80` AND `Both BUY & SELL PF >= 1.00`",
        "",
        "## 1. Head-to-Head Scorecard (Real Spread + $10 Normal | +$25 Harsh)",
        "| Key | Strategy | Trades | **Tr/Yr** | WR % | Expectancy | **PF (Norm)** | PF (Harsh) | Total R | **Max DD** | BUY (n/PF) | SELL (n/PF) | **Verdict** |",
        "| --- | --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | --- |",
    ]

    mc_rows: list[str] = []
    block_sections: list[str] = []

    for key, label, fn_norm in builders_norm:
        tr_norm = fn_norm(arr_tr)
        tr_harsh = builders_harsh[key](arr_tr)
        sn = summarize_core_trades(label, tr_norm)
        sh = summarize_core_trades(label, tr_harsh)
        tr_yr = sn.trades / years

        fails = []
        if sn.profit_factor < 1.20:
            fails.append("PF<1.20")
        if sn.max_dd_r > 20.0:
            fails.append("DD>20R")
        if tr_yr < 80.0:
            fails.append("Tr/Yr<80")
        if sn.buy_pf < 1.00 or sn.sell_pf < 1.00:
            fails.append("1-SideOnly")
        verdict = "**PASS (4/4)**" if not fails else f"FAIL: {', '.join(fails)}"

        lines.append(
            f"| {key} | {label} | {sn.trades} | **{tr_yr:.0f}** | {sn.win_rate_pct:.1f}% | {sn.expectancy_r:+.4f}R | "
            f"**{sn.profit_factor:.3f}** | {sh.profit_factor:.3f} | {sn.total_r:+.2f}R | **{sn.max_dd_r:.2f}R** | "
            f"{sn.buy_trades}/{sn.buy_pf:.2f} | {sn.sell_trades}/{sn.sell_pf:.2f} | {verdict} |"
        )

        mc = run_monte_carlo_stress_test(
            [t.r_multiple for t in tr_norm],
            risk_pct=1.0,
            n_runs=3000,
            slippage_range_r=(0.0, 0.0),
            drop_win_pct=0.0,
            seed=42,
        )
        mc_rows.append(
            f"| {key} | {sn.trades} | **{mc.prob_profit_pct:.1f}%** | {mc.median_return_pct:+.2f}% | "
            f"{mc.p05_return_pct:+.2f}% | {mc.median_max_dd_pct:.2f}% | **{mc.p95_max_dd_pct:.2f}%** |"
        )

        if sn.profit_factor >= 1.05:
            block_sections.append(f"### {label}")
            block_sections.append("| Train Sub-Period | Trades | WR % | Expectancy | PF | Total R | Max DD (R) |")
            block_sections.append("| --- | ---: | ---: | ---: | ---: | ---: | ---: |")
            block_sections.extend(_subperiod_rows(tr_norm, t0, t1))
            block_sections.append("")

    lines.extend(
        [
            "",
            "## 2. True Bootstrap Monte Carlo (3,000 runs, 1.0% Risk/Trade, Real Spread + $10)",
            "| Key | Trades | **Prob(Profit)** | Median Ret | 5th Pct Ret | Median Max DD | **95th Pct Max DD** |",
            "| --- | ---: | ---: | ---: | ---: | ---: | ---: |",
            *mc_rows,
            "",
            "## 3. Chronological 3-Block Stability Inside Train (PF >= 1.05 candidates)",
            *block_sections,
        ]
    )

    TRAIN_REPORT.parent.mkdir(parents=True, exist_ok=True)
    TRAIN_REPORT.write_text("\n".join(lines) + "\n", encoding="utf-8")
    print(f"\nReport written -> {TRAIN_REPORT}\n")
    print("\n".join(lines[:35]))


if __name__ == "__main__":
    main()
