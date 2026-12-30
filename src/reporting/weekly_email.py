"""Detailed Thai weekly MT5 performance report & SMTP email delivery helpers."""

from __future__ import annotations

from email.message import EmailMessage
import html
import json
import os
from pathlib import Path
import smtplib
from datetime import datetime, timedelta, timezone
from typing import Any

from src.reporting.mt5_report import (
    PerformanceSummary,
    TradeRecord,
    compute_summary,
    group_by_day,
    group_by_hour,
    group_by_symbol,
)


def default_email_config_path() -> Path:
    appdata = os.environ.get("APPDATA", "")
    base = Path(appdata) if appdata else Path.home()
    return base / "AuraQuant" / "email_config.json"


_THAI_MONTHS = (
    "",
    "ม.ค.",
    "ก.พ.",
    "มี.ค.",
    "เม.ย.",
    "พ.ค.",
    "มิ.ย.",
    "ก.ค.",
    "ส.ค.",
    "ก.ย.",
    "ต.ค.",
    "พ.ย.",
    "ธ.ค.",
)


def _fmt_pf(summary: PerformanceSummary, *, verbose: bool = False) -> str:
    if summary.total_trades == 0:
        return "0.00"
    if summary.wins > 0 and summary.losses == 0:
        return "∞ (ไร้ไม้แพ้)" if verbose else "∞"
    return f"{summary.profit_factor:.2f}"


def _fmt_thai_short_date(day_str: str) -> str:
    try:
        dt = datetime.strptime(day_str, "%Y-%m-%d")
        return f"{dt.day} {_THAI_MONTHS[dt.month]}"
    except ValueError:
        return day_str


def _fmt_price(value: Any) -> str:
    try:
        return f"{float(value):.5f}".rstrip("0").rstrip(".")
    except (TypeError, ValueError):
        return str(value)


def evaluate_live_readiness(summary: PerformanceSummary, balance: float) -> dict[str, Any]:
    """Check the 4 live-readiness milestones before deploying real capital."""
    dd_pct = (summary.max_drawdown_usd / balance * 100.0) if balance > 0.0 else 0.0
    ret_pct = (summary.net_profit / balance * 100.0) if balance > 0.0 else 0.0
    sample_ok = summary.total_trades >= 10
    progress_pct = min(100, int(round(summary.total_trades / 30.0 * 100.0)))

    trades_ok = summary.total_trades >= 30
    wr_ok = sample_ok and summary.win_rate_pct >= 50.0
    pf_ok = sample_ok and ((summary.wins > 0 and summary.losses == 0) or summary.profit_factor >= 1.20)
    dd_ok = sample_ok and dd_pct <= 8.0

    pf_str = _fmt_pf(summary, verbose=False)
    checks = [
        {
            "key": "trades",
            "label": "จำนวนออเดอร์ปิดครบ 30 ไม้ขึ้นไป",
            "actual": f"{summary.total_trades} / 30 ไม้",
            "passed": trades_ok,
            "status_text": "ผ่าน" if trades_ok else "รอเก็บเพิ่ม",
        },
        {
            "key": "win_rate",
            "label": "Win Rate เฉลี่ย >= 50.0%",
            "actual": f"{summary.win_rate_pct:.1f}%",
            "passed": wr_ok,
            "status_text": "ผ่าน" if wr_ok else ("รอครบ 10+ ไม้" if not sample_ok else "ยังไม่ถึง"),
        },
        {
            "key": "profit_factor",
            "label": "Profit Factor >= 1.20",
            "actual": pf_str,
            "passed": pf_ok,
            "status_text": "ผ่าน" if pf_ok else ("รอครบ 10+ ไม้" if not sample_ok else "ยังไม่ถึง"),
        },
        {
            "key": "max_dd",
            "label": "Max Drawdown ไม่เกิน 8.0%",
            "actual": f"{dd_pct:.2f}%",
            "passed": dd_ok,
            "status_text": "ผ่าน" if dd_ok else ("รอครบ 10+ ไม้" if not sample_ok else "เกินเกณฑ์"),
        },
    ]
    passed_count = sum(1 for c in checks if c["passed"])
    ready = passed_count == len(checks) and summary.net_profit > 0.0
    if ready:
        verdict = "ผ่านเกณฑ์ครบ 4/4 ข้อ — พร้อมพิจารณาย้ายลงพอร์ตจริง (Standard Cent)"
    elif not sample_ok:
        verdict = f"เพิ่งเริ่มเก็บสถิติ ({summary.total_trades}/30 ไม้) — ต้องรออย่างน้อย 10+ ไม้ก่อนประเมินผล"
    elif summary.total_trades < 30:
        verdict = f"กำลังเก็บสถิติ ({passed_count}/4 ข้อ) — แนะนำปล่อยซ้อมต่อให้ครบ 30 ไม้ก่อนลงเงินจริง"
    else:
        verdict = f"ยังไม่ผ่านเกณฑ์บางข้อ ({passed_count}/4 ข้อ) — ควรปล่อยซ้อมและติดตามผลอีก 1 สัปดาห์"

    return {
        "passed_count": passed_count,
        "total_checks": len(checks),
        "ready": ready,
        "sample_ok": sample_ok,
        "progress_pct": progress_pct,
        "dd_pct": round(dd_pct, 2),
        "return_pct": round(ret_pct, 2),
        "verdict_th": verdict,
        "checks": checks,
    }


