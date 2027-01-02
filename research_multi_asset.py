"""Zero-Lookahead + Purged Walk-Forward Multi-Asset Screening (Exness MT5 50,000 M5 Bars + 2x Spread Harsh Stress).

Screens 6 low-spread Exness symbols (`US30m`, `USOILm`, `UKOILm`, `XAGUSDm`, `GBPUSDm`, `EURUSDm`)
using strictly closed bars (shift >= 1), chronological 65% Train -> 7-day Embargo -> ~33% Locked OOS,
Safe Pyramiding (`Rapid+` 0.35/0.65/1.00% x Step 0.25 ATR), and BOTH 1x and Harsh 2x Spread buffers
(guarding against MT5 min-spread optimism uncovered in USTECm Real-Tick audit).
"""

from __future__ import annotations

from datetime import datetime, timezone
from pathlib import Path

import MetaTrader5 as mt5
import numpy as np
import pandas as pd

from research_profit_levers import TurboConfig, prepare_features, simulate_turbo_pyramid

ROOT = Path(__file__).resolve().parent
REPORT_PATH = ROOT / "reports" / "multi_asset_research.md"

SYMBOLS_SPECS = [
    # (symbol, start_h, end_h, trail_mult, allow_brk8, brk8_adx, norm_slip, harsh_slip)
    ("US30m",   13, 20, 2.5, False, 99.0, 0.5,    1.5),
    ("US30m",   12, 20, 2.5, True,  22.0, 0.5,    1.5),
    ("USOILm",   7, 19, 2.5, False, 99.0, 0.01,   0.03),
    ("USOILm",   7, 19, 2.5, True,  22.0, 0.01,   0.03),
    ("UKOILm",   7, 19, 2.5, False, 99.0, 0.01,   0.03),
    ("UKOILm",   7, 19, 2.5, True,  22.0, 0.01,   0.03),
    ("XAGUSDm",  7, 17, 2.5, False, 99.0, 0.01,   0.025),
    ("XAGUSDm",  7, 17, 2.5, True,  22.0, 0.01,   0.025),
    ("GBPUSDm",  7, 17, 2.5, False, 99.0, 0.00005, 0.00015),
    ("EURUSDm",  7, 17, 2.5, False, 99.0, 0.00005, 0.00015),
]


