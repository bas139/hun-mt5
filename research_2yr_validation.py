"""Full 2-Year (24-Month: 2025-01 .. 2026-12) Multi-Regime Real-Tick Validation for BTC T4 & XAU X4.

Validates on 100% Official Exness Real Bid/Ask Ticks across 2 full calendar years:
  - Full 24-month scorecard (Normal & Harsh slippage)
  - Independent Year 1 (2025) vs Year 2 (2026) breakdown
  - 4 Semi-Annual Sub-Periods (2025 H1, 2025 H2, 2026 H1, 2026 H2)
  - Chronological 18m Train (2025-01..2026-06) -> 7-Day Embargo -> Locked 6m OOS (2026-07-08..2026-12-31)
  - 3,000-Run Combined Portfolio Bootstrap Monte Carlo (BTC T4 Rapid+ + XAU X4 Rapid+)
"""

from __future__ import annotations

from datetime import datetime, timezone
from pathlib import Path

import numpy as np
import pandas as pd

from research_profit_levers import EXNESS_DIR, REPORTS_DIR, TurboConfig, prepare_features, simulate_turbo_pyramid

REPORT_PATH = REPORTS_DIR / "two_year_real_tick_validation.md"


def _ts(y: int, m: int, d: int) -> int:
    return int(datetime(y, m, d, 0, 0, tzinfo=timezone.utc).timestamp())


PERIODS = [
    ("Full 2 Years (2025-2026)", _ts(2025, 1, 1), _ts(2027, 1, 1)),
    ("Year 1 (2025)", _ts(2025, 1, 1), _ts(2026, 1, 1)),
    ("Year 2 (2026)", _ts(2026, 1, 1), _ts(2027, 1, 1)),
    ("2025 H1 (Jan-Jun)", _ts(2025, 1, 1), _ts(2025, 7, 1)),
    ("2025 H2 (Jul-Dec)", _ts(2025, 7, 1), _ts(2026, 1, 1)),
    ("2026 H1 (Jan-Jun)", _ts(2026, 1, 1), _ts(2026, 7, 1)),
    ("2026 H2 (Jul-Dec)", _ts(2026, 7, 1), _ts(2027, 1, 1)),
    ("18m Train (2025-01..2026-06)", _ts(2025, 1, 1), _ts(2026, 7, 1)),
    ("6m Locked OOS (2026-07-08..12-31)", _ts(2026, 7, 8), _ts(2027, 1, 1)),
]


def _evaluate_asset(
    title: str,
    csv_path: Path,
    cfg: TurboConfig,
    norm_slip: float,
    harsh_slip: float,
) -> tuple[list[str], np.ndarray]:
    df = pd.read_csv(csv_path)
    feats = prepare_features(df)
    d0 = pd.to_datetime(int(df["time"].iloc[0]), unit="s", utc=True).strftime("%Y-%m-%d")
    d1 = pd.to_datetime(int(df["time"].iloc[-1]), unit="s", utc=True).strftime("%Y-%m-%d")
    med_sp = float(df["spread_mean"].median())
    p90_sp = float(df["spread_mean"].quantile(0.90))

    lines = [
        f"## {title}",
        f"- **Dataset:** `{csv_path.name}` | `{len(df):,}` M5 bars (`{d0}` .. `{d1}`) | Median Spread `{med_sp:.3f}` | P90 `{p90_sp:.3f}` | Slippage: Norm `{norm_slip}` / Harsh `{harsh_slip}`",
        "",
        "| Window | Trades | Tr/Yr | WR% | Exp(R) | **PF (Norm)** | PF (Harsh) | **Return%** | **Max DD%** | Calmar | BUY (n/PF) | SELL (n/PF) |",
        "| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: |",
    ]
    full_pcts = np.array([], dtype=np.float64)
    for idx, (lbl, t0, t1) in enumerate(PERIODS):
        rn = simulate_turbo_pyramid(df, feats, cfg, extra_slip=norm_slip, start_ts=t0, end_excl_ts=t1)
        rh = simulate_turbo_pyramid(df, feats, cfg, extra_slip=harsh_slip, start_ts=t0, end_excl_ts=t1)
        if idx == 0:
            full_pcts = rn.pct_returns
        lines.append(
            f"| {lbl} | {rn.trades} | {rn.tr_per_yr:.0f} | {rn.wr_pct:.1f}% | {rn.exp_r:+.3f}R | "
            f"**{rn.pf:.3f}** | {rh.pf:.3f} | **{rn.ret_pct:+.1f}%** | **{rn.max_dd_pct:.1f}%** | {rn.calmar:.2f} | "
            f"{rn.buy_n}/{rn.buy_pf:.2f} | {rn.sell_n}/{rn.sell_pf:.2f} |"
        )
    lines.append("")
    return lines, full_pcts


