"""Weekly/Rolling Performance Scorecard by Magic Number + Real Execution Slippage Audit.

Pulls live closed deal & order history from MT5, separates every strategy engine by Magic Number
(202651=XAU_AI_VISION, 202652=BTC_TURBO_T4, 202653=BTC_AI_VISION, 202654=USTEC_TURBO,
202655=XAU_TURBO), computes Win Rate, Profit Factor, Net PnL, Max Drawdown, Hourly Edge,
and real Order-vs-Deal execution slippage, and outputs an actionable Capital Allocation verdict.
"""

from __future__ import annotations

import argparse
import csv
import json
import sys
from collections import defaultdict
from dataclasses import asdict, dataclass
from datetime import datetime, timedelta, timezone
from pathlib import Path
from typing import Any

import numpy as np

ROOT = Path(__file__).resolve().parent
REPORT_PATH = ROOT / "reports" / "magic_scorecard_latest.md"
JSON_PATH = ROOT / "reports" / "magic_scorecard_latest.json"
LEDGER_PATH = ROOT / "data" / "trade_ledger.csv"

MAGIC_LABELS: dict[int, str] = {
    202651: "XAU_AI_VISION_M15",
    202652: "BTC_TURBO_T4_M5",
    202653: "BTC_AI_VISION_M5",
    202654: "USTEC_TURBO_M5",
    202655: "XAU_TURBO_X4_M5",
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
    gross_profit: float
    gross_loss: float
    net_pnl: float
    avg_pnl: float
    max_dd_money: float
    avg_slippage_px: float
    best_hour_utc: str
    worst_hour_utc: str
    pnl_status_th: str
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
        gl = abs(float(np.sum(nets[nets <= 0])))
        net_sum = float(np.sum(nets))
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

        if net_sum > 1e-6:
            status_th = "ได้กำไร"
        elif net_sum < -1e-6:
            status_th = "ขาดทุน"
        else:
            status_th = "เท่าทุน"

        # Capital Allocation Rule (disciplined sample-size gating)
        if n < 15:
            verdict = f"COLLECT_DATA ({n}/15)"
        elif pf >= 1.50 and net_sum > 0:
            verdict = "SCALE_UP (+0.25% Risk)"
        elif pf >= 1.15 and net_sum > 0:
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
                gross_profit=gp,
                gross_loss=gl,
                net_pnl=net_sum,
                avg_pnl=float(np.mean(nets)) if n else 0.0,
                max_dd_money=max_dd,
                avg_slippage_px=avg_slip,
                best_hour_utc=f"{best_hr[0]:02d}:00 ({best_hr[1]:+.1f})" if best_hr else "-",
                worst_hour_utc=f"{worst_hr[0]:02d}:00 ({worst_hr[1]:+.1f})" if worst_hr else "-",
                pnl_status_th=status_th,
                allocation_verdict=verdict,
            )
        )
    # Rank highest net profit first so winners are at top and losers at bottom
    metrics.sort(key=lambda m: m.net_pnl, reverse=True)
    return metrics


def save_trade_ledger_csv(
    deals: list[DealRecord],
    csv_path: Path = LEDGER_PATH,
    *,
    exclude_smoke_tests: bool = True,
) -> int:
    """Persist closed deals permanently into a deduplicated atomic CSV ledger."""
    fieldnames = [
        "deal_ticket",
        "order_ticket",
        "close_time_utc",
        "close_time_local",
        "magic",
        "engine_name",
        "symbol",
        "close_side",
        "volume",
        "close_price",
        "profit",
        "commission",
        "swap",
        "net_pnl",
        "result",
        "comment",
    ]
    rows_by_ticket: dict[int, dict[str, Any]] = {}
    if csv_path.exists():
        try:
            with csv_path.open("r", encoding="utf-8-sig", newline="") as fh:
                for row in csv.DictReader(fh):
                    tk = int(row.get("deal_ticket", "0") or 0)
                    if tk > 0:
                        rows_by_ticket[tk] = row
        except Exception:
            rows_by_ticket = {}

    for d in deals:
        if d.entry_type not in (1, 3):
            continue
        if exclude_smoke_tests and "SMOKE" in d.comment.upper():
            continue
        net = float(d.profit + d.commission + d.swap)
        dt_utc = datetime.fromtimestamp(d.time_utc, tz=timezone.utc)
        rows_by_ticket[d.ticket] = {
            "deal_ticket": str(d.ticket),
            "order_ticket": str(d.order_ticket),
            "close_time_utc": dt_utc.strftime("%Y-%m-%d %H:%M:%S"),
            "close_time_local": dt_utc.astimezone().strftime("%Y-%m-%d %H:%M:%S"),
            "magic": str(d.magic),
            "engine_name": MAGIC_LABELS.get(d.magic, f"MAGIC_{d.magic}"),
            "symbol": d.symbol,
            "close_side": "BUY" if d.deal_type == 0 else "SELL",
            "volume": f"{d.volume:.2f}",
            "close_price": f"{d.price:.5f}",
            "profit": f"{d.profit:.2f}",
            "commission": f"{d.commission:.2f}",
            "swap": f"{d.swap:.2f}",
            "net_pnl": f"{net:.2f}",
            "result": "WIN" if net > 0 else ("LOSS" if net < 0 else "FLAT"),
            "comment": d.comment,
        }

    ordered = sorted(rows_by_ticket.values(), key=lambda r: (str(r.get("close_time_utc", "")), int(r["deal_ticket"])))
    csv_path.parent.mkdir(parents=True, exist_ok=True)
    tmp = csv_path.with_suffix(".tmp.csv")
    with tmp.open("w", encoding="utf-8-sig", newline="") as fh:
        writer = csv.DictWriter(fh, fieldnames=fieldnames)
        writer.writeheader()
        writer.writerows(ordered)
    tmp.replace(csv_path)
    return len(ordered)


