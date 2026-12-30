"""A/B Filter Evaluation for S2c2 (NO changes to Production EA!):
1. High-Impact USD News Filter (+-30m / +-60m around entry) on Train (<=2025-11-29) & OOS (2025-12..2026-12) separately.
2. Max Spread Filter on REAL Exness XAUUSDc Bid/Ask ticks (from packed `Common/Files/aq_ticks/XAUUSDc_*.bin`).
"""

from __future__ import annotations

import argparse
from datetime import datetime, timezone
from pathlib import Path

import numpy as np
import pandas as pd

from src.backtest.core_strategies import (
    CoreTrade,
    prepare_m15_market_arrays,
    run_s2_session_orb,
    summarize_core_trades,
)
from src.data.market_feed import MarketDataFeed
from src.ml.mt5_ea_trainer import _fetch_mt5_or_feed

COMMON_FILES = Path(r"C:\Users\Admin\AppData\Roaming\MetaQuotes\Terminal\Common\Files")
NEWS_CSV_DEFAULT = COMMON_FILES / "aq_usd_high_news_2024_2026.csv"
TICKS_DIR_DEFAULT = COMMON_FILES / "aq_ticks"

TRAIN_END_EXCL_TS = int(datetime(2025, 11, 30, 0, 0, tzinfo=timezone.utc).timestamp())
OOS_START_TS = int(datetime(2025, 12, 1, 0, 0, tzinfo=timezone.utc).timestamp())
OOS_END_EXCL_TS = int(datetime(2026, 12, 30, 0, 0, tzinfo=timezone.utc).timestamp())

TICK_DTYPE = np.dtype([("time_msc", "<i8"), ("bid", "<f8"), ("ask", "<f8")])


def _lookup_real_entry_spreads(trades: list[CoreTrade], ticks_dir: Path) -> dict[int, tuple[float, float, float]]:
    """For each trade entry_time (UTC sec), read exact Bid/Ask spread from Exness real-tick .bin files.

    Returns map: entry_time -> (spread_usd, ask_minus_bid_max_10s, tick_bid_at_entry).
    """
    by_ym: dict[tuple[int, int], list[CoreTrade]] = {}
    for tr in trades:
        dt = datetime.fromtimestamp(tr.entry_time, tz=timezone.utc)
        by_ym.setdefault((dt.year, dt.month), []).append(tr)

    out: dict[int, tuple[float, float, float]] = {}
    for (y, m), group in sorted(by_ym.items()):
        bin_path = ticks_dir / f"XAUUSDc_{y}_{m:02d}.bin"
        if not bin_path.exists():
            continue
        mm = np.memmap(bin_path, dtype=TICK_DTYPE, mode="r")
        t_arr = mm["time_msc"]
        for tr in group:
            target_msc = int(tr.entry_time) * 1000
            idx = int(np.searchsorted(t_arr, target_msc, side="left"))
            if idx >= len(mm):
                idx = len(mm) - 1
            # Use the exact tick at or right after bar0 open (or preceding tick if >5s away)
            if idx > 0 and (int(t_arr[idx]) - target_msc) > 5000:
                idx -= 1
            rec = mm[idx]
            sp = max(0.0, float(rec["ask"] - rec["bid"]))
            # Also check worst spread in [target_msc, target_msc + 10_000] (10s window around entry)
            idx_end = int(np.searchsorted(t_arr, target_msc + 10_000, side="right"))
            if idx_end > idx:
                win = mm[idx:idx_end]
                sp_max10 = float(np.max(win["ask"] - win["bid"]))
            else:
                sp_max10 = sp
            out[tr.entry_time] = (sp, sp_max10, float(rec["bid"]))
        del mm
    return out


def _print_filter_row(label: str, kept: list[CoreTrade], cut: list[CoreTrade]) -> None:
    st = summarize_core_trades(label, kept)
    cut_w = sum(1 for t in cut if t.r_multiple > 0.0)
    cut_l = sum(1 for t in cut if t.r_multiple <= 0.0)
    cut_r = sum(t.r_multiple for t in cut)
    print(
        f"  {label:38s} | n={st.trades:3d} (cut {len(cut):2d}: {cut_w:2d}W/{cut_l:2d}L, {cut_r:+6.2f}R) "
        f"| WR={st.win_rate_pct:5.1f}% | PF={st.profit_factor:.3f} | Tot={st.total_r:+6.2f}R | DD={st.max_dd_r:5.2f}R"
    )


