"""Weekly/Rolling Performance Scorecard by Magic Number + Real Execution Slippage Audit.

Pulls live closed deal & order history from MT5, separates every strategy engine by Magic Number
(202651=XAU_AI_VISION, 202652=BTC_TURBO_T4, 202653=BTC_AI_VISION, 202654=USTEC_TURBO,
202655=XAU_TURBO), computes Win Rate, Profit Factor, Net PnL, Max Drawdown, Hourly Edge,
and real Order-vs-Deal execution slippage, and outputs an actionable Capital Allocation verdict.
"""

from __future__ import annotations

import argparse
from collections import defaultdict
from dataclasses import dataclass
from datetime import datetime, timedelta, timezone
from pathlib import Path
from typing import Any

import numpy as np

ROOT = Path(__file__).resolve().parent
REPORT_PATH = ROOT / "reports" / "magic_scorecard_latest.md"

MAGIC_LABELS: dict[int, str] = {
    202651: "XAU_AI_VISION_M15",
    202652: "BTC_TURBO_T4_M5",
    202653: "BTC_AI_VISION_M5",
    202654: "USTEC_TURBO_M5",
    202655: "XAU_TURBO_M5",
    202662: "BTC_PROP_T4_M5",
    202665: "XAU_PROP_X4_M5",
}


@dataclass(frozen=True)
class DealRecord:
    ticket: int
    order_ticket: int
    symbol: str
    magic: int
    entry_type: int  # 0=IN, 1=OUT, 2=INOUT, 3=OUT_BY
    deal_type: int   # 0=BUY, 1=SELL
    time_utc: int
    volume: float
    price: float
    profit: float
    commission: float
    swap: float
    comment: str = ""
    order_req_price: float = 0.0  # requested price from matching order (for slippage audit)


@dataclass(frozen=True)
class MagicMetrics:
    magic: int
    engine_name: str
    symbol: str
    trades: int
    wins: int
    losses: int
    win_rate_pct: float
    profit_factor: float
    net_pnl: float
    avg_pnl: float
    max_dd_money: float
    avg_slippage_px: float
    best_hour_utc: str
    worst_hour_utc: str
    allocation_verdict: str


def compute_magic_scorecard(deals: list[DealRecord], *, exclude_smoke_tests: bool = True) -> list[MagicMetrics]:
    """Pure deterministic per-magic performance & execution slippage calculator."""
    # Map entry slippage per magic from ENTRY_IN deals where order_req_price > 0
    slip_by_key: dict[tuple[int, str], list[float]] = defaultdict(list)
    out_by_key: dict[tuple[int, str], list[DealRecord]] = defaultdict(list)

    for d in deals:
        if exclude_smoke_tests and "SMOKE" in d.comment.upper():
            continue
        key = (d.magic, d.symbol)
        if d.entry_type == 0 and d.order_req_price > 0.0 and d.price > 0.0:
            # Adverse slippage > 0 means worse fill than requested
            adverse = (d.price - d.order_req_price) if d.deal_type == 0 else (d.order_req_price - d.price)
            slip_by_key[key].append(float(adverse))
        elif d.entry_type in (1, 3):  # DEAL_ENTRY_OUT / OUT_BY
            out_by_key[key].append(d)

    metrics: list[MagicMetrics] = []
    for (magic, sym), grp in sorted(out_by_key.items()):
        grp_sorted = sorted(grp, key=lambda x: x.time_utc)
        nets = np.array([g.profit + g.commission + g.swap for g in grp_sorted], dtype=np.float64)
        n = len(nets)
        wins = int(np.sum(nets > 0))
        losses = int(np.sum(nets <= 0))
        gp = float(np.sum(nets[nets > 0]))
        gl = float(-np.sum(nets[nets <= 0]))
        pf = (99.99 if gp > 0 else 0.0) if gl <= 1e-12 else (gp / gl)

        eq = np.cumsum(nets)
        peak = np.maximum.accumulate(np.concatenate(([0.0], eq)))[1:]
        max_dd = float(np.max(peak - eq)) if n else 0.0

        # Hourly PnL attribution
        hr_pnl: dict[int, float] = defaultdict(float)
        for g, nv in zip(grp_sorted, nets):
            hr = datetime.fromtimestamp(g.time_utc, tz=timezone.utc).hour
            hr_pnl[hr] += float(nv)
        best_hr = max(hr_pnl.items(), key=lambda kv: kv[1]) if hr_pnl else None
        worst_hr = min(hr_pnl.items(), key=lambda kv: kv[1]) if hr_pnl else None

        slips = slip_by_key.get((magic, sym), [])
        avg_slip = float(np.mean(slips)) if slips else 0.0

        # Capital Allocation Rule (disciplined sample-size gating)
        if n < 15:
            verdict = f"COLLECT_DATA ({n}/15)"
        elif pf >= 1.50 and float(np.sum(nets)) > 0:
            verdict = "SCALE_UP (+0.25% Risk)"
        elif pf >= 1.15 and float(np.sum(nets)) > 0:
            verdict = "KEEP (Maintain Risk)"
        elif pf >= 0.95:
            verdict = "REVIEW (Trim Risk)"
        else:
            verdict = "PAUSE (Underperforming)"

        metrics.append(
            MagicMetrics(
                magic=magic,
                engine_name=MAGIC_LABELS.get(magic, f"MAGIC_{magic}"),
                symbol=sym,
                trades=n,
                wins=wins,
                losses=losses,
                win_rate_pct=(wins / n * 100.0) if n else 0.0,
                profit_factor=pf,
                net_pnl=float(np.sum(nets)),
                avg_pnl=float(np.mean(nets)) if n else 0.0,
                max_dd_money=max_dd,
                avg_slippage_px=avg_slip,
                best_hour_utc=f"{best_hr[0]:02d}:00 ({best_hr[1]:+.1f})" if best_hr else "-",
                worst_hour_utc=f"{worst_hr[0]:02d}:00 ({worst_hr[1]:+.1f})" if worst_hr else "-",
                allocation_verdict=verdict,
            )
        )
    return metrics