def main() -> None:
    btc_rapid = TurboConfig(
        "BTC T4 Rapid+", 7, 21, 18.0, 1.2, 150.0, 1.8, 1.0, 3.0, 0.0, 0.0, False, 99.0,
        4.5, 0.25, 4.0, 9, 288, 0.35, 0.65, 1.00,
    )
    xau_rapid = TurboConfig(
        "XAU X4 Rapid+", 7, 17, 18.0, 1.2, 0.0, 1.8, 1.0, 2.5, 0.0, 0.0, True, 22.0,
        4.0, 0.25, 3.5, 9, 288, 0.35, 0.65, 1.00,
    )

    lines = [
        f"# Full 2-Year (24-Month: 2025-01 .. 2026-12) Official Exness Real-Tick Validation ({datetime.now().strftime('%Y-%m-%d %H:%M')})",
        "",
        "- **Strict Protocol:** Zero-Lookahead (`shift >= 1`), Next-Bar Open Execution, Exact Per-Bar Official Exness Real Bid/Ask Spread + Normal & Harsh Extra Slippage, SL-before-TP, Safe Pyramiding (`No Averaging Down`, `OpenRisk Cap`, Daily & Consec-Loss Breakers, Zero Martingale).",
        "",
    ]

    btc_lines, btc_pcts = _evaluate_asset(
        "1. BTCUSDm — TURBO T4 Rapid+ (0.35/0.65/1.00% | Step 0.25 ATR | OpenRisk <= 4.5%)",
        EXNESS_DIR / "btc_m5_exness.csv", btc_rapid, norm_slip=10.0, harsh_slip=25.0,
    )
    xau_lines, xau_pcts = _evaluate_asset(
        "2. XAUUSDm — TURBO X4 Rapid+ (0.35/0.65/1.00% | Step 0.25 ATR | Break8 ADX>=22 | OpenRisk <= 4.0%)",
        EXNESS_DIR / "xau_m5_exness.csv", xau_rapid, norm_slip=0.20, harsh_slip=0.50,
    )
    lines.extend(btc_lines)
    lines.extend(xau_lines)

    # Combined 2-Year Portfolio Bootstrap Monte Carlo (3,000 runs)
    all_pcts = np.concatenate([btc_pcts, xau_pcts])
    n_tr_yr = int(round(len(all_pcts) / 2.0))
    rng = np.random.default_rng(42)

    lines += [
        "## 3. Combined 2-Year Portfolio Bootstrap Monte Carlo (3,000 Runs, 12-Month Horizon)",
        f"- **Combined Pool:** `{len(all_pcts):,}` real trades over 24 months (`~{n_tr_yr}` trades/yr = `~{len(all_pcts) / (24.0 * 21.0):.2f}` trades/weekday)",
        "",
        "| Risk Mode | Prob(12m Profit) | **Median 12m Return** | 5th Pct 12m Return | Median Max DD | **95th Pct Max DD** | Prob(DD >= 50%) |",
        "| --- | ---: | ---: | ---: | ---: | ---: | ---: |",
    ]
    for mult, lbl in [
        (0.60, "0.6x Prop Safe (0.20/0.40/0.60%)"),
        (1.00, "1.0x Rapid+ Default (0.35/0.65/1.00%)"),
        (1.50, "1.5x Bold (0.50/1.00/1.50%)"),
    ]:
        sc = np.clip(all_pcts * mult, -99.0, 500.0)
        idx = rng.integers(0, len(sc), size=(3000, n_tr_yr))
        s = sc[idx]
        eq = np.cumprod(1.0 + s / 100.0, axis=1)
        finals = (eq[:, -1] - 1.0) * 100.0
        peaks = np.maximum.accumulate(np.concatenate([np.ones((3000, 1)), eq], axis=1), axis=1)[:, 1:]
        mdds = np.max((peaks - eq) / np.maximum(peaks, 1e-12), axis=1) * 100.0
        lines.append(
            f"| {lbl} | **{np.mean(finals > 0)*100:.1f}%** | **{np.median(finals):+.1f}%** | "
            f"{np.percentile(finals, 5):+.1f}% | {np.median(mdds):.1f}% | **{np.percentile(mdds, 95):.1f}%** | "
            f"{np.mean(mdds >= 50.0)*100:.1f}% |"
        )

    REPORT_PATH.parent.mkdir(parents=True, exist_ok=True)
    REPORT_PATH.write_text("\n".join(lines) + "\n", encoding="utf-8")
    print("\n".join(lines))


if __name__ == "__main__":
    main()
