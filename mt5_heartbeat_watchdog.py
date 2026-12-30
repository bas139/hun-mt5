"""External Heartbeat Watchdog for AuraQuant MT5 EA (v5.16+).

Monitors MT5 Common\\Files\\aq_hb_*.txt timestamps written every 60 seconds by
AuraQuant_Reliability.mqh and checks that terminal64.exe is alive. Alerts via
console, optional SMTP email (reusing AuraQuant email_config.json), or webhook
if any chart heartbeat goes stale beyond --stale-sec (default 240s = 4 min).
"""

from __future__ import annotations

import argparse
from dataclasses import dataclass, field
from datetime import datetime, timezone
from email.message import EmailMessage
import json
from pathlib import Path
import subprocess
import sys
import time
from typing import Any
from urllib import request as urllib_request

from src.reporting.weekly_email import load_email_config, send_smtp_email

DEFAULT_COMMON_FILES = Path(r"C:\Users\Admin\AppData\Roaming\MetaQuotes\Terminal\Common\Files")


@dataclass(frozen=True)
class HeartbeatEntry:
    file_name: str
    login: str
    symbol: str
    timeframe: str
    version: str
    equity: float
    open_pos: int
    algo_ok: bool
    ts_utc: int
    age_sec: float
    is_stale: bool


@dataclass(frozen=True)
class WatchdogReport:
    checked_at_utc: str
    mt5_running: bool
    stale_sec: int
    entries: list[HeartbeatEntry] = field(default_factory=list)
    stale_entries: list[HeartbeatEntry] = field(default_factory=list)
    algo_disabled: list[HeartbeatEntry] = field(default_factory=list)
    issues: list[str] = field(default_factory=list)

    @property
    def status(self) -> str:
        if not self.mt5_running or self.stale_entries or not self.entries:
            return "ALERT"
        if self.algo_disabled:
            return "WARN"
        return "OK"


def is_mt5_process_running() -> bool:
    """Return True if MetaTrader 5 (terminal64.exe or terminal.exe) is running."""
    try:
        out = subprocess.check_output(
            ["tasklist", "/FI", "IMAGENAME eq terminal64.exe", "/NH"],
            text=True,
            stderr=subprocess.DEVNULL,
            timeout=5,
        )
        if "terminal64.exe" in out.lower():
            return True
        out32 = subprocess.check_output(
            ["tasklist", "/FI", "IMAGENAME eq terminal.exe", "/NH"],
            text=True,
            stderr=subprocess.DEVNULL,
            timeout=5,
        )
        return "terminal.exe" in out32.lower()
    except Exception:
        return False


def parse_heartbeat_file(path: Path, now_ts: float, stale_sec: int) -> HeartbeatEntry | None:
    """Parse key=value heartbeat file written by AQ_WriteHeartbeat()."""
    try:
        text = path.read_text(encoding="utf-8", errors="replace")
    except OSError:
        return None

    kv: dict[str, str] = {}
    for line in text.splitlines():
        if "=" not in line:
            continue
        k, v = line.split("=", 1)
        kv[k.strip()] = v.strip()

    ts_utc = int(float(kv.get("ts_utc", "0") or 0))
    if ts_utc <= 0:
        try:
            ts_utc = int(path.stat().st_mtime)
        except OSError:
            return None

    age = max(0.0, float(now_ts) - float(ts_utc))
    return HeartbeatEntry(
        file_name=path.name,
        login=kv.get("login", ""),
        symbol=kv.get("sym", path.stem),
        timeframe=kv.get("tf", ""),
        version=kv.get("version", ""),
        equity=float(kv.get("equity", "0") or 0.0),
        open_pos=int(float(kv.get("open_pos", "0") or 0)),
        algo_ok=kv.get("algo_ok", "1") == "1",
        ts_utc=ts_utc,
        age_sec=round(age, 1),
        is_stale=age > float(stale_sec),
    )


def check_heartbeats(
    hb_dir: Path,
    *,
    now_ts: float | None = None,
    stale_sec: int = 240,
    mt5_running: bool | None = None,
) -> WatchdogReport:
    """Inspect all aq_hb_*.txt files and terminal liveness."""
    now_val = time.time() if now_ts is None else float(now_ts)
    checked_iso = datetime.fromtimestamp(now_val, tz=timezone.utc).strftime("%Y-%m-%d %H:%M:%S UTC")
    running = is_mt5_process_running() if mt5_running is None else bool(mt5_running)

    entries: list[HeartbeatEntry] = []
    if hb_dir.exists():
        for path in sorted(hb_dir.glob("aq_hb_*.txt")):
            parsed = parse_heartbeat_file(path, now_val, stale_sec)
            if parsed is not None:
                entries.append(parsed)

    stale_entries = [e for e in entries if e.is_stale]
    algo_disabled = [e for e in entries if not e.algo_ok]
    issues: list[str] = []

    if not running:
        issues.append("MT5 terminal64.exe ไม่ได้ทำงานอยู่ (อาจแครชหรือถูกปิด)")
    if not entries:
        issues.append(f"ยังไม่พบไฟล์ Heartbeat (aq_hb_*.txt) ใน {hb_dir} — รอเปิด/รีสตาร์ท MT5 ด้วย AuraQuant v5.16")
    for e in stale_entries:
        issues.append(
            f"Heartbeat ค้าง: {e.symbol} {e.timeframe} (#{e.login} v{e.version}) ไม่อัปเดตมาแล้ว {e.age_sec:.0f}s (> {stale_sec}s)"
        )
    for e in algo_disabled:
        issues.append(f"Algo Trading ปิดอยู่บน {e.symbol} {e.timeframe} (#{e.login})")

    return WatchdogReport(
        checked_at_utc=checked_iso,
        mt5_running=running,
        stale_sec=stale_sec,
        entries=entries,
        stale_entries=stale_entries,
        algo_disabled=algo_disabled,
        issues=issues,
    )


