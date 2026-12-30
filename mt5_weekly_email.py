"""Weekly MetaTrader 5 performance summary generator, email sender, and scheduler."""

from __future__ import annotations

import argparse
from datetime import datetime, timedelta, timezone
import getpass
from pathlib import Path
import subprocess
import sys

from mt5_daily_report import REPORTS_DIR, ROOT, _fetch_live_mt5_snapshot
from src.reporting.mt5_report import export_trades_csv
from src.reporting.weekly_email import (
    build_email_message,
    default_email_config_path,
    load_email_config,
    render_weekly_email_html,
    render_weekly_email_text,
    save_email_config,
    send_smtp_email,
)


def _interactive_setup() -> None:
    print("=== ตั้งค่าระบบส่งรายงานรายสัปดาห์ทางอีเมล (AuraQuant MT5) ===")
    print("ข้อมูลรหัสผ่านจะถูกบันทึกไว้เฉพาะในเครื่องคุณ (%APPDATA%\\AuraQuant\\email_config.json)")
    print("หมายเหตุ Gmail: ให้ใช้ App Password 16 หลัก (ไม่ใช่รหัสผ่าน Google ปกติ)\n")

    smtp_user = input("1. อีเมล Gmail ผู้ส่ง (เช่น yourname@gmail.com): ").strip()
    recipient = input(f"2. อีเมลผู้รับรายงาน (กด Enter เพื่อใช้ {smtp_user}): ").strip() or smtp_user
    smtp_pass = getpass.getpass("3. Gmail App Password 16 หลัก (พิมพ์แล้วจะไม่แสดงตัวอักษร): ").strip()
    smtp_host = input("4. SMTP Server (กด Enter ใช้ค่าเริ่มต้น smtp.gmail.com): ").strip() or "smtp.gmail.com"
    port_raw = input("5. SMTP Port (กด Enter ใช้ 465 SSL หรือพิมพ์ 587 STARTTLS): ").strip() or "465"

    saved_path = save_email_config(
        smtp_host=smtp_host,
        smtp_port=int(port_raw),
        smtp_user=smtp_user,
        smtp_pass=smtp_pass,
        recipient=recipient,
    )
    print(f"\nบันทึกการตั้งค่าเรียบร้อย -> {saved_path}")
    print("ลองทดสอบส่งทันทีได้ด้วยคำสั่ง: .\\.venv\\Scripts\\python.exe mt5_weekly_email.py --send")


def _install_weekly_schedule(day: str, time_hhmm: str) -> None:
    py_exe = ROOT / ".venv" / "Scripts" / "python.exe"
    if not py_exe.exists():
        py_exe = Path(sys.executable)
    script_path = ROOT / "mt5_weekly_email.py"
    task_cmd = f'"{py_exe}" "{script_path}" --send --days 7'
    cmd = [
        "schtasks",
        "/Create",
        "/TN",
        "AuraQuant_Weekly_Email",
        "/TR",
        task_cmd,
        "/SC",
        "WEEKLY",
        "/D",
        day.upper(),
        "/ST",
        time_hhmm,
        "/F",
    ]
    res = subprocess.run(cmd, capture_output=True, text=True, check=False)
    if res.returncode != 0:
        raise RuntimeError(res.stderr.strip() or res.stdout.strip() or "สร้าง Windows Task ไม่สำเร็จ")
    print(f"ตั้งเวลาอัตโนมัติสำเร็จ: AuraQuant_Weekly_Email (ทุกวัน {day.upper()} เวลา {time_hhmm})")


def main() -> None:
    if hasattr(sys.stdout, "reconfigure"):
        sys.stdout.reconfigure(encoding="utf-8", errors="replace")

    parser = argparse.ArgumentParser(description="AuraQuant MT5 Weekly Performance Emailer")
    parser.add_argument("--days", type=int, default=7, help="Lookback days (default: 7)")
    parser.add_argument("--magic", type=int, default=202605, help="EA Magic Number (default: 202605)")
    parser.add_argument("--tz-offset", type=int, default=7, help="Local timezone offset in hours (default: 7)")
    parser.add_argument("--setup", action="store_true", help="Run interactive SMTP setup wizard")
    parser.add_argument("--send", action="store_true", help="Send the weekly HTML + CSV report via email")
    parser.add_argument("--preview", action="store_true", help="Generate and print local HTML/TXT preview")
    parser.add_argument("--install-schedule", action="store_true", help="Install Windows weekly Task Scheduler job")
    parser.add_argument("--day", default="SAT", help="Day of week for scheduler (MON..SUN, default: SAT)")
    parser.add_argument("--time", default="09:00", help="Time HH:MM for scheduler (default: 09:00)")
    args = parser.parse_args()

    if args.setup:
        _interactive_setup()
        return

    if args.install_schedule:
        _install_weekly_schedule(args.day, args.time)
        return

    account_meta, open_positions, bot_trades, all_trades = _fetch_live_mt5_snapshot(args.days, args.magic)
    subject, html_body = render_weekly_email_html(
        account_meta,
        open_positions,
        bot_trades,
        all_trades,
        days=args.days,
        tz_offset_hours=args.tz_offset,
    )
    text_body = render_weekly_email_text(
        account_meta,
        open_positions,
        bot_trades,
        all_trades,
        days=args.days,
        tz_offset_hours=args.tz_offset,
    )

    local_today = datetime.now(timezone(timedelta(hours=args.tz_offset))).strftime("%Y-%m-%d")
    REPORTS_DIR.mkdir(parents=True, exist_ok=True)
    html_path = REPORTS_DIR / f"mt5_weekly_report_{local_today}.html"
    txt_path = REPORTS_DIR / f"mt5_weekly_report_{local_today}.txt"
    csv_path = REPORTS_DIR / f"mt5_weekly_trades_{local_today}.csv"

    html_path.write_text(html_body, encoding="utf-8")
    txt_path.write_text(text_body, encoding="utf-8")
    export_trades_csv(bot_trades if bot_trades else all_trades, csv_path, tz_offset_hours=args.tz_offset)

    print(text_body)
    print(f"Saved HTML : {html_path}")
    print(f"Saved Text : {txt_path}")
    print(f"Saved CSV  : {csv_path}")

    if args.send:
        cfg = load_email_config(default_email_config_path())
        msg = build_email_message(
            sender=cfg["smtp_user"] or "noreply@localhost",
            recipient=cfg["recipient"],
            subject=subject,
            text_body=text_body,
            html_body=html_body,
            attachment_paths=[csv_path],
        )
        send_smtp_email(msg, cfg)
        print(f"ส่งอีเมลสำเร็จถึง: {cfg['recipient']} ({subject})")


if __name__ == "__main__":
    main()
