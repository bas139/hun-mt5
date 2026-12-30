"""CLI tool to print and export daily MetaTrader 5 profit & win rate reports."""

from __future__ import annotations

import argparse
from datetime import datetime, timedelta, timezone
from pathlib import Path
import sys

from src.reporting.mt5_report import (
    TradeRecord,
    export_trades_csv,
    render_console_report,
    render_markdown_report,
)

ROOT = Path(__file__).resolve().parent
REPORTS_DIR = ROOT / "reports"


def _fetch_live_mt5_snapshot(
    days: int, magic: int
) -> tuple[dict[str, object], list[dict[str, object]], list[TradeRecord], list[TradeRecord]]:
    import MetaTrader5 as mt5

    if not mt5.initialize():
        raise RuntimeError(f"ไม่สามารถเชื่อมต่อ MetaTrader 5 ได้: {mt5.last_error()}")

    try:
        acc = mt5.account_info()
        if acc is None:
            raise RuntimeError("ไม่พบข้อมูลบัญชี MetaTrader 5")

        account_meta = {
            "login": int(acc.login),
            "balance": float(acc.balance),
            "equity": float(acc.equity),
            "floating_profit": float(acc.profit),
            "currency": str(getattr(acc, "currency", "USD") or "USD"),
            "is_demo": int(acc.trade_mode) != int(mt5.ACCOUNT_TRADE_MODE_REAL),
        }

        raw_pos = mt5.positions_get() or []
        open_positions = [
            {
                "ticket": int(p.ticket),
                "symbol": str(p.symbol),
                "direction": "BUY" if int(p.type) == int(mt5.POSITION_TYPE_BUY) else "SELL",
                "volume": float(p.volume),
                "price_open": float(p.price_open),
                "sl": float(p.sl),
                "tp": float(p.tp),
                "profit": float(p.profit),
                "comment": str(p.comment),
            }
            for p in raw_pos
        ]

        now_utc = datetime.now(timezone.utc)
        dt_from = now_utc - timedelta(days=max(1, days))
        dt_to = now_utc + timedelta(hours=12)
        deals = mt5.history_deals_get(dt_from, dt_to) or []

        exit_entries = {int(mt5.DEAL_ENTRY_OUT), int(mt5.DEAL_ENTRY_INOUT)}
        trade_types = {int(mt5.DEAL_TYPE_BUY), int(mt5.DEAL_TYPE_SELL)}

        all_trades: list[TradeRecord] = []
        for d in deals:
            if int(d.entry) not in exit_entries or int(d.type) not in trade_types:
                continue
            net_pnl = (
                float(d.profit)
                + float(d.swap)
                + float(d.commission)
                + float(getattr(d, "fee", 0.0))
            )
            orig_dir = "SELL" if int(d.type) == int(mt5.DEAL_TYPE_BUY) else "BUY"
            all_trades.append(
                TradeRecord(
                    ticket=int(d.ticket),
                    symbol=str(d.symbol),
                    direction=orig_dir,
                    volume=float(d.volume),
                    close_time_ts=int(d.time),
                    net_profit=net_pnl,
                    comment=str(d.comment),
                    magic=int(d.magic),
                )
            )

        bot_trades = [t for t in all_trades if t.magic == magic]
        return account_meta, open_positions, bot_trades, all_trades
    finally:
        mt5.shutdown()


def main() -> None:
    if hasattr(sys.stdout, "reconfigure"):
        sys.stdout.reconfigure(encoding="utf-8", errors="replace")

    parser = argparse.ArgumentParser(description="AuraQuant MT5 Daily Profit & Win Rate Report")
    parser.add_argument("--days", type=int, default=7, help="Lookback window in days (default: 7)")
    parser.add_argument("--magic", type=int, default=202605, help="EA Magic Number (default: 202605)")
    parser.add_argument("--tz-offset", type=int, default=7, help="Local timezone offset in hours (default: 7)")
    parser.add_argument("--no-save", action="store_true", help="Print console report only without saving files")
    args = parser.parse_args()

    account_meta, open_positions, bot_trades, all_trades = _fetch_live_mt5_snapshot(args.days, args.magic)

    console_txt = render_console_report(
        account_meta,
        open_positions,
        bot_trades,
        all_trades,
        days=args.days,
        tz_offset_hours=args.tz_offset,
    )
    print(console_txt)

    if not args.no_save:
        local_today = datetime.now(timezone(timedelta(hours=args.tz_offset))).strftime("%Y-%m-%d")
        REPORTS_DIR.mkdir(parents=True, exist_ok=True)
        md_path = REPORTS_DIR / f"mt5_report_{local_today}.md"
        csv_path = REPORTS_DIR / f"mt5_trades_{local_today}.csv"

        md_txt = render_markdown_report(
            account_meta,
            open_positions,
            bot_trades,
            all_trades,
            days=args.days,
            tz_offset_hours=args.tz_offset,
        )
        md_path.write_text(md_txt, encoding="utf-8")
        export_trades_csv(all_trades, csv_path, tz_offset_hours=args.tz_offset)
        print(f"\nSaved Markdown: {md_path}")
        print(f"Saved CSV     : {csv_path}")


if __name__ == "__main__":
    main()