def build_weekly_insights(
    summary: PerformanceSummary,
    by_sym: dict[str, PerformanceSummary],
    by_hr: dict[int, PerformanceSummary],
    *,
    tz_offset_hours: int = 7,
    currency: str = "USD",
) -> list[str]:
    """Generate concise, readable Thai takeaways for the weekly email."""
    if summary.total_trades == 0:
        return [
            "สัปดาห์นี้ยังไม่มีออเดอร์ปิด — บอทกำลังคัดสัญญาณที่ตรง Quad-TF (M15/H1/D1) + LightGBM + ปลอดข่าวแรงเท่านั้น"
        ]

    unit = currency if currency else "USD"
    notes: list[str] = []

    if by_sym:
        best_sym, best_ss = max(by_sym.items(), key=lambda kv: (kv[1].net_profit, kv[1].win_rate_pct))
        notes.append(
            f"คู่ทำกำไรเด่น: {best_sym} ({best_ss.net_profit:+.2f} {unit} | WR {best_ss.win_rate_pct:.1f}% จาก {best_ss.total_trades} ไม้)"
        )
        if len(by_sym) > 1:
            worst_sym, worst_ss = min(by_sym.items(), key=lambda kv: (kv[1].net_profit, -kv[1].total_trades))
            if worst_ss.net_profit < 0.0:
                notes.append(
                    f"คู่ที่ควรจับตา: {worst_sym} ({worst_ss.net_profit:+.2f} {unit} | WR {worst_ss.win_rate_pct:.1f}% จาก {worst_ss.total_trades} ไม้)"
                )

    if by_hr:
        best_hr, best_hs = max(by_hr.items(), key=lambda kv: (kv[1].net_profit, kv[1].win_rate_pct))
        hr_note = f"ช่วงเวลาแม่นสุด (UTC{tz_offset_hours:+d}): {best_hr:02d}:00 น. ({best_hs.net_profit:+.2f} {unit}, WR {best_hs.win_rate_pct:.0f}%)"
        if len(by_hr) > 1:
            worst_hr, worst_hs = min(by_hr.items(), key=lambda kv: (kv[1].net_profit, -kv[1].total_trades))
            hr_note += f" | อ่อนสุด: {worst_hr:02d}:00 น. ({worst_hs.net_profit:+.2f} {unit})"
        notes.append(hr_note)

    if summary.avg_loss < 0.0 and summary.avg_win > 0.0:
        payoff = summary.avg_win / abs(summary.avg_loss)
        notes.append(
            f"เฉลี่ยชนะ {summary.avg_win:+.2f} {unit} vs เฉลี่ยแพ้ {summary.avg_loss:+.2f} {unit} (Win/Loss Payoff = {payoff:.2f}x)"
        )

    best_worst = f"ไม้ดีสุด: {summary.best_trade:+.2f} {unit}"
    if summary.losses > 0:
        best_worst += f" | ไม้แย่สุด: {summary.worst_trade:+.2f} {unit}"
    notes.append(best_worst)

    return notes


def _date_window_label(days: int, tz_offset_hours: int) -> str:
    tz = timezone(timedelta(hours=tz_offset_hours))
    end_dt = datetime.now(tz)
    start_dt = end_dt - timedelta(days=max(1, days))
    return f"{start_dt.strftime('%d/%m/%Y')} - {end_dt.strftime('%d/%m/%Y')}"


def _select_target_trades(bot_trades: list[TradeRecord], all_trades: list[TradeRecord]) -> tuple[list[TradeRecord], str]:
    if bot_trades:
        return bot_trades, "เฉพาะบอท AuraQuant"
    return all_trades, "ทั้งบัญชีรวม"