def format_scorecard_markdown(
    metrics: list[MagicMetrics],
    *,
    days: int,
    account_login: int | str = "N/A",
    currency: str = "THB",
    equity: float = 0.0,
) -> str:
    now_str = datetime.now().strftime("%Y-%m-%d %H:%M")
    total_trades = sum(m.trades for m in metrics)
    total_gp = sum(m.gross_profit for m in metrics)
    total_gl = sum(m.gross_loss for m in metrics)
    total_net = sum(m.net_pnl for m in metrics)
    winners = [m for m in metrics if m.net_pnl > 1e-6]
    losers = [m for m in metrics if m.net_pnl < -1e-6]

    lines = [
        f"# AuraQuant Live Profit/Loss Scorecard แยกตามบอทและคู่เทรด ({now_str})",
        "",
        f"- **ช่วงเวลา:** ย้อนหลัง `{days}` วัน | **บัญชี:** `{account_login}` | **Equity:** `{equity:,.2f} {currency}`",
        f"- **สรุปรวมทั้งหมด:** `{total_trades}` ไม้ | กำไรรวม `+{total_gp:,.2f}` | ขาดทุนรวม `-{total_gl:,.2f}` | **สุทธิ `{total_net:+,.2f} {currency}`**",
        "- **กติกา:** ตัดไม้ทดสอบ (`*SMOKE*`) ออกอัตโนมัติ และเกณฑ์ปรับเงิน/ปิดบอทปลดล็อกเมื่อเก็บครบ `>= 15` ไม้ต่อเครื่อง",
        "",
    ]
    if not metrics:
        lines.append("> ยังไม่มีประวัติปิดออเดอร์จริงในช่วงเวลานี้ (รอมีไม้ปิดแล้วระบบจะบันทึกให้อัตโนมัติ)")
        return "\n".join(lines) + "\n"

    lines.append("## สรุปชัดเจน: ตัวไหนทำกำไร vs ตัวไหนขาดทุน")
    if winners:
        lines.append("### ตัวที่ทำกำไร (Winners)")
        for m in winners:
            lines.append(
                f"- **{m.engine_name}** (`{m.symbol}` | Magic `{m.magic}`): **`{m.net_pnl:+,.2f} {currency}`** "
                f"| `{m.trades}` ไม้ (`{m.wins}W/{m.losses}L`, WR `{m.win_rate_pct:.1f}%`, PF `{m.profit_factor:.2f}`) | {m.allocation_verdict}"
            )
    else:
        lines.append("- **ตัวที่ทำกำไร:** ยังไม่มี")

    if losers:
        lines.append("### ตัวที่ขาดทุน (Losers)")
        for m in losers:
            lines.append(
                f"- **{m.engine_name}** (`{m.symbol}` | Magic `{m.magic}`): **`{m.net_pnl:+,.2f} {currency}`** "
                f"| `{m.trades}` ไม้ (`{m.wins}W/{m.losses}L`, WR `{m.win_rate_pct:.1f}%`, PF `{m.profit_factor:.2f}`) | {m.allocation_verdict}"
            )
    else:
        lines.append("- **ตัวที่ขาดทุน:** ยังไม่มี (`0` ตัว)")

    lines += [
        "",
        "## ตารางสถิติละเอียดแยกตาม Magic Number",
        f"| สถานะ | Magic | Engine | Symbol | Trades | WR% | **PF** | กำไรรวม | ขาดทุนรวม | **Net PnL ({currency})** | Avg/Tr | Max DD | Avg Slip | Best UTC | Worst UTC | **Action** |",
        "| --- | ---: | --- | --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | --- | --- | --- |",
    ]
    for m in metrics:
        lines.append(
            f"| {m.pnl_status_th} | `{m.magic}` | {m.engine_name} | {m.symbol} | {m.trades} ({m.wins}W/{m.losses}L) | "
            f"{m.win_rate_pct:.1f}% | **{m.profit_factor:.2f}** | +{m.gross_profit:.2f} | -{m.gross_loss:.2f} | **{m.net_pnl:+.2f}** | {m.avg_pnl:+.2f} | "
            f"{m.max_dd_money:.2f} | {m.avg_slippage_px:+.3f} | {m.best_hour_utc} | {m.worst_hour_utc} | **{m.allocation_verdict}** |"
        )
    return "\n".join(lines) + "\n"