def run_news_ab(
    train_trades: list[CoreTrade],
    oos_trades: list[CoreTrade],
    news_csv: Path,
) -> None:
    if not news_csv.exists():
        print(f"\n[News A/B] CSV not found yet: {news_csv}")
        print("  -> Run MT5 Script `AuraQuant_DumpUsdNews` first, then re-run this script.")
        return

    ndf = pd.read_csv(news_csv)
    if ndf.empty or "time_utc" not in ndf.columns:
        print(f"\n[News A/B] CSV is empty or malformed: {news_csv}")
        return

    news_ts = np.sort(ndf["time_utc"].to_numpy(dtype=np.int64))
    n_min = datetime.fromtimestamp(int(news_ts[0]), tz=timezone.utc).strftime("%Y-%m-%d")
    n_max = datetime.fromtimestamp(int(news_ts[-1]), tz=timezone.utc).strftime("%Y-%m-%d")
    print(f"\n=== PART A: HIGH-IMPACT USD NEWS FILTER A/B ({len(news_ts):,} events | {n_min} .. {n_max}) ===")

    def _nearest_news_dist_min(ts: int) -> tuple[float, str]:
        idx = int(np.searchsorted(news_ts, ts))
        best_sec = 10**12
        best_idx = 0
        for cand in (idx - 1, idx):
            if 0 <= cand < len(news_ts):
                d = abs(int(news_ts[cand]) - ts)
                if d < best_sec:
                    best_sec = d
                    best_idx = cand
        name = str(ndf.iloc[best_idx]["event_name"]) if best_idx < len(ndf) else ""
        return best_sec / 60.0, name

    for split_name, trs in [("TRAIN (2024-06..2025-11)", train_trades), ("OOS (2025-12..2026-12)", oos_trades)]:
        print(f"\n[{split_name}]")
        _print_filter_row("Baseline (No News Filter)", trs, [])
        for win_min in (30, 60):
            kept, cut = [], []
            for t in trs:
                dist_m, _ = _nearest_news_dist_min(t.entry_time)
                if dist_m <= float(win_min):
                    cut.append(t)
                else:
                    kept.append(t)
            _print_filter_row(f"Block Entry +- {win_min} min USD High", kept, cut)
            if cut:
                details = []
                for t in cut[:8]:
                    dm, evn = _nearest_news_dist_min(t.entry_time)
                    ts_s = datetime.fromtimestamp(t.entry_time, tz=timezone.utc).strftime("%Y-%m-%d %H:%M")
                    details.append(f"{ts_s} ({t.r_multiple:+.2f}R, {dm:.0f}m from {evn[:24]})")
                print("    Sample cut trades: " + " | ".join(details[:4]))