def render_weekly_email_html(
    account_meta: dict[str, Any],
    open_positions: list[dict[str, Any]],
    bot_trades: list[TradeRecord],
    all_trades: list[TradeRecord],
    *,
    days: int = 7,
    tz_offset_hours: int = 7,
) -> tuple[str, str]:
    """Render mobile-friendly, editorial Thai HTML weekly report email."""
    target_trades, scope_label = _select_target_trades(bot_trades, all_trades)
    bot_sum = compute_summary(bot_trades)
    all_sum = compute_summary(all_trades)
    ref_sum = bot_sum if bot_trades else all_sum

    balance = float(account_meta.get("balance", 0.0))
    equity = float(account_meta.get("equity", 0.0))
    floating = float(account_meta.get("floating_profit", 0.0))
    currency = str(account_meta.get("currency", "USD") or "USD")
    login = str(account_meta.get("login", "-"))
    mode = "DEMO" if account_meta.get("is_demo", True) else "LIVE"

    readiness = evaluate_live_readiness(ref_sum, balance)
    daily = group_by_day(target_trades, tz_offset_hours=tz_offset_hours)
    by_sym = group_by_symbol(target_trades)
    by_hr = group_by_hour(target_trades, tz_offset_hours=tz_offset_hours)
    insights = build_weekly_insights(ref_sum, by_sym, by_hr, tz_offset_hours=tz_offset_hours, currency=currency)
    window_str = _date_window_label(days, tz_offset_hours)

    pnl_sign = "+" if ref_sum.net_profit >= 0 else ""
    subject = (
        f"AuraQuant: {pnl_sign}{ref_sum.net_profit:.2f} {currency} "
        f"(WR {ref_sum.win_rate_pct:.0f}%, {ref_sum.total_trades} ไม้) · สรุป {days} วัน"
    )
    preheader = f"{window_str} | {readiness['verdict_th']} | {insights[0]}"

    pnl_col = "#15803d" if ref_sum.net_profit >= 0 else "#be123c"
    badge_bg = "#ecfdf5" if readiness["ready"] else "#eff6ff"
    badge_bd = "#86efac" if readiness["ready"] else "#bfdbfe"
    badge_fg = "#166534" if readiness["ready"] else "#1e40af"
    bar_fill_col = "#16a34a" if readiness["ready"] else "#2563eb"
    is_demo = bool(account_meta.get("is_demo", True))

    checklist_rows = []
    for item in readiness["checks"]:
        mark = "&#9989;" if item["passed"] else "&#9203;"
        status_txt = str(item.get("status_text", "ผ่าน" if item["passed"] else "รอเก็บเพิ่ม"))
        status_col = "#15803d" if item["passed"] else ("#475569" if not readiness["sample_ok"] else "#b45309")
        checklist_rows.append(
            f"<tr>"
            f"<td style='padding:8px 10px;border-bottom:1px solid #e5e7eb;font-size:13px;color:#111827;'>{mark} {html.escape(item['label'])}</td>"
            f"<td style='padding:8px 10px;border-bottom:1px solid #e5e7eb;font-size:13px;font-family:Consolas,monospace;text-align:right;white-space:nowrap;color:#111827;'>{html.escape(item['actual'])}</td>"
            f"<td style='padding:8px 10px;border-bottom:1px solid #e5e7eb;font-size:12px;font-weight:600;text-align:right;white-space:nowrap;color:{status_col};'>{html.escape(status_txt)}</td>"
            f"</tr>"
        )

    daily_rows = []
    if not daily:
        daily_rows.append(
            "<tr><td colspan='5' style='padding:12px;text-align:center;color:#475569;font-size:13px;'>ยังไม่มีออเดอร์ที่ปิดในช่วงเวลานี้</td></tr>"
        )
    else:
        for d, ds in daily.items():
            d_col = "#15803d" if ds.net_profit >= 0 else "#be123c"
            d_label = _fmt_thai_short_date(d)
            daily_rows.append(
                f"<tr>"
                f"<td style='padding:8px 10px;border-bottom:1px solid #e5e7eb;font-size:13px;white-space:nowrap;color:#111827;'>{html.escape(d_label)}</td>"
                f"<td style='padding:8px 10px;border-bottom:1px solid #e5e7eb;text-align:center;font-size:13px;white-space:nowrap;'>{ds.total_trades} ({ds.wins}W/{ds.losses}L)</td>"
                f"<td style='padding:8px 10px;border-bottom:1px solid #e5e7eb;text-align:right;font-family:Consolas,monospace;font-size:13px;white-space:nowrap;'>{ds.win_rate_pct:.1f}%</td>"
                f"<td style='padding:8px 10px;border-bottom:1px solid #e5e7eb;text-align:right;font-family:Consolas,monospace;font-size:13px;white-space:nowrap;'>{html.escape(_fmt_pf(ds))}</td>"
                f"<td style='padding:8px 10px;border-bottom:1px solid #e5e7eb;text-align:right;font-family:Consolas,monospace;font-size:13px;font-weight:700;white-space:nowrap;color:{d_col};'>{ds.net_profit:+.2f} {html.escape(currency)}</td>"
                f"</tr>"
            )

    sym_rows = []
    if not by_sym:
        sym_rows.append(
            "<tr><td colspan='5' style='padding:12px;text-align:center;color:#475569;font-size:13px;'>ยังไม่มีข้อมูลรายคู่เงิน</td></tr>"
        )
    else:
        for sym, ss in by_sym.items():
            s_col = "#15803d" if ss.net_profit >= 0 else "#be123c"
            sym_rows.append(
                f"<tr>"
                f"<td style='padding:8px 10px;border-bottom:1px solid #e5e7eb;font-family:Consolas,monospace;font-size:13px;font-weight:600;white-space:nowrap;'>{html.escape(sym)}</td>"
                f"<td style='padding:8px 10px;border-bottom:1px solid #e5e7eb;text-align:center;font-size:13px;white-space:nowrap;'>{ss.total_trades} ({ss.wins}W/{ss.losses}L)</td>"
                f"<td style='padding:8px 10px;border-bottom:1px solid #e5e7eb;text-align:right;font-family:Consolas,monospace;font-size:13px;white-space:nowrap;'>{ss.win_rate_pct:.1f}%</td>"
                f"<td style='padding:8px 10px;border-bottom:1px solid #e5e7eb;text-align:right;font-family:Consolas,monospace;font-size:13px;white-space:nowrap;'>{html.escape(_fmt_pf(ss))}</td>"
                f"<td style='padding:8px 10px;border-bottom:1px solid #e5e7eb;text-align:right;font-family:Consolas,monospace;font-size:13px;font-weight:700;white-space:nowrap;color:{s_col};'>{ss.net_profit:+.2f} {html.escape(currency)}</td>"
                f"</tr>"
            )

    open_rows = []
    if not open_positions:
        open_rows.append("<p style='margin:0;font-size:13px;color:#475569;'>ไม่มีออเดอร์เปิดค้างอยู่ขณะสรุปรายงาน</p>")
    else:
        items_html = []
        for p in open_positions:
            p_pnl = float(p.get("profit", 0.0))
            p_col = "#15803d" if p_pnl >= 0 else "#be123c"
            items_html.append(
                "<li style='margin:0 0 6px 0;font-size:13px;color:#1f2937;'>"
                f"<strong style='font-family:Consolas,monospace;'>{html.escape(str(p.get('symbol', '')))} {html.escape(str(p.get('direction', '')))}</strong> "
                f"({float(p.get('volume', 0.0)):.2f} lot @ {html.escape(_fmt_price(p.get('price_open', '')))}) &mdash; "
                f"<strong style='font-family:Consolas,monospace;color:{p_col};'>{p_pnl:+.2f} {html.escape(currency)}</strong> "
                f"<span style='color:#475569;'>[{html.escape(str(p.get('comment', '')))}]</span>"
                "</li>"
            )
        open_rows.append("<ul style='margin:0;padding-left:18px;'>" + "".join(items_html) + "</ul>")

    insight_items = "".join(
        f"<li style='margin:0 0 6px 0;font-size:13px;color:#1f2937;'>{html.escape(note)}</li>" for note in insights
    )
    thb_est = ref_sum.net_profit * 0.34
    if is_demo and currency.upper() == "USD":
        footer_note = (
            f"หมายเหตุ: บัญชี Demo นี้เทียบสัดส่วน 1:1 กับพอร์ตจริง 500 บาท (Standard Cent 1,500 USC) "
            f"โดย 1 USD = 1 เซ็นต์ (~0.34 บาท, รอบนี้ประมาณ {thb_est:+.2f} บาท) | แนบไฟล์ CSV รายละเอียดทุกไม้ไว้ในเมลนี้"
        )
    elif currency.upper() == "USC":
        footer_note = (
            f"หมายเหตุ: ยอดจริงในหน่วย US Cent (100 USC = 1 USD, รอบนี้ประมาณ {thb_est:+.2f} บาท) "
            "| แนบไฟล์ CSV รายละเอียดทุกไม้ไว้ในเมลนี้"
        )
    else:
        footer_note = "หมายเหตุ: แนบไฟล์ CSV รายละเอียดทุกไม้ที่ปิดในช่วงรายงานนี้ไว้ในอีเมลแล้ว"

    pf_kpi_display = _fmt_pf(ref_sum, verbose=True)

    body = f"""<!DOCTYPE html>
<html lang="th">
<head>
<meta charset="UTF-8" />
<meta name="viewport" content="width=device-width, initial-scale=1.0" />
<meta name="color-scheme" content="light dark" />
<title>{html.escape(subject)}</title>
</head>
<body style="margin:0;padding:18px 10px;background:#f3f4f6;color:#111827;font-family:'Segoe UI',Tahoma,Arial,sans-serif;line-height:1.6;letter-spacing:0;">
  <div style="display:none;max-height:0;overflow:hidden;opacity:0;mso-hide:all;">{html.escape(preheader)}</div>
  <table role="presentation" cellpadding="0" cellspacing="0" width="100%" style="max-width:680px;margin:0 auto;background:#ffffff;border:1px solid #e5e7eb;border-radius:10px;overflow:hidden;">
    <tr>
      <td style="padding:20px 24px;background:#0f172a;color:#f8fafc;">
        <div style="font-size:12px;color:#38bdf8;font-weight:700;">AURAQUANT MT5 · MASTER QUANT REPORT</div>
        <h1 style="margin:4px 0 6px 0;font-size:20px;line-height:1.35;color:#ffffff;">สรุปผลเทรดรายสัปดาห์ ({days} วันล่าสุด)</h1>
        <div style="font-size:13px;color:#cbd5e1;">
          ช่วงวันที่ {html.escape(window_str)} | บัญชี <strong>{html.escape(mode)} #{html.escape(login)}</strong> ({html.escape(scope_label)})
        </div>
        <div style="margin-top:8px;font-size:13px;color:#e2e8f0;font-family:Consolas,monospace;">
          Balance: {balance:,.2f} {html.escape(currency)} &nbsp;|&nbsp; Equity: {equity:,.2f} {html.escape(currency)} &nbsp;|&nbsp; Floating: {floating:+.2f} {html.escape(currency)}
        </div>
      </td>
    </tr>

    <tr>
      <td style="padding:18px 24px 8px 24px;">
        <table role="presentation" cellpadding="0" cellspacing="0" width="100%">
          <tr>
            <td width="49%" style="padding:12px 14px;background:#f8fafc;border:1px solid #e2e8f0;border-radius:8px;vertical-align:top;">
              <div style="font-size:12px;color:#475569;">กำไร/ขาดทุนสุทธิ</div>
              <div style="margin-top:4px;font-size:18px;font-weight:700;font-family:Consolas,monospace;color:{pnl_col};">{ref_sum.net_profit:+.2f} {html.escape(currency)}</div>
              <div style="font-size:12px;color:#475569;">ผลตอบแทน {readiness['return_pct']:+.2f}%</div>
            </td>
            <td width="2%">&nbsp;</td>
            <td width="49%" style="padding:12px 14px;background:#f8fafc;border:1px solid #e2e8f0;border-radius:8px;vertical-align:top;">
              <div style="font-size:12px;color:#475569;">Win Rate</div>
              <div style="margin-top:4px;font-size:18px;font-weight:700;font-family:Consolas,monospace;color:#0f172a;">{ref_sum.win_rate_pct:.1f}%</div>
              <div style="font-size:12px;color:#475569;">ชนะ {ref_sum.wins} / แพ้ {ref_sum.losses} ไม้</div>
            </td>
          </tr>
          <tr><td colspan="3" height="10" style="font-size:0;line-height:0;">&nbsp;</td></tr>
          <tr>
            <td width="49%" style="padding:12px 14px;background:#f8fafc;border:1px solid #e2e8f0;border-radius:8px;vertical-align:top;">
              <div style="font-size:12px;color:#475569;">Profit Factor</div>
              <div style="margin-top:4px;font-size:18px;font-weight:700;font-family:Consolas,monospace;color:#0f172a;">{html.escape(pf_kpi_display)}</div>
              <div style="font-size:12px;color:#475569;">เฉลี่ย {ref_sum.expectancy:+.2f} {html.escape(currency)}/ไม้</div>
            </td>
            <td width="2%">&nbsp;</td>
            <td width="49%" style="padding:12px 14px;background:#f8fafc;border:1px solid #e2e8f0;border-radius:8px;vertical-align:top;">
              <div style="font-size:12px;color:#475569;">Max Drawdown</div>
              <div style="margin-top:4px;font-size:18px;font-weight:700;font-family:Consolas,monospace;color:#0f172a;">{readiness['dd_pct']:.2f}%</div>
              <div style="font-size:12px;color:#475569;">{ref_sum.max_drawdown_usd:.2f} {html.escape(currency)}</div>
            </td>
          </tr>
        </table>
      </td>
    </tr>

    <tr>
      <td style="padding:8px 24px;">
        <div style="padding:12px 14px;background:{badge_bg};border:1px solid {badge_bd};border-radius:8px;">
          <div style="font-size:13px;font-weight:700;color:{badge_fg};">เช็กลิสต์ความพร้อมก่อนลงเงินจริง: {html.escape(readiness['verdict_th'])}</div>
          <table role="presentation" cellpadding="0" cellspacing="0" width="100%" style="margin-top:8px;">
            <tr>
              <td style="background:#dbeafe;border-radius:4px;height:8px;overflow:hidden;">
                <table role="presentation" cellpadding="0" cellspacing="0" width="{readiness['progress_pct']}%" style="height:8px;background:{bar_fill_col};border-radius:4px;">
                  <tr><td style="font-size:0;line-height:0;height:8px;">&nbsp;</td></tr>
                </table>
              </td>
              <td width="76" style="padding-left:10px;text-align:right;font-size:12px;font-family:Consolas,monospace;font-weight:700;color:{badge_fg};white-space:nowrap;">{ref_sum.total_trades} / 30 ไม้</td>
            </tr>
          </table>
        </div>
        <table role="presentation" cellpadding="0" cellspacing="0" width="100%" style="margin-top:10px;border-collapse:collapse;">
          {''.join(checklist_rows)}
        </table>
      </td>
    </tr>

    <tr>
      <td style="padding:14px 24px 6px 24px;">
        <h2 style="margin:0 0 8px 0;font-size:15px;color:#0f172a;">สรุปรายวัน</h2>
        <table role="presentation" cellpadding="0" cellspacing="0" width="100%" style="border-collapse:collapse;border:1px solid #e5e7eb;">
          <thead>
            <tr style="background:#f8fafc;">
              <th style="padding:8px 10px;text-align:left;font-size:12px;color:#475569;border-bottom:1px solid #e5e7eb;">วันที่</th>
              <th style="padding:8px 10px;text-align:center;font-size:12px;color:#475569;border-bottom:1px solid #e5e7eb;">ไม้ (W/L)</th>
              <th style="padding:8px 10px;text-align:right;font-size:12px;color:#475569;border-bottom:1px solid #e5e7eb;">Win Rate</th>
              <th style="padding:8px 10px;text-align:right;font-size:12px;color:#475569;border-bottom:1px solid #e5e7eb;">PF</th>
              <th style="padding:8px 10px;text-align:right;font-size:12px;color:#475569;border-bottom:1px solid #e5e7eb;">กำไรสุทธิ</th>
            </tr>
          </thead>
          <tbody>
            {''.join(daily_rows)}
          </tbody>
        </table>
      </td>
    </tr>

    <tr>
      <td style="padding:14px 24px 6px 24px;">
        <h2 style="margin:0 0 8px 0;font-size:15px;color:#0f172a;">สรุปแยกตามคู่เงิน</h2>
        <table role="presentation" cellpadding="0" cellspacing="0" width="100%" style="border-collapse:collapse;border:1px solid #e5e7eb;">
          <thead>
            <tr style="background:#f8fafc;">
              <th style="padding:8px 10px;text-align:left;font-size:12px;color:#475569;border-bottom:1px solid #e5e7eb;">คู่เงิน</th>
              <th style="padding:8px 10px;text-align:center;font-size:12px;color:#475569;border-bottom:1px solid #e5e7eb;">ไม้ (W/L)</th>
              <th style="padding:8px 10px;text-align:right;font-size:12px;color:#475569;border-bottom:1px solid #e5e7eb;">Win Rate</th>
              <th style="padding:8px 10px;text-align:right;font-size:12px;color:#475569;border-bottom:1px solid #e5e7eb;">PF</th>
              <th style="padding:8px 10px;text-align:right;font-size:12px;color:#475569;border-bottom:1px solid #e5e7eb;">กำไรสุทธิ</th>
            </tr>
          </thead>
          <tbody>
            {''.join(sym_rows)}
          </tbody>
        </table>
      </td>
    </tr>

    <tr>
      <td style="padding:14px 24px 6px 24px;">
        <h2 style="margin:0 0 8px 0;font-size:15px;color:#0f172a;">จุดเด่นและข้อสังเกตประจำสัปดาห์</h2>
        <ul style="margin:0;padding-left:18px;">
          {insight_items}
        </ul>
      </td>
    </tr>

    <tr>
      <td style="padding:12px 24px 20px 24px;">
        <h2 style="margin:0 0 8px 0;font-size:15px;color:#0f172a;">ออเดอร์ที่เปิดค้างอยู่ ({len(open_positions)} ไม้)</h2>
        {''.join(open_rows)}
        <p style="margin:14px 0 0 0;font-size:12px;color:#475569;">
          {html.escape(footer_note)}
        </p>
      </td>
    </tr>
  </table>
</body>
</html>
"""
    return subject, body