def format_watchdog_report(report: WatchdogReport) -> str:
    lines = [
        f"[AuraQuant Watchdog] {report.status} @ {report.checked_at_utc} | MT5={'RUNNING' if report.mt5_running else 'STOPPED'} | Charts={len(report.entries)}",
    ]
    for e in report.entries:
        flag = "STALE!" if e.is_stale else ("ALGO_OFF" if not e.algo_ok else "OK")
        lines.append(
            f"  - {e.symbol} {e.timeframe} (#{e.login} v{e.version}) | age={e.age_sec:.0f}s | Eq={e.equity:.2f} | Pos={e.open_pos} | {flag}"
        )
    if report.issues:
        lines.append("Issues:")
        for msg in report.issues:
            lines.append(f"  ! {msg}")
    return "\n".join(lines)


def send_watchdog_alerts(
    report: WatchdogReport,
    *,
    notify_email: bool = False,
    webhook_url: str = "",
) -> list[str]:
    """Dispatch alert notifications to configured channels."""
    body = format_watchdog_report(report)
    sent: list[str] = []

    if notify_email:
        cfg = load_email_config()
        if cfg.get("smtp_user") and cfg.get("smtp_pass") and cfg.get("recipient"):
            msg = EmailMessage()
            msg["Subject"] = f"[AuraQuant ALERT] MT5 Heartbeat {report.status}"
            msg["From"] = cfg["smtp_user"]
            msg["To"] = cfg["recipient"]
            msg.set_content(body)
            send_smtp_email(msg, cfg)
            sent.append(f"email:{cfg['recipient']}")

    if webhook_url.strip():
        payload = json.dumps({"text": body, "content": body}).encode("utf-8")
        req = urllib_request.Request(
            webhook_url.strip(),
            data=payload,
            headers={"Content-Type": "application/json"},
            method="POST",
        )
        with urllib_request.urlopen(req, timeout=10):
            pass
        sent.append("webhook")

    return sent


def main() -> int:
    parser = argparse.ArgumentParser(description="AuraQuant MT5 Heartbeat Watchdog")
    parser.add_argument("--hb-dir", type=Path, default=DEFAULT_COMMON_FILES, help="MT5 Common\\Files directory")
    parser.add_argument("--stale-sec", type=int, default=240, help="Stale threshold in seconds (default 240 = 4 min)")
    parser.add_argument("--once", action="store_true", help="Run a single check and exit")
    parser.add_argument("--daemon", action="store_true", help="Poll continuously in background")
    parser.add_argument("--interval", type=int, default=60, help="Polling interval in seconds (daemon mode)")
    parser.add_argument("--notify-email", action="store_true", help="Send SMTP email alert on ALERT/WARN")
    parser.add_argument("--webhook-url", type=str, default="", help="Optional webhook URL for mobile alert")
    parser.add_argument("--cooldown-min", type=int, default=15, help="Minimum minutes between repeated alerts")
    args = parser.parse_args()

    def _run_once() -> WatchdogReport:
        rep = check_heartbeats(args.hb_dir, stale_sec=args.stale_sec)
        print(format_watchdog_report(rep), flush=True)
        return rep

    if not args.daemon or args.once:
        rep = _run_once()
        if rep.status == "ALERT":
            try:
                send_watchdog_alerts(rep, notify_email=args.notify_email, webhook_url=args.webhook_url)
            except Exception as exc:
                print(f"[Watchdog] Alert delivery failed: {exc}", file=sys.stderr)
            return 2
        if rep.status == "WARN":
            return 1
        return 0

    last_alert_ts = 0.0
    cooldown_sec = max(60, args.cooldown_min * 60)
    print(f"Starting AuraQuant Heartbeat Watchdog (interval={args.interval}s, stale={args.stale_sec}s)...", flush=True)
    while True:
        rep = _run_once()
        now_s = time.time()
        if rep.status in ("ALERT", "WARN") and (now_s - last_alert_ts) >= cooldown_sec:
            try:
                channels = send_watchdog_alerts(rep, notify_email=args.notify_email, webhook_url=args.webhook_url)
                if channels:
                    print(f"[Watchdog] Dispatched alerts via {', '.join(channels)}", flush=True)
                last_alert_ts = now_s
            except Exception as exc:
                print(f"[Watchdog] Alert delivery error: {exc}", file=sys.stderr)
        time.sleep(max(10, args.interval))


if __name__ == "__main__":
    raise SystemExit(main())