def run_spread_ab(
    arr_all: dict[str, np.ndarray],
    oos_trades: list[CoreTrade],
    ticks_dir: Path,
) -> None:
    print(f"\n=== PART B: REAL BID/ASK SPREAD FILTER A/B ON XAUUSDc_REAL (OOS 2025-12..2026-12) ===")
    spread_map = _lookup_real_entry_spreads(oos_trades, ticks_dir)
    if not spread_map:
        print(f"  No .bin tick files found in {ticks_dir}")
        return

    matched_trs = [t for t in oos_trades if t.entry_time in spread_map]
    atr14 = arr_all["atr14"]
    sp_arr = np.array([spread_map[t.entry_time][0] for t in matched_trs], dtype=np.float64)
    sp10_arr = np.array([spread_map[t.entry_time][1] for t in matched_trs], dtype=np.float64)
    atr_arr = np.array([float(atr14[max(0, t.entry_idx - 1)]) for t in matched_trs], dtype=np.float64)
    sp_atr_ratio = sp_arr / np.maximum(atr_arr, 1e-9)

    print(
        f"  Matched {len(matched_trs)}/{len(oos_trades)} OOS trades to exact Exness Bid/Ask ticks:\n"
        f"  Entry Spread (USD):      min={np.min(sp_arr):.3f} | p50={np.median(sp_arr):.3f} | "
        f"p75={np.percentile(sp_arr, 75):.3f} | p90={np.percentile(sp_arr, 90):.3f} | "
        f"p95={np.percentile(sp_arr, 95):.3f} | max={np.max(sp_arr):.3f}\n"
        f"  10s Peak Spread (USD):   min={np.min(sp10_arr):.3f} | p50={np.median(sp10_arr):.3f} | "
        f"p90={np.percentile(sp10_arr, 90):.3f} | max={np.max(sp10_arr):.3f}\n"
        f"  Spread / M15 ATR14 (%):  min={np.min(sp_atr_ratio)*100:.2f}% | p50={np.median(sp_atr_ratio)*100:.2f}% | "
        f"p90={np.percentile(sp_atr_ratio, 90)*100:.2f}% | max={np.max(sp_atr_ratio)*100:.2f}%"
    )

    print("\n  [Absolute Max Spread (USD) at Entry Tick]")
    _print_filter_row("Baseline (No Spread Cap)", matched_trs, [])
    for max_sp in (0.25, 0.30, 0.40, 0.50, 0.75):
        kept = [t for t, s in zip(matched_trs, sp_arr) if s <= max_sp]
        cut = [t for t, s in zip(matched_trs, sp_arr) if s > max_sp]
        _print_filter_row(f"Max Spread <= {max_sp:.2f} USD", kept, cut)

    print("\n  [Relative Max Spread / M15 ATR14 at Entry Tick]")
    for max_rat in (0.04, 0.06, 0.08, 0.10, 0.15):
        kept = [t for t, r in zip(matched_trs, sp_atr_ratio) if r <= max_rat]
        cut = [t for t, r in zip(matched_trs, sp_atr_ratio) if r > max_rat]
        _print_filter_row(f"Max Spread <= {max_rat*100:.0f}% of M15 ATR", kept, cut)

    # Show top 5 widest-spread entries for transparency
    order = np.argsort(-sp_arr)[:5]
    print("\n  Top 5 Widest-Spread S2c2 Entries in 2026 (Real Ticks):")
    for idx in order:
        t = matched_trs[int(idx)]
        ts_s = datetime.fromtimestamp(t.entry_time, tz=timezone.utc).strftime("%Y-%m-%d %H:%M UTC")
        print(
            f"    {ts_s} | {'BUY ' if t.direction > 0 else 'SELL'} | "
            f"spread={sp_arr[idx]:.3f} USD (10s max={sp10_arr[idx]:.3f}) | "
            f"ATR={atr_arr[idx]:.2f} ({sp_atr_ratio[idx]*100:.2f}%) | outcome={t.r_multiple:+.2f}R"
        )


def main() -> None:
    parser = argparse.ArgumentParser(description="S2c2 News & Real-Tick Max Spread A/B Study")
    parser.add_argument("--news-csv", type=Path, default=NEWS_CSV_DEFAULT)
    parser.add_argument("--ticks-dir", type=Path, default=TICKS_DIR_DEFAULT)
    args = parser.parse_args()

    feed = MarketDataFeed()
    raw_m15, _ = _fetch_mt5_or_feed("XAUUSDc", "M15", 60000, feed, allow_network=False)
    raw_h1, _ = _fetch_mt5_or_feed("XAUUSDc", "H1", 30000, feed, allow_network=False)
    raw_h4, _ = _fetch_mt5_or_feed("XAUUSDc", "H4", 15000, feed, allow_network=False)

    arr_all = prepare_m15_market_arrays(raw_m15, raw_h1, raw_h4)
    # Run exact S2c2 across full history (entry cost 0.20 USD live spread)
    trades_all = run_s2_session_orb(
        arr_all, total_cost_px=0.20, tp_r=None, trail_atr_mult=2.5, be_trigger_r=None, name="S2c2"
    )
    train_trades = [t for t in trades_all if t.entry_time < TRAIN_END_EXCL_TS]
    oos_trades = [t for t in trades_all if OOS_START_TS <= t.entry_time < OOS_END_EXCL_TS]

    run_news_ab(train_trades, oos_trades, args.news_csv)
    run_spread_ab(arr_all, oos_trades, args.ticks_dir)


if __name__ == "__main__":
    main()