def render_weekly_email_text(
    account_meta: dict[str, Any],
    open_positions: list[dict[str, Any]],
    bot_trades: list[TradeRecord],
    all_trades: list[TradeRecord],
    *,
    days: int = 7,
    tz_offset_hours: int = 7,
) -> str:
    """Render clean plain-text weekly report for email fallback and console preview."""
    target_trades, scope_label = _select_target_trades(bot_trades, all_trades)
    ref_sum = compute_summary(target_trades)
    balance = float(account_meta.get("balance", 0.0))
    equity = float(account_meta.get("equity", 0.0))
    currency = str(account_meta.get("currency", "USD") or "USD")
    mode = "DEMO" if account_meta.get("is_demo", True) else "LIVE"
    readiness = evaluate_live_readiness(ref_sum, balance)
    daily = group_by_day(target_trades, tz_offset_hours=tz_offset_hours)
    by_sym = group_by_symbol(target_trades)
    by_hr = group_by_hour(target_trades, tz_offset_hours=tz_offset_hours)
    insights = build_weekly_insights(ref_sum, by_sym, by_hr, tz_offset_hours=tz_offset_hours, currency=currency)

    lines = [
        f"AuraQuant MT5 - สรุปผลเทรดรายสัปดาห์ ({_date_window_label(days, tz_offset_hours)})",
        f"บัญชี: {mode} #{account_meta.get('login', '-')} ({scope_label}) | Balance: {balance:,.2f} {currency} | Equity: {equity:,.2f} {currency}",
        "-" * 68,
        f"กำไรสุทธิ: {ref_sum.net_profit:+.2f} {currency} ({readiness['return_pct']:+.2f}%) | ไม้: {ref_sum.total_trades} ({ref_sum.wins}W/{ref_sum.losses}L) | WR: {ref_sum.win_rate_pct:.1f}% | PF: {_fmt_pf(ref_sum)} | Max DD: {readiness['dd_pct']:.2f}%",
        "",
        f"[เช็กลิสต์ก่อนลงเงินจริง] {readiness['verdict_th']}",
    ]
    for chk in readiness["checks"]:
        mark = "OK" if chk["passed"] else "WAIT"
        lines.append(f"  [{mark}] {chk['label']}: {chk['actual']} ({chk['status_text']})")

    lines.append("\n[รายวัน]")
    if not daily:
        lines.append("  - ยังไม่มีออเดอร์ที่ปิด")
    else:
        for d, ds in daily.items():
            lines.append(f"  {_fmt_thai_short_date(d)}: {ds.total_trades} ไม้ ({ds.wins}W/{ds.losses}L) | WR {ds.win_rate_pct:.1f}% | PF {_fmt_pf(ds)} | {ds.net_profit:+.2f} {currency}")

    lines.append("\n[แยกตามคู่เงิน]")
    if not by_sym:
        lines.append("  - ไม่มีข้อมูล")
    else:
        for sym, ss in by_sym.items():
            lines.append(f"  {sym}: {ss.total_trades} ไม้ ({ss.wins}W/{ss.losses}L) | WR {ss.win_rate_pct:.1f}% | PF {_fmt_pf(ss)} | {ss.net_profit:+.2f} {currency}")

    lines.append("\n[จุดเด่นและข้อสังเกต]")
    for note in insights:
        lines.append(f"  * {note}")

    lines.append(f"\n[ออเดอร์ที่เปิดค้างอยู่ ({len(open_positions)} ไม้)]")
    if not open_positions:
        lines.append("  - ไม่มีออเดอร์เปิดค้าง")
    else:
        for p in open_positions:
            lines.append(
                f"  #{p['ticket']} {p['symbol']} {p['direction']} {float(p['volume']):.2f} lot @ {_fmt_price(p.get('price_open', ''))} | P&L {float(p['profit']):+.2f} {currency}"
            )
    return "\n".join(lines) + "\n"


