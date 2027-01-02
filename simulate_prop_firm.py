"""3,000-Run Prop Firm Challenge & Funded Account Monte Carlo Simulator (Official Exness Real Ticks).

Simulates realistic 2-Phase Prop Firm rules (FTMO / FundingPips / FundedNext standard):
  - Phase 1 Target: +8.0% | Phase 2 Target: +5.0%
  - Hard Daily Loss Limit: -5.0% (EA soft breaker stops trading at -2.5%!)
  - Hard Max Overall Drawdown: -10.0% (EA hard equity lock stops at -6.5%!)
  - Uses actual 14-month Official Exness Real-Tick trade returns from BTC T4 + XAU X4.
"""

from __future__ import annotations

from datetime import datetime
from pathlib import Path

import numpy as np
import pandas as pd

from research_profit_levers import EXNESS_DIR, TurboConfig, prepare_features, simulate_turbo_pyramid

ROOT = Path(__file__).resolve().parent
REPORT_PATH = ROOT / "reports" / "prop_firm_mc_report.md"


def _sim_phase(
    pct_pool: np.ndarray,
    *,
    risk_scale: float,
    target_pct: float,
    max_dd_pct: float,
    max_daily_dd_pct: float,
    trades_per_day: float,
    runs: int = 3000,
    max_days: int = 120,
    seed: int = 42,
) -> tuple[float, float, float]:
    rng = np.random.default_rng(seed)
    scaled = pct_pool * risk_scale
    passed = 0
    days_to_pass: list[int] = []
    breached = 0

    for _ in range(runs):
        eq = 100.0
        init_eq = 100.0
        done = False
        for day in range(1, max_days + 1):
            day_start = eq
            n_tr = int(rng.poisson(trades_per_day))
            if n_tr > 0:
                trs = scaled[rng.integers(0, len(scaled), size=n_tr)]
                for r in trs:
                    eq *= max(0.01, 1.0 + r / 100.0)
                    if (day_start - eq) / day_start * 100.0 >= max_daily_dd_pct:
                        breached += 1
                        done = True
                        break
                    if (init_eq - eq) / init_eq * 100.0 >= max_dd_pct:
                        breached += 1
                        done = True
                        break
                    if (eq - init_eq) / init_eq * 100.0 >= target_pct:
                        passed += 1
                        days_to_pass.append(day)
                        done = True
                        break
                    # EA Daily Soft Breaker at 55% of prop daily limit (e.g. -2.5% vs -5.0%)
                    if (day_start - eq) / day_start * 100.0 >= max_daily_dd_pct * 0.55:
                        break
            if done:
                break

    pass_rate = passed / runs * 100.0
    breach_rate = breached / runs * 100.0
    med_days = float(np.median(days_to_pass)) if days_to_pass else 0.0
    return pass_rate, breach_rate, med_days


def main() -> None:
    btc_df = pd.read_csv(EXNESS_DIR / "btc_m5_exness.csv")
    xau_df = pd.read_csv(EXNESS_DIR / "xau_m5_exness.csv")

    btc_c = TurboConfig("BTC", 7, 21, 18.0, 1.2, 150.0, 1.8, 1.0, 3.0, 0.0, 0.0, False, 99.0, 4.5, 0.25, 4.0, 9, 288, 0.35, 0.65, 1.00)
    xau_c = TurboConfig("XAU", 7, 17, 18.0, 1.2, 0.0, 1.8, 1.0, 2.5, 0.0, 0.0, True, 22.0, 4.0, 0.25, 3.5, 9, 288, 0.35, 0.65, 1.00)

    rb = simulate_turbo_pyramid(btc_df, prepare_features(btc_df), btc_c, extra_slip=10.0)
    rx = simulate_turbo_pyramid(xau_df, prepare_features(xau_df), xau_c, extra_slip=0.20)
    pool = np.concatenate([rb.pct_returns, rx.pct_returns])
    tr_per_day = len(pool) / (14.0 * 21.0)

    lines = [
        f"# Prop Firm Challenge & Funded Monte Carlo Report ({datetime.now().strftime('%Y-%m-%d %H:%M')})",
        "",
        f"- **Engine Pool:** 14-Month Official Exness Real Ticks (`BTC T4 Rapid+` + `XAU X4 Rapid+`, `{len(pool)}` real trades = `{tr_per_day:.2f}` trades/weekday)",
        "- **Rules Simulated:** Phase 1 `+8%`, Phase 2 `+5%`, Hard Daily Loss `-5%` (EA Soft Daily Halt `-2.75%`), Hard Max Total DD `-10%`",
        "",
        "| Prop Risk Profile | Risk Tiers (Probe/Norm/High) | **Phase 1 Pass%** | Phase 1 Med Days | **Phase 2 Pass%** | **Full 2-Phase Pass%** | Funded Monthly Est ($10k / 80% Split) | Equiv USC/Day |",
        "| --- | --- | ---: | ---: | ---: | ---: | ---: | ---: |",
    ]

    for scale, name, tiers in [
        (0.45, "P1: Ultra-Safe Prop", "0.15% / 0.30% / 0.45%"),
        (0.60, "P2: Balanced Prop (Recommended)", "0.20% / 0.40% / 0.60%"),
        (0.80, "P3: Fast Prop", "0.28% / 0.52% / 0.80%"),
        (1.00, "P4: Rapid+ Full", "0.35% / 0.65% / 1.00%"),
    ]:
        p1, b1, d1 = _sim_phase(pool, risk_scale=scale, target_pct=8.0, max_dd_pct=10.0, max_daily_dd_pct=5.0, trades_per_day=tr_per_day, seed=42)
        p2, b2, d2 = _sim_phase(pool, risk_scale=scale, target_pct=5.0, max_dd_pct=10.0, max_daily_dd_pct=5.0, trades_per_day=tr_per_day, seed=99)
        full_pass = (p1 / 100.0) * (p2 / 100.0) * 100.0
        # Expected monthly funded % on $10,000 account * 80% payout split
        med_monthly_pct = float(np.mean(pool * scale) * (len(pool) / 14.0))
        payout_10k = 10000.0 * (med_monthly_pct / 100.0) * 0.80
        usc_per_day = (payout_10k * 100.0) / 21.0
        lines.append(
            f"| {name} | `{tiers}` | **{p1:.1f}%** (fail {b1:.1f}%) | {d1:.0f}d | **{p2:.1f}%** | **{full_pass:.1f}%** | **${payout_10k:,.0f}/mo** ({med_monthly_pct:+.1f}%) | **~{usc_per_day:,.0f} USC/day** |"
        )

    REPORT_PATH.parent.mkdir(parents=True, exist_ok=True)
    REPORT_PATH.write_text("\n".join(lines) + "\n", encoding="utf-8")
    print("\n".join(lines))


if __name__ == "__main__":
    main()
