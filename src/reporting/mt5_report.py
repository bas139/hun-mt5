"""Pure aggregation and Thai/Markdown reporting helpers for MetaTrader 5 trade history."""

from __future__ import annotations

import csv
from dataclasses import dataclass
from datetime import datetime, timedelta, timezone
from pathlib import Path
from typing import Any


@dataclass(frozen=True)
class TradeRecord:
    ticket: int
    symbol: str
    direction: str
    volume: float
    close_time_ts: int
    net_profit: float
    comment: str
    magic: int


@dataclass(frozen=True)
class PerformanceSummary:
    total_trades: int
    wins: int
    losses: int
    breakevens: int
    win_rate_pct: float
    net_profit: float
    gross_profit: float
    gross_loss: float
    profit_factor: float
    expectancy: float
    avg_win: float
    avg_loss: float
    best_trade: float
    worst_trade: float
    max_drawdown_usd: float


def _to_local_dt(ts: int, tz_offset_hours: int) -> datetime:
    tz = timezone(timedelta(hours=tz_offset_hours))
    return datetime.fromtimestamp(int(ts), tz=timezone.utc).astimezone(tz)


def compute_summary(trades: list[TradeRecord]) -> PerformanceSummary:
    """Compute exact win rate, profit factor, expectancy, and max drawdown from closed deals."""
    if not trades:
        return PerformanceSummary(
            total_trades=0,
            wins=0,
            losses=0,
            breakevens=0,
            win_rate_pct=0.0,
            net_profit=0.0,
            gross_profit=0.0,
            gross_loss=0.0,
            profit_factor=0.0,
            expectancy=0.0,
            avg_win=0.0,
            avg_loss=0.0,
            best_trade=0.0,
            worst_trade=0.0,
            max_drawdown_usd=0.0,
        )

    ordered = sorted(trades, key=lambda t: (t.close_time_ts, t.ticket))
    profits = [float(t.net_profit) for t in ordered]
    win_vals = [p for p in profits if p > 0.0]
    loss_vals = [p for p in profits if p < 0.0]
    be_cnt = sum(1 for p in profits if p == 0.0)

    wins = len(win_vals)
    losses = len(loss_vals)
    total = len(profits)
    gross_profit = float(sum(win_vals))
    gross_loss = float(sum(loss_vals))
    net_profit = float(sum(profits))

    if wins == 0:
        pf = 0.0
    elif gross_loss == 0.0:
        pf = 99.99
    else:
        pf = gross_profit / abs(gross_loss)

    cum = 0.0
    peak = 0.0
    max_dd = 0.0
    for p in profits:
        cum += p
        if cum > peak:
            peak = cum
        dd = peak - cum
        if dd > max_dd:
            max_dd = dd

    return PerformanceSummary(
        total_trades=total,
        wins=wins,
        losses=losses,
        breakevens=be_cnt,
        win_rate_pct=round((wins / total) * 100.0, 2),
        net_profit=round(net_profit, 2),
        gross_profit=round(gross_profit, 2),
        gross_loss=round(gross_loss, 2),
        profit_factor=round(pf, 2),
        expectancy=round(net_profit / total, 2),
        avg_win=round(gross_profit / wins, 2) if wins > 0 else 0.0,
        avg_loss=round(gross_loss / losses, 2) if losses > 0 else 0.0,
        best_trade=round(max(profits), 2),
        worst_trade=round(min(profits), 2),
        max_drawdown_usd=round(max_dd, 2),
    )


def group_by_day(trades: list[TradeRecord], tz_offset_hours: int = 7) -> dict[str, PerformanceSummary]:
    buckets: dict[str, list[TradeRecord]] = {}
    for t in trades:
        day_key = _to_local_dt(t.close_time_ts, tz_offset_hours).strftime("%Y-%m-%d")
        buckets.setdefault(day_key, []).append(t)
    return {k: compute_summary(buckets[k]) for k in sorted(buckets.keys())}


def group_by_symbol(trades: list[TradeRecord]) -> dict[str, PerformanceSummary]:
    buckets: dict[str, list[TradeRecord]] = {}
    for t in trades:
        buckets.setdefault(t.symbol, []).append(t)
    summaries = {k: compute_summary(v) for k, v in buckets.items()}
    return dict(sorted(summaries.items(), key=lambda kv: (-kv[1].net_profit, kv[0])))


def group_by_hour(trades: list[TradeRecord], tz_offset_hours: int = 7) -> dict[int, PerformanceSummary]:
    buckets: dict[int, list[TradeRecord]] = {}
    for t in trades:
        hr = _to_local_dt(t.close_time_ts, tz_offset_hours).hour
        buckets.setdefault(hr, []).append(t)
    return {k: compute_summary(buckets[k]) for k in sorted(buckets.keys())}