def build_email_message(
    *,
    sender: str,
    recipient: str,
    subject: str,
    text_body: str,
    html_body: str,
    attachment_paths: list[Path] | None = None,
) -> EmailMessage:
    """Create a multipart/alternative MIME message with optional CSV/Markdown attachments."""
    msg = EmailMessage()
    msg["From"] = sender
    msg["To"] = recipient
    msg["Subject"] = subject
    msg.set_content(text_body, subtype="plain", charset="utf-8")
    msg.add_alternative(html_body, subtype="html", charset="utf-8")

    for path in attachment_paths or []:
        if path.exists() and path.is_file():
            data = path.read_bytes()
            maintype, subtype = ("text", "csv") if path.suffix.lower() == ".csv" else ("application", "octet-stream")
            msg.add_attachment(data, maintype=maintype, subtype=subtype, filename=path.name)
    return msg


def load_email_config(config_path: Path | None = None) -> dict[str, Any]:
    """Load SMTP settings from environment variables or local APPDATA JSON file."""
    cfg_file = config_path or default_email_config_path()
    file_data: dict[str, Any] = {}
    if cfg_file.exists():
        try:
            file_data = json.loads(cfg_file.read_text(encoding="utf-8"))
        except json.JSONDecodeError:
            file_data = {}

    host = os.environ.get("AQ_SMTP_HOST") or str(file_data.get("smtp_host", "smtp.gmail.com"))
    port = int(os.environ.get("AQ_SMTP_PORT") or file_data.get("smtp_port", 465))
    user = os.environ.get("AQ_SMTP_USER") or str(file_data.get("smtp_user", ""))
    password = os.environ.get("AQ_SMTP_PASS") or str(file_data.get("smtp_pass", ""))
    recipient = os.environ.get("AQ_EMAIL_TO") or str(file_data.get("recipient", user))

    return {
        "smtp_host": host.strip(),
        "smtp_port": port,
        "smtp_user": user.strip(),
        "smtp_pass": password.strip(),
        "recipient": recipient.strip(),
        "config_path": str(cfg_file),
    }