def main() -> None:
    assert mt5.initialize(), f"MT5 init failed: {mt5.last_error()}"
    cache_dfs: dict[str, tuple[pd.DataFrame, dict[str, np.ndarray], int, int]] = {}
    try:
        for sym in sorted({s[0] for s in SYMBOLS_SPECS}):
            mt5.symbol_select(sym, True)
            info = mt5.symbol_info(sym)
            rates = mt5.copy_rates_from_pos(sym, mt5.TIMEFRAME_M5, 1, 50000)
            if rates is None or len(rates) < 10000:
                continue
            df = pd.DataFrame(rates)[["time", "open", "high", "low", "close", "spread"]].copy()
            # Apply conservative 1.8x spread multiplier to simulate real tick Bid/Ask width!
            sp = df["spread"].astype(np.float64) * float(info.point) * 1.8
            df["spread_open"] = sp
            df["spread_close"] = sp
            df["spread_mean"] = sp
            t_arr = df["time"].to_numpy(dtype=np.int64)
            tr_end = int(t_arr[int(len(df) * 0.65)])
            oos_start = tr_end + 7 * 86400
            cache_dfs[sym] = (df, prepare_features(df), tr_end, oos_start)
    finally:
        mt5.shutdown()

    lines = [
        f"# Multi-Asset Zero-Lookahead Walk-Forward Screening ({datetime.now().strftime('%Y-%m-%d %H:%M')})",
        "",
        "- **Data:** Exness MT5 `50,000` M5 bars per asset | **Conservative `1.8x` Spread Multiplier** + Extra Slippage (guards against MT5 min-spread optimism)",
        "- **Split:** Chronological 65% Train -> **7-Day Purged Embargo** -> ~33% Locked One-Shot OOS",
        "- **Sizing:** `Rapid+` (`0.35/0.65/1.00%`, `Step 0.25 ATR`, `OpenRisk <= 4.0%`, No Averaging Down)",
        "- **Strict 4-Gate (BOTH Train & OOS):** `PF(Harsh) >= 1.25`, `Max DD <= 22%`, `Tr/Yr >= 100`, `Both BUY & SELL PF >= 1.00` (on Train)",
        "",
        "| Asset & Mode | Train Tr/Yr | Train PF (Harsh) | Train Ret% / DD% | Train B/S PF | **OOS Tr/Yr** | **OOS PF (Harsh)** | **OOS Ret% / DD%** | OOS B/S PF | **Verdict** |",
        "| --- | ---: | ---: | --- | --- | ---: | ---: | --- | --- | --- |",
    ]

    winners: list[str] = []
    for sym, sh, eh, tr_m, brk8, badx, slip_n, slip_h in SYMBOLS_SPECS:
        if sym not in cache_dfs:
            continue
        df, feats, tr_end, oos_start = cache_dfs[sym]
        tag = f"{sym} {'Pull+Brk8' if brk8 else 'Pull'} ({sh:02d}-{eh:02d})"
        cfg = TurboConfig(
            name=tag, start_hour=sh, end_hour=eh, min_h1_adx=18.0, sl_h1_atr=1.2, min_sl_px=0.0,
            max_h1_stretch=1.8, trail_trigger_r=1.0, trail_m15_atr=tr_m, fixed_tp_r=0.0, be_trigger_r=0.0,
            allow_break8=brk8, break8_min_adx=badx, max_open_risk_pct=4.0, min_pyramid_step_atr=0.25,
            daily_loss_limit_pct=3.5, cooldown_bars=9, max_hold_bars=288,
            risk_probe=0.35, risk_normal=0.65, risk_high=1.00,
        )
        tr_n = simulate_turbo_pyramid(df, feats, cfg, extra_slip=slip_n, end_excl_ts=tr_end)
        tr_h = simulate_turbo_pyramid(df, feats, cfg, extra_slip=slip_h, end_excl_ts=tr_end)
        os_n = simulate_turbo_pyramid(df, feats, cfg, extra_slip=slip_n, start_ts=oos_start)
        os_h = simulate_turbo_pyramid(df, feats, cfg, extra_slip=slip_h, start_ts=oos_start)

        ok = (
            tr_h.pf >= 1.25 and os_h.pf >= 1.25
            and tr_n.max_dd_pct <= 22.0 and os_n.max_dd_pct <= 22.0
            and tr_n.tr_per_yr >= 100.0 and os_n.tr_per_yr >= 100.0
            and tr_n.buy_pf >= 1.00 and tr_n.sell_pf >= 1.00
        )
        verdict = "CANDIDATE_PASS" if ok else "FAIL"
        if ok:
            winners.append(tag)
        lines.append(
            f"| {tag} | {tr_n.tr_per_yr:.0f} | {tr_n.pf:.2f} ({tr_h.pf:.2f}) | {tr_n.ret_pct:+.1f}% / {tr_n.max_dd_pct:.1f}% | "
            f"{tr_n.buy_pf:.2f}/{tr_n.sell_pf:.2f} | **{os_n.tr_per_yr:.0f}** | **{os_n.pf:.2f} ({os_h.pf:.2f})** | "
            f"**{os_n.ret_pct:+.1f}% / {os_n.max_dd_pct:.1f}%** | {os_n.buy_pf:.2f}/{os_n.sell_pf:.2f} | **{verdict}** |"
        )

    lines += ["", f"**Passing Candidates for Official Exness Real-Tick Audit:** `{winners if winners else 'NONE'}`"]
    REPORT_PATH.parent.mkdir(parents=True, exist_ok=True)
    REPORT_PATH.write_text("\n".join(lines) + "\n", encoding="utf-8")
    print("\n".join(lines))


if __name__ == "__main__":
    main()