def _fmt_summary_line(label: str, s: PerformanceSummary) -> str:
    return (
        f"  {label:<14} | ไม้: {s.total_trades:3d} (W:{s.wins:2d} L:{s.losses:2d})"
        f" | WR: {s.win_rate_pct:5.1f}% | PF: {s.profit_factor:5.2f}"
        f" | สุทธิ: {s.net_profit:+9.2f}$ | DD: {s.max_drawdown_usd:6.2f}$"
    )


def render_console_report(
    account_meta: dict[str, Any],
    open_positions: list[dict[str, Any]],
    bot_trades: list[TradeRecord],
    all_trades: list[TradeRecord],
    days: int,
    tz_offset_hours: int = 7,
) -> str:
    """Render concise Thai terminal report comparing Bot performance vs Total Account."""
    bot_sum = compute_summary(bot_trades)
    all_sum = compute_summary(all_trades)
    target_trades = bot_trades if bot_trades else all_trades
    daily = group_by_day(target_trades, tz_offset_hours=tz_offset_hours)
    by_sym = group_by_symbol(target_trades)
    by_hr = group_by_hour(target_trades, tz_offset_hours=tz_offset_hours)

    mode = "DEMO" if account_meta.get("is_demo", True) else "LIVE"
    lines: list[str] = [
        "=" * 74,
        f"  AuraQuant MT5 Daily Performance Report ({days} วันล่าสุด | UTC{tz_offset_hours:+d})",
        "=" * 74,
        (
            f"  บัญชี: {mode} #{account_meta.get('login', '-')}"
            f" | Balance: ${float(account_meta.get('balance', 0.0)):,.2f}"
            f" | Equity: ${float(account_meta.get('equity', 0.0)):,.2f}"
            f" | Floating: {float(account_meta.get('floating_profit', 0.0)):+.2f}$"
        ),
        "-" * 74,
        "[สรุปภาพรวม]",
        _fmt_summary_line("เฉพาะบอท AQ", bot_sum),
        _fmt_summary_line("ทั้งพอร์ตรวม", all_sum),
    ]

    ref_sum = bot_sum if bot_sum.total_trades > 0 else all_sum
    if ref_sum.total_trades > 0:
        lines.append(
            f"  Expectancy: {ref_sum.expectancy:+.2f}$/ไม้ | Avg Win: {ref_sum.avg_win:+.2f}$"
            f" | Avg Loss: {ref_sum.avg_loss:+.2f}$ | Best: {ref_sum.best_trade:+.2f}$"
            f" | Worst: {ref_sum.worst_trade:+.2f}$"
        )

    lines.append("-" * 74)
    lines.append("[สรุปรายวัน" + (" (เฉพาะบอท)" if bot_trades else " (ทั้งบัญชี)") + "]")
    if not daily:
        lines.append("  ยังไม่มีออเดอร์ที่ปิดในช่วงเวลานี้")
    else:
        for d, ds in daily.items():
            lines.append(_fmt_summary_line(d, ds))

    lines.append("-" * 74)
    lines.append("[แยกตามคู่เงิน / สินทรัพย์]")
    if not by_sym:
        lines.append("  ไม่มีข้อมูล")
    else:
        for sym, ss in by_sym.items():
            lines.append(_fmt_summary_line(sym, ss))

    if by_hr:
        best_hr, best_hs = max(by_hr.items(), key=lambda kv: (kv[1].net_profit, kv[1].win_rate_pct))
        worst_hr, worst_hs = min(by_hr.items(), key=lambda kv: (kv[1].net_profit, -kv[1].total_trades))
        lines.append("-" * 74)
        lines.append(
            f"[ช่วงเวลาเด่น UTC{tz_offset_hours:+d}]"
            f" ดีสุด: {best_hr:02d}:00 ({best_hs.net_profit:+.2f}$, WR {best_hs.win_rate_pct:.0f}%)"
            f" | แย่สุด: {worst_hr:02d}:00 ({worst_hs.net_profit:+.2f}$, WR {worst_hs.win_rate_pct:.0f}%)"
        )

    lines.append("-" * 74)
    lines.append(f"[ออเดอร์ที่กำลังเปิดค้างอยู่ ({len(open_positions)} ไม้)]")
    if not open_positions:
        lines.append("  ไม่มีออเดอร์เปิดค้างในขณะนี้")
    else:
        for p in open_positions:
            lines.append(
                f"  #{p['ticket']} {p['symbol']:<8} {p['direction']:<4} {p['volume']:.2f} lot"
                f" @ {p['price_open']} | SL={p['sl']} TP={p['tp']} | P&L: {p['profit']:+.2f}$ ({p['comment']})"
            )
    lines.append("=" * 74)
    return "\n".join(lines)