def save_email_config(
    *,
    smtp_host: str,
    smtp_port: int,
    smtp_user: str,
    smtp_pass: str,
    recipient: str,
    config_path: Path | None = None,
) -> Path:
    cfg_file = config_path or default_email_config_path()
    cfg_file.parent.mkdir(parents=True, exist_ok=True)
    payload = {
        "smtp_host": smtp_host.strip(),
        "smtp_port": int(smtp_port),
        "smtp_user": smtp_user.strip(),
        "smtp_pass": smtp_pass.strip(),
        "recipient": recipient.strip(),
    }
    cfg_file.write_text(json.dumps(payload, indent=2), encoding="utf-8")
    return cfg_file


def send_smtp_email(msg: EmailMessage, cfg: dict[str, Any], timeout: int = 20) -> None:
    """Send an EmailMessage synchronously over SSL (port 465) or STARTTLS (port 587)."""
    user = str(cfg.get("smtp_user", "")).strip()
    password = str(cfg.get("smtp_pass", "")).strip()
    host = str(cfg.get("smtp_host", "smtp.gmail.com")).strip()
    port = int(cfg.get("smtp_port", 465))
    recipient = str(cfg.get("recipient", "")).strip()

    if not user or not password or not recipient:
        raise ValueError("ยังไม่ได้ตั้งค่าอีเมลหรือ App Password (กรุณารัน python mt5_weekly_email.py --setup ก่อน)")

    if port == 465:
        with smtplib.SMTP_SSL(host, port, timeout=timeout) as server:
            server.login(user, password)
            server.send_message(msg)
    else:
        with smtplib.SMTP(host, port, timeout=timeout) as server:
            server.starttls()
            server.login(user, password)
            server.send_message(msg)
