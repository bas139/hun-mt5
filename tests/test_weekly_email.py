"""Tests for AuraQuant weekly MT5 readiness evaluation and HTML/MIME email builders."""

from __future__ import annotations

from datetime import datetime, timezone
from pathlib import Path

from src.reporting.mt5_report import TradeRecord, compute_summary
from src.reporting.weekly_email import (
    build_email_message,
    evaluate_live_readiness,
    render_weekly_email_html,
    render_weekly_email_text,
)


def _sample_trades(count: int = 32, *, all_win: bool = False) -> list[TradeRecord]:
    base_ts = int(datetime(2026, 12, 10, 12, 0, tzinfo=timezone.utc).timestamp())
    trades: list[TradeRecord] = []
    for idx in range(count):
        win = True if all_win else (idx % 5 != 0)  # 80% win rate
        pnl = 18.0 if win else -11.0
        trades.append(
            TradeRecord(
                ticket=1000 + idx,
                symbol="EURUSDm" if idx % 2 == 0 else "USDJPYm",
                direction="BUY" if idx % 3 == 0 else "SELL",
                volume=0.01,
                close_time_ts=base_ts + idx * 3600,
                net_profit=pnl,
                comment="AQ5:Double Top:T1",
                magic=202605,
            )
        )
    return trades


def test_evaluate_live_readiness_passes_and_fails() -> None:
    good_trades = _sample_trades(32)
    good_sum = compute_summary(good_trades)
    ready = evaluate_live_readiness(good_sum, balance=1500.0)
    assert ready["ready"] is True
    assert ready["passed_count"] == 4
    assert ready["progress_pct"] == 100
    assert ready["dd_pct"] <= 8.0

    # 10+ trades (<30) can pass WR/PF/DD (3/4), while <10 trades stays 0/4 so 1 lucky trade never misleads
    mid_trades = _sample_trades(15)
    mid_sum = compute_summary(mid_trades)
    mid_ready = evaluate_live_readiness(mid_sum, balance=1500.0)
    assert mid_ready["ready"] is False
    assert mid_ready["passed_count"] == 3

    tiny_trades = _sample_trades(5)
    tiny_sum = compute_summary(tiny_trades)
    not_ready = evaluate_live_readiness(tiny_sum, balance=1500.0)
    assert not_ready["ready"] is False
    assert not_ready["sample_ok"] is False
    assert not_ready["passed_count"] == 0


def test_render_weekly_email_html_text_and_mime_attachment(tmp_path: Path) -> None:
    trades = _sample_trades(10)
    account_meta = {
        "login": 416746644,
        "balance": 1500.0,
        "equity": 1542.5,
        "floating_profit": 2.5,
        "currency": "USD",
        "is_demo": True,
    }
    open_positions = [
        {
            "ticket": 9999,
            "symbol": "EURUSDm",
            "direction": "SELL",
            "volume": 0.01,
            "price_open": 161.81199999999998,
            "sl": 1.07614,
            "tp": 1.07480,
            "profit": 1.20,
            "comment": "AQ5:<DoubleTop>",
        }
    ]

    subject, html_body = render_weekly_email_html(account_meta, open_positions, trades, trades, days=7)
    text_body = render_weekly_email_text(account_meta, open_positions, trades, trades, days=7)

    assert subject.startswith("AuraQuant: +")
    assert "416746644" in html_body
    assert 'width="49%"' in html_body  # 2x2 flush-aligned KPI grid
    assert "#64748b" not in html_body  # Replaced low-contrast gray with #475569
    assert "#475569" in html_body
    assert "white-space:nowrap" in html_body
    assert "10 ธ.ค." in html_body
    assert "mso-hide:all" in html_body
    assert "ไม้ดีสุด:" in html_body
    assert "Demo นี้เทียบสัดส่วน 1:1" in html_body
    assert "&lt;DoubleTop&gt;" in html_body  # HTML escaped cleanly
    assert "161.812" in html_body
    assert "161.81199999999998" not in html_body
    assert "161.812" in text_body
    assert "161.81199999999998" not in text_body
    assert "EURUSDm" in text_body
    assert "เช็กลิสต์" in text_body

    # All-win sample should render infinity symbol instead of 99.99, and single hour must not repeat worst hour
    single_trade = _sample_trades(1, all_win=True)
    _, win_html = render_weekly_email_html(
        {"login": 443101362, "balance": 1500.0, "equity": 1518.0, "currency": "USC", "is_demo": False},
        [],
        single_trade,
        single_trade,
        days=7,
    )
    assert "99.99" not in win_html
    assert "&#8734;" in win_html or "∞" in win_html
    assert "100 USC = 1 USD" in win_html
    single_txt = render_weekly_email_text(account_meta, [], single_trade, single_trade, days=7)
    assert "อ่อนสุด:" not in single_txt

    csv_file = tmp_path / "weekly.csv"
    csv_file.write_text("ticket,symbol\n1,EURUSDm\n", encoding="utf-8")
    msg = build_email_message(
        sender="bot@example.com",
        recipient="user@example.com",
        subject=subject,
        text_body=text_body,
        html_body=html_body,
        attachment_paths=[csv_file],
    )
    raw = msg.as_string()
    assert "text/html" in raw
    assert 'filename="weekly.csv"' in raw

    # Empty trades should still render cleanly without ZeroDivisionError
    empty_subj, empty_html = render_weekly_email_html(account_meta, [], [], [], days=7)
    assert "0%" in empty_subj
    assert "ยังไม่มีออเดอร์ที่ปิด" in empty_html