def render_markdown_report(
    account_meta: dict[str, Any],
    open_positions: list[dict[str, Any]],
    bot_trades: list[TradeRecord],
    all_trades: list[TradeRecord],
    days: int,
    tz_offset_hours: int = 7,
) -> str:
    """Render Markdown daily performance report for archival in reports/."""
    bot_sum = compute_summary(bot_trades)
    all_sum = compute_summary(all_trades)
    target = bot_trades if bot_trades else all_trades
    daily = group_by_day(target, tz_offset_hours=tz_offset_hours)
    by_sym = group_by_symbol(target)
    mode = "DEMO" if account_meta.get("is_demo", True) else "LIVE"

    md: list[str] = [
        f"# AuraQuant MT5 Daily Performance Report ({days} วันล่าสุด)",
        "",
        f"- **บัญชี:** {mode} `#{account_meta.get('login', '-')}`",
        f"- **Balance:** `${float(account_meta.get('balance', 0.0)):,.2f}` | **Equity:** `${float(account_meta.get('equity', 0.0)):,.2f}` | **Floating:** `{float(account_meta.get('floating_profit', 0.0)):+.2f}$`",
        "",
        "## สรุปภาพรวม",
        "",
        "| กลุ่ม | จำนวนไม้ (W/L) | Win Rate | Profit Factor | กำไรสุทธิ | Expectancy | Max DD |",
        "| :--- | :---: | :---: | :---: | :---: | :---: | :---: |",
        f"| เฉพาะบอท AQ | {bot_sum.total_trades} ({bot_sum.wins}/{bot_sum.losses}) | {bot_sum.win_rate_pct:.1f}% | {bot_sum.profit_factor:.2f} | {bot_sum.net_profit:+.2f}$ | {bot_sum.expectancy:+.2f}$ | {bot_sum.max_drawdown_usd:.2f}$ |",
        f"| ทั้งพอร์ตรวม | {all_sum.total_trades} ({all_sum.wins}/{all_sum.losses}) | {all_sum.win_rate_pct:.1f}% | {all_sum.profit_factor:.2f} | {all_sum.net_profit:+.2f}$ | {all_sum.expectancy:+.2f}$ | {all_sum.max_drawdown_usd:.2f}$ |",
        "",
        "## รายวัน",
        "",
        "| วันที่ | จำนวนไม้ (W/L) | Win Rate | Profit Factor | กำไรสุทธิ | Max DD |",
        "| :--- | :---: | :---: | :---: | :---: | :---: |",
    ]
    if not daily:
        md.append("| - | 0 | 0.0% | 0.00 | +0.00$ | 0.00$ |")
    else:
        for d, s in daily.items():
            md.append(f"| {d} | {s.total_trades} ({s.wins}/{s.losses}) | {s.win_rate_pct:.1f}% | {s.profit_factor:.2f} | {s.net_profit:+.2f}$ | {s.max_drawdown_usd:.2f}$ |")

    md.extend(
        [
            "",
            "## แยกตามคู่เงิน",
            "",
            "| คู่เงิน | จำนวนไม้ (W/L) | Win Rate | Profit Factor | กำไรสุทธิ |",
            "| :--- | :---: | :---: | :---: | :---: |",
        ]
    )
    if not by_sym:
        md.append("| - | 0 | 0.0% | 0.00 | +0.00$ |")
    else:
        for sym, s in by_sym.items():
            md.append(f"| {sym} | {s.total_trades} ({s.wins}/{s.losses}) | {s.win_rate_pct:.1f}% | {s.profit_factor:.2f} | {s.net_profit:+.2f}$ |")

    md.extend(["", f"## ออเดอร์ที่เปิดค้างอยู่ ({len(open_positions)} ไม้)", ""])
    if not open_positions:
        md.append("- ไม่มีออเดอร์เปิดค้าง")
    else:
        for p in open_positions:
            md.append(
                f"- `#{p['ticket']}` **{p['symbol']}** {p['direction']} `{p['volume']:.2f}` lot @ `{p['price_open']}` (P&L `{p['profit']:+.2f}$`)"
            )
    return "\n".join(md) + "\n"


def export_trades_csv(trades: list[TradeRecord], output_path: Path, tz_offset_hours: int = 7) -> None:
    """Write chronological closed-trade ledger CSV."""
    output_path.parent.mkdir(parents=True, exist_ok=True)
    ordered = sorted(trades, key=lambda t: (t.close_time_ts, t.ticket))
    with output_path.open("w", newline="", encoding="utf-8") as f:
        writer = csv.writer(f)
        writer.writerow(["ticket", "close_time_local", "symbol", "direction", "volume", "net_profit", "magic", "comment"])
        for t in ordered:
            dt_str = _to_local_dt(t.close_time_ts, tz_offset_hours).strftime("%Y-%m-%d %H:%M:%S")
            writer.writerow([t.ticket, dt_str, t.symbol, t.direction, f"{t.volume:.2f}", f"{t.net_profit:.2f}", t.magic, t.comment])
