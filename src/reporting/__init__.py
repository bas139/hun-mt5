"""MT5 trade performance aggregation and reporting package."""

from src.reporting.mt5_report import (
    PerformanceSummary,
    TradeRecord,
    compute_summary,
    export_trades_csv,
    group_by_day,
    group_by_hour,
    group_by_symbol,
    render_console_report,
    render_markdown_report,
)

__all__ = [
    "PerformanceSummary",
    "TradeRecord",
    "compute_summary",
    "export_trades_csv",
    "group_by_day",
    "group_by_hour",
    "group_by_symbol",
    "render_console_report",
    "render_markdown_report",
]
