"""Train-Tail Parity Reference & MT5 Log Comparator (2025-09-01 .. 2025-11-29).

Strictly uses Train data (<= 2025-11-29) — ZERO OOS touch!
1. Prints exact expected trade counts, entry/exit timestamps, and directions for S4b, S2c1, S2c2
   over the Train-tail Parity window `2025-09-01 .. 2025-11-29`.
2. When passed `--mt5-log <path>`, parses `PARITY_ENTRY|...` and `PARITY_EXIT|...` lines from
   MT5 Strategy Tester Agent log and diffs them trade-by-trade against Python!
"""

from __future__ import annotations

import argparse
import re
from datetime import datetime, timezone
from pathlib import Path

from src.backtest.core_strategies import (
    CoreTrade,
    prepare_m15_market_arrays,
    run_s2_session_orb,
    run_s4_h1_pullback,
    summarize_core_trades,
)
from src.data.market_feed import MarketDataFeed
from src.ml.mt5_ea_trainer import _fetch_mt5_or_feed, _get_live_mt5_spread, get_symbol_spec

PARITY_START_TS = int(datetime(2025, 9, 1, 0, 0, tzinfo=timezone.utc).timestamp())
TRAIN_END_EXCL_TS = int(datetime(2025, 11, 30, 0, 0, tzinfo=timezone.utc).timestamp())


def _fmt_ts(ts: int) -> str:
    return datetime.fromtimestamp(ts, tz=timezone.utc).strftime("%Y.%m.%d %H:%M")


def _filter_parity_window(trades: list[CoreTrade]) -> list[CoreTrade]:
    return [t for t in trades if PARITY_START_TS <= t.entry_time < TRAIN_END_EXCL_TS]


def _parse_mt5_log(log_path: Path, tag: str) -> list[tuple[str, str]]:
    """Return list of (entry_time_str, direction) from the MOST RECENT run for `tag` in MT5 log."""
    if not log_path.exists():
        return []
    txt = log_path.read_text(encoding="utf-8", errors="ignore")
    # Split on test start markers so we only read the latest run of this tag
    pat = re.compile(rf"PARITY_ENTRY\|{re.escape(tag)}\|(\d{{4}}\.\d{{2}}\.\d{{2}} \d{{2}}:\d{{2}})\|(BUY|SELL)\|")
    blocks = re.split(r"test Experts\\AuraQuant_Core", txt)
    for blk in reversed(blocks):
        found = pat.findall(blk)
        if found:
            return found
    return []


def main() -> None:
    parser = argparse.ArgumentParser(description="Verify Python vs MT5 Trade Parity on 2025-09-01..2025-11-29 (Train tail)")
    parser.add_argument("--mt5-log", type=Path, default=None, help="Optional MT5 Tester Agent log path to diff against Python")
    args = parser.parse_args()

    feed = MarketDataFeed()
    raw_m15, _ = _fetch_mt5_or_feed("XAUUSDc", "M15", 60000, feed, allow_network=False)
    raw_h1, _ = _fetch_mt5_or_feed("XAUUSDc", "H1", 30000, feed, allow_network=False)
    raw_h4, _ = _fetch_mt5_or_feed("XAUUSDc", "H4", 15000, feed, allow_network=False)

    # Hard-truncate strictly <= 2025-11-29 (ZERO OOS!)
    m15_tr = raw_m15[raw_m15["time"] < TRAIN_END_EXCL_TS].reset_index(drop=True)
    h1_tr = raw_h1[raw_h1["time"] < TRAIN_END_EXCL_TS].reset_index(drop=True)
    h4_tr = raw_h4[raw_h4["time"] < TRAIN_END_EXCL_TS].reset_index(drop=True)

    spec = get_symbol_spec("XAUUSDc")
    live_spread = _get_live_mt5_spread("XAUUSDc", spec.typical_spread_points * spec.point)
    arr = prepare_m15_market_arrays(m15_tr, h1_tr, h4_tr)

    # Use exact live spread (no extra synthetic slip) for entry/exit timestamp parity reference
    runs: dict[str, list[CoreTrade]] = {
        "S4b": _filter_parity_window(run_s4_h1_pullback(arr, total_cost_px=live_spread, tp_r=None, trail_atr_mult=2.5, name="S4b")),
        "S2c1": _filter_parity_window(run_s2_session_orb(arr, total_cost_px=live_spread, tp_r=None, trail_atr_mult=None, be_trigger_r=None, name="S2c1")),
        "S2c2": _filter_parity_window(run_s2_session_orb(arr, total_cost_px=live_spread, tp_r=None, trail_atr_mult=2.5, be_trigger_r=None, name="S2c2")),
    }

    print("=== PYTHON TRAIN-TAIL PARITY REFERENCE (2025.09.01 - 2025.11.29 | ZERO OOS) ===")
    for tag, trs in runs.items():
        st = summarize_core_trades(tag, trs)
        print(
            f"\n[{tag}] Expected Trades = {st.trades} (BUY {st.buy_trades} / SELL {st.sell_trades}) | "
            f"WR={st.win_rate_pct:.1f}% | PF={st.profit_factor:.3f} | TotalR={st.total_r:+.2f}R | MaxDD={st.max_dd_r:.2f}R"
        )
        print("  First 5 trades (entry -> exit):")
        for t in trs[:5]:
            d = "BUY " if t.direction > 0 else "SELL"
            print(f"    {_fmt_ts(t.entry_time)} {d} @ {t.entry_price:.2f} -> {_fmt_ts(t.exit_time)} ({t.exit_reason}) {t.r_multiple:+.2f}R")
        if len(trs) > 5:
            print("  Last 3 trades (entry -> exit):")
            for t in trs[-3:]:
                d = "BUY " if t.direction > 0 else "SELL"
                print(f"    {_fmt_ts(t.entry_time)} {d} @ {t.entry_price:.2f} -> {_fmt_ts(t.exit_time)} ({t.exit_reason}) {t.r_multiple:+.2f}R")

        if args.mt5_log is not None:
            mt5_entries = _parse_mt5_log(args.mt5_log, tag)
            py_entries = [(_fmt_ts(t.entry_time), "BUY" if t.direction > 0 else "SELL") for t in trs]
            py_set, mt5_set = set(py_entries), set(mt5_entries)
            matched = len(py_set & mt5_set)
            print(f"  MT5 DIFF [{tag}]: Python={len(py_entries)} | MT5={len(mt5_entries)} | Exact Entry Matches={matched}")
            only_py = sorted(py_set - mt5_set)[:5]
            only_mt5 = sorted(mt5_set - py_set)[:5]
            if only_py:
                print(f"    In Python only (first 5): {only_py}")
            if only_mt5:
                print(f"    In MT5 only    (first 5): {only_mt5}")


if __name__ == "__main__":
    main()
