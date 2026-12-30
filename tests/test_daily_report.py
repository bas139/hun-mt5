"""Tests for MT5 daily profit, win rate, profit factor, and CSV/Markdown report generation."""

from __future__ import annotations

from src.reporting.mt5_report import (
    TradeRecord,
    compute_summary,
    export_trades_csv,
    group_by_day,
    group_by_hour,
    group_by_symbol,
    render_console_report,
    render_markdown_report,
)


def _sample_trades() -> list[TradeRecord]:
    # Timestamps in UTC on 2026-12-13 and 2026-12-14 (shifted +7h for Bangkok local day)
    return [
        TradeRecord(1, "XAUUSD", "BUY", 0.20, 1797160000, 120.50, "AQ4:Double Bot", 202605),
        TradeRecord(2, "EURUSD", "SELL", 0.50, 1797163600, -40.00, "AQ4:Double Top", 202605),
        TradeRecord(3, "XAUUSD", "BUY", 0.25, 1797250000, 80.00, "AQ4:Sweep", 202605),
        TradeRecord(4, "GBPUSD", "BUY", 0.30, 1797253600, 0.00, "AQ4:BE", 202605),
    ]


def test_compute_summary_mixed_all_wins_and_empty():
    empty = compute_summary([])
    assert empty.total_trades == 0
    assert empty.win_rate_pct == 0.0
    assert empty.profit_factor == 0.0

    mixed = compute_summary(_sample_trades())
    assert mixed.total_trades == 4
    assert mixed.wins == 2
    assert mixed.losses == 1
    assert mixed.breakevens == 1
    assert mixed.win_rate_pct == 50.0
    assert mixed.net_profit == 160.50
    assert mixed.gross_profit == 200.50
    assert mixed.gross_loss == -40.00
    assert mixed.profit_factor == 5.01
    assert mixed.max_drawdown_usd == 40.00
    assert mixed.best_trade == 120.50
    assert mixed.worst_trade == -40.00

    all_wins = compute_summary([t for t in _sample_trades() if t.net_profit > 0])
    assert all_wins.win_rate_pct == 100.0
    assert all_wins.profit_factor == 99.99


def test_grouping_and_report_exports(tmp_path):
    trades = _sample_trades()
    daily = group_by_day(trades, tz_offset_hours=7)
    by_sym = group_by_symbol(trades)
    by_hr = group_by_hour(trades, tz_offset_hours=7)

    assert len(daily) == 2
    assert list(by_sym.keys())[0] == "XAUUSD"
    assert by_sym["XAUUSD"].net_profit == 200.50
    assert len(by_hr) >= 2

    meta = {"login": 117108573, "balance": 100013.05, "equity": 100173.55, "floating_profit": 0.0, "is_demo": True}
    console = render_console_report(meta, [], trades, trades, days=7, tz_offset_hours=7)
    md = render_markdown_report(meta, [], trades, trades, days=7, tz_offset_hours=7)

    assert "117108573" in console
    assert "Win Rate" not in console or "WR:" in console
    assert "XAUUSD" in console
    assert "# AuraQuant MT5 Daily Performance Report" in md
    assert "| XAUUSD |" in md

    csv_path = tmp_path / "trades.csv"
    export_trades_csv(trades, csv_path, tz_offset_hours=7)
    csv_text = csv_path.read_text(encoding="utf-8")
    assert "ticket,close_time_local,symbol,direction,volume,net_profit,magic,comment" in csv_text
    assert "XAUUSD" in csv_text