def save_scorecard_outputs(
    metrics: list[MagicMetrics],
    records: list[DealRecord],
    *,
    days: int,
    account_login: int | str = "N/A",
    currency: str = "THB",
    equity: float = 0.0,
    report_path: Path = REPORT_PATH,
    json_path: Path = JSON_PATH,
    ledger_path: Path = LEDGER_PATH,
    exclude_smoke_tests: bool = True,
) -> tuple[str, int]:
    """Atomically save Markdown report, JSON summary, and permanent CSV trade ledger."""
    ledger_rows = save_trade_ledger_csv(records, csv_path=ledger_path, exclude_smoke_tests=exclude_smoke_tests)
    md = format_scorecard_markdown(
        metrics,
        days=days,
        account_login=account_login,
        currency=currency,
        equity=equity,
    )
    report_path.parent.mkdir(parents=True, exist_ok=True)
    tmp_md = report_path.with_suffix(".tmp.md")
    tmp_md.write_text(md, encoding="utf-8")
    tmp_md.replace(report_path)

    payload = {
        "updated_local": datetime.now().strftime("%Y-%m-%d %H:%M:%S"),
        "days": days,
        "account_login": account_login,
        "currency": currency,
        "equity": round(float(equity), 2),
        "total_trades": sum(m.trades for m in metrics),
        "total_net_pnl": round(sum(m.net_pnl for m in metrics), 2),
        "ledger_total_rows": ledger_rows,
        "winners": [asdict(m) for m in metrics if m.net_pnl > 1e-6],
        "losers": [asdict(m) for m in metrics if m.net_pnl < -1e-6],
        "engines": [asdict(m) for m in metrics],
    }
    json_path.parent.mkdir(parents=True, exist_ok=True)
    tmp_js = json_path.with_suffix(".tmp.json")
    tmp_js.write_text(json.dumps(payload, ensure_ascii=False, indent=2), encoding="utf-8")
    tmp_js.replace(json_path)
    return md, ledger_rows


def collect_mt5_deals_from_session(mt5_mod: Any, days: int = 30) -> tuple[list[DealRecord], dict[str, Any]]:
    """Collect closed/entry deals using an already-initialized MetaTrader5 module (never shuts down MT5)."""
    acc = mt5_mod.account_info()
    now_dt = datetime.now(timezone.utc)
    from_dt = now_dt - timedelta(days=days)
    raw_deals = mt5_mod.history_deals_get(from_dt, now_dt + timedelta(hours=12)) or []
    raw_orders = mt5_mod.history_orders_get(from_dt, now_dt + timedelta(hours=12)) or []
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
    return records, meta


def sync_live_mt5_scorecard_from_session(
    mt5_mod: Any,
    *,
    days: int = 30,
    include_smoke: bool = False,
) -> tuple[list[MagicMetrics], dict[str, Any], int]:
    """Pull deals from an active MT5 session, compute scorecard, and save all outputs atomically."""
    records, meta = collect_mt5_deals_from_session(mt5_mod, days=days)
    metrics = compute_magic_scorecard(records, exclude_smoke_tests=not include_smoke)
    _, ledger_rows = save_scorecard_outputs(
        metrics,
        records,
        days=days,
        account_login=meta["login"],
        currency=meta["currency"],
        equity=meta["equity"],
        exclude_smoke_tests=not include_smoke,
    )
    return metrics, meta, ledger_rows


def pull_live_mt5_scorecard(days: int = 30, include_smoke: bool = False) -> tuple[list[MagicMetrics], dict[str, Any], list[DealRecord]]:
    import MetaTrader5 as mt5

    if not mt5.initialize():
        raise RuntimeError(f"MT5 initialize failed: {mt5.last_error()}")
    try:
        records, meta = collect_mt5_deals_from_session(mt5, days=days)
        return compute_magic_scorecard(records, exclude_smoke_tests=not include_smoke), meta, records
    finally:
        mt5.shutdown()


def main() -> None:
    if hasattr(sys.stdout, "reconfigure"):
        try:
            sys.stdout.reconfigure(encoding="utf-8", errors="replace")
        except Exception:
            pass
    parser = argparse.ArgumentParser(description="AuraQuant Magic Number Weekly Scorecard & Slippage Audit")
    parser.add_argument("--days", type=int, default=30, help="Lookback window in days (default: 30)")
    parser.add_argument("--include-smoke", action="store_true", help="Include smoke test deals")
    args = parser.parse_args()

    metrics, meta, records = pull_live_mt5_scorecard(days=args.days, include_smoke=args.include_smoke)
    md, ledger_rows = save_scorecard_outputs(
        metrics,
        records,
        days=args.days,
        account_login=meta["login"],
        currency=meta["currency"],
        equity=meta["equity"],
        exclude_smoke_tests=not args.include_smoke,
    )
    print(md)
    print(f"Saved Scorecard -> {REPORT_PATH}")
    print(f"Saved JSON      -> {JSON_PATH}")
    print(f"Saved Ledger    -> {LEDGER_PATH} ({ledger_rows} closed trades)")


if __name__ == "__main__":
    main()