def format_scorecard_markdown(
    metrics: list[MagicMetrics],
    *,
    days: int,
    account_login: int | str = "N/A",
    currency: str = "THB",
    equity: float = 0.0,
) -> str:
    now_str = datetime.now().strftime("%Y-%m-%d %H:%M")
    lines = [
        f"# AuraQuant Weekly Magic Performance Scorecard & Slippage Audit ({now_str})",
        "",
        f"- **Window:** Last `{days}` days | **Account:** `{account_login}` | **Equity:** `{equity:,.2f} {currency}`",
        "- **Rule:** Smoke-test deals (`*SMOKE*`) excluded automatically; allocation verdicts unlock after `>= 15` live trades per engine.",
        "",
    ]
    if not metrics:
        lines.append("> ยังไม่มีประวัติปิดออเดอร์จริงในช่วงเวลานี้ (รอตลาดเปิดวันจันทร์แล้วรันใหม่หลังมีไม้ปิด)")
        return "\n".join(lines) + "\n"

    lines += [
        f"| Magic | Engine | Symbol | Trades | WR% | **PF** | **Net PnL ({currency})** | Avg/Tr | Max DD ({currency}) | Avg Slip (px) | Best UTC | Worst UTC | **Action** |",
        "| ---: | --- | --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | --- | --- | --- |",
    ]
    for m in metrics:
        lines.append(
            f"| `{m.magic}` | {m.engine_name} | {m.symbol} | {m.trades} ({m.wins}W/{m.losses}L) | "
            f"{m.win_rate_pct:.1f}% | **{m.profit_factor:.2f}** | **{m.net_pnl:+.2f}** | {m.avg_pnl:+.2f} | "
            f"{m.max_dd_money:.2f} | {m.avg_slippage_px:+.3f} | {m.best_hour_utc} | {m.worst_hour_utc} | **{m.allocation_verdict}** |"
        )
    return "\n".join(lines) + "\n"


def pull_live_mt5_scorecard(days: int = 7, include_smoke: bool = False) -> tuple[list[MagicMetrics], dict[str, Any]]:
    import MetaTrader5 as mt5

    if not mt5.initialize():
        raise RuntimeError(f"MT5 initialize failed: {mt5.last_error()}")
    try:
        acc = mt5.account_info()
        now_dt = datetime.now(timezone.utc)
        from_dt = now_dt - timedelta(days=days)
        raw_deals = mt5.history_deals_get(from_dt, now_dt + timedelta(hours=12)) or []
        raw_orders = mt5.history_orders_get(from_dt, now_dt + timedelta(hours=12)) or []
        order_req_map = {int(o.ticket): float(o.price_open) for o in raw_orders if getattr(o, "price_open", 0.0) > 0}

        records = [
            DealRecord(
                ticket=int(d.ticket),
                order_ticket=int(d.order),
                symbol=str(d.symbol),
                magic=int(d.magic),
                entry_type=int(d.entry),
                deal_type=int(d.type),
                time_utc=int(d.time),
                volume=float(d.volume),
                price=float(d.price),
                profit=float(d.profit),
                commission=float(d.commission),
                swap=float(d.swap),
                comment=str(d.comment),
                order_req_price=order_req_map.get(int(d.order), 0.0),
            )
            for d in raw_deals
            if int(d.magic) > 0
        ]
        meta = {
            "login": int(acc.login) if acc else "N/A",
            "currency": str(acc.currency) if acc else "THB",
            "equity": float(acc.equity) if acc else 0.0,
        }
        return compute_magic_scorecard(records, exclude_smoke_tests=not include_smoke), meta
    finally:
        mt5.shutdown()


def main() -> None:
    parser = argparse.ArgumentParser(description="AuraQuant Magic Number Weekly Scorecard & Slippage Audit")
    parser.add_argument("--days", type=int, default=7, help="Lookback window in days (default: 7)")
    parser.add_argument("--include-smoke", action="store_true", help="Include smoke test deals")
    args = parser.parse_args()

    metrics, meta = pull_live_mt5_scorecard(days=args.days, include_smoke=args.include_smoke)
    md = format_scorecard_markdown(
        metrics,
        days=args.days,
        account_login=meta["login"],
        currency=meta["currency"],
        equity=meta["equity"],
    )
    REPORT_PATH.parent.mkdir(parents=True, exist_ok=True)
    tmp = REPORT_PATH.with_suffix(".tmp.md")
    tmp.write_text(md, encoding="utf-8")
    tmp.replace(REPORT_PATH)
    print(md)
    print(f"Saved -> {REPORT_PATH}")


if __name__ == "__main__":
    main()
