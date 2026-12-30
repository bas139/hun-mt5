"""Zero-Lookahead M15 Trend-Arrow EA — 100% Exness Real-Tick Validation (NO Grid Search).

Strictly uses ONLY closed PERIOD_M15 bars (shift >= 1) and reads Common\\Files\\aq_ticks\\ READ-ONLY.
Evaluates (2025.12.01 - 2026.12.29) at 100ms & 250ms execution delay:
  1. Pure Directional Accuracy: % of arrows hitting +1.0 ATR before -1.0 ATR on real Bid/Ask ticks.
  2. Non-Overlapping Trade Execution (Risk 1.0%, SL = 1.5 ATR, no Martingale/Grid):
     - RR 1.0:1 (TP = 1.50 ATR, SL = 1.50 ATR)
     - RR 1.5:1 (TP = 2.25 ATR, SL = 1.50 ATR)
  3. Split by BUY vs SELL and H1 (2025.12-2026.05) vs H2 (2026.06-2026.12).
  4. 4 Standard Production Gates: H1 PF >= 1.15, H2 PF >= 1.15, PF ex-Top2 >= 1.10, Max Eq DD <= 25%.
"""

from __future__ import annotations

from dataclasses import dataclass
from datetime import datetime, timezone
from pathlib import Path

import numpy as np

from src.backtest.core_strategies import mt5_atr, mt5_ema
from src.data.market_feed import MarketDataFeed
from src.ml.mt5_ea_trainer import _fetch_mt5_or_feed

TICKS_DIR = Path(r"C:\Users\Admin\AppData\Roaming\MetaQuotes\Terminal\Common\Files\aq_ticks")
TICK_DTYPE = np.dtype([("time_msc", "<i8"), ("bid", "<f8"), ("ask", "<f8")])

OOS_START_TS = int(datetime(2025, 12, 1, 0, 0, tzinfo=timezone.utc).timestamp())
H2_SPLIT_TS = int(datetime(2026, 6, 1, 0, 0, tzinfo=timezone.utc).timestamp())
OOS_END_EXCL_TS = int(datetime(2026, 12, 30, 0, 0, tzinfo=timezone.utc).timestamp())


@dataclass(frozen=True)
class TrendArrowConfig:
    """Single clean, untuned M15 Trend-Arrow specification (100% causal, shift >= 1)."""
    ema_fast: int = 20
    ema_slow: int = 50
    atr_period: int = 14
    atr_sma_period: int = 50
    slope_bars: int = 4
    min_ema_sep_atr: float = 0.30
    min_ema_slope_atr: float = 0.25
    min_atr_ratio: float = 0.70
    min_body_ratio: float = 0.50
    min_bar_range_atr: float = 0.50
    max_bar_range_atr: float = 2.20
    max_chase_ema_atr: float = 1.50
    pullback_touch_atr: float = 0.25
    cooldown_bars: int = 4
    sl_atr_mult: float = 1.50


@dataclass(frozen=True)
class ArrowSignal:
    bar_idx: int
    bar1_time: int
    entry_time: int  # bar0 open time (= bar1 close time)
    direction: int   # +1 BUY, -1 SELL
    atr14: float
    trigger_kind: str  # "PULLBACK" or "BREAKOUT"


def compute_m15_trend_arrows(
    times: np.ndarray,
    opens: np.ndarray,
    highs: np.ndarray,
    lows: np.ndarray,
    closes: np.ndarray,
    cfg: TrendArrowConfig = TrendArrowConfig(),
) -> tuple[list[ArrowSignal], np.ndarray]:
    """Generate 100% Zero-Lookahead / Non-Repainting M15 Trend Arrows.

    Every signal at bar0 (index i) is computed strictly from closed bars <= i-1 (bar1 = i-1).
    Confirmed 2-bar fractals at pivot p = k - 2 are ONLY known once bar k has closed (k <= i - 1).
    """
    n = len(times)
    ema20 = mt5_ema(closes, cfg.ema_fast)
    ema50 = mt5_ema(closes, cfg.ema_slow)
    atr14 = mt5_atr(highs, lows, closes, cfg.atr_period)

    # Simple moving average of ATR14 for chop/low-vol filtering
    atr_sma = np.full(n, np.nan, dtype=np.float64)
    cs = np.cumsum(np.where(np.isfinite(atr14), atr14, 0.0))
    valid_cnt = np.cumsum(np.isfinite(atr14).astype(np.int64))
    w = cfg.atr_sma_period
    for k in range(w, n):
        if valid_cnt[k] - valid_cnt[k - w] == w:
            atr_sma[k] = (cs[k] - cs[k - w]) / w

    bias_arr = np.zeros(n, dtype=np.int8)  # +1 UP, -1 DOWN, 0 SIDEWAYS
    signals: list[ArrowSignal] = []

    # Causal confirmed swing state (2-bar right confirmation: pivot p = k - 2 confirmed at closed bar k)
    sh1 = sh2 = np.nan
    sl1 = sl2 = np.nan
    last_arrow_idx = -999999
    last_arrow_dir = 0

    for k in range(4, n - 1):  # k is closed bar1; k+1 is bar0 where arrow is plotted & actionable
        p = k - 2
        # Confirm swing high at pivot p using strictly [p-2, p-1, p, p+1, p+2=k] (ZERO future bars!)
        if (
            highs[p] > highs[p - 1]
            and highs[p] > highs[p - 2]
            and highs[p] >= highs[p + 1]
            and highs[p] >= highs[p + 2]
        ):
            sh2 = sh1
            sh1 = highs[p]

        if (
            lows[p] < lows[p - 1]
            and lows[p] < lows[p - 2]
            and lows[p] <= lows[p + 1]
            and lows[p] <= lows[p + 2]
        ):
            sl2 = sl1
            sl1 = lows[p]

        if k < max(cfg.ema_slow + cfg.slope_bars, cfg.atr_sma_period + cfg.atr_period):
            continue

        e20 = float(ema20[k])
        e50 = float(ema50[k])
        e20_prev = float(ema20[k - cfg.slope_bars])
        a14 = float(atr14[k])
        a_sma = float(atr_sma[k])
        if not (np.isfinite(e20) and np.isfinite(e50) and np.isfinite(e20_prev) and a14 > 0.0 and a_sma > 0.0):
            continue
        if not (np.isfinite(sh1) and np.isfinite(sh2) and np.isfinite(sl1) and np.isfinite(sl2)):
            continue

        # 1 & 2. M15 Trend Direction + Chop Filter + Confirmed M15 Swing Structure
        ema_sep = abs(e20 - e50) / a14
        ema_slope = (e20 - e20_prev) / a14
        atr_ratio = a14 / a_sma

        struct_up = (sh1 > sh2) and (sl1 > sl2)
        struct_dn = (sh1 < sh2) and (sl1 < sl2)

        bias = 0
        if (
            e20 > e50
            and ema_sep >= cfg.min_ema_sep_atr
            and ema_slope >= cfg.min_ema_slope_atr
            and atr_ratio >= cfg.min_atr_ratio
            and struct_up
        ):
            bias = 1
        elif (
            e20 < e50
            and ema_sep >= cfg.min_ema_sep_atr
            and ema_slope <= -cfg.min_ema_slope_atr
            and atr_ratio >= cfg.min_atr_ratio
            and struct_dn
        ):
            bias = -1

        bias_arr[k] = bias
        if bias == 0:
            continue

        # Cooldown anti-spam in same direction
        if last_arrow_dir == bias and (k - last_arrow_idx) < cfg.cooldown_bars:
            continue

        # 3. High-Conviction M15 Candle & Trigger (strictly closed bar1 = k)
        o1, h1, l1, c1 = float(opens[k]), float(highs[k]), float(lows[k]), float(closes[k])
        rng1 = h1 - l1
        if rng1 <= 1e-9:
            continue
        body_ratio = abs(c1 - o1) / rng1
        if body_ratio < cfg.min_body_ratio:
            continue
        if rng1 < cfg.min_bar_range_atr * a14 or rng1 > cfg.max_bar_range_atr * a14:
            continue

        prev_h = float(highs[k - 1])
        prev_l = float(lows[k - 1])
        prev_c = float(closes[k - 1])
        prev_e20 = float(ema20[k - 1])

        trigger_kind = ""
        if bias == 1:
            if c1 <= o1 or c1 <= e20:
                continue
            if (c1 - e20) > cfg.max_chase_ema_atr * a14:
                continue
            touched_ema = (l1 <= e20 + cfg.pullback_touch_atr * a14) or (prev_l <= prev_e20 + cfg.pullback_touch_atr * a14)
            is_pullback = touched_ema and (c1 > prev_h)
            is_breakout = (c1 > sh1) and (prev_c <= sh1)
            if is_pullback:
                trigger_kind = "PULLBACK"
            elif is_breakout:
                trigger_kind = "BREAKOUT"
        else:
            if c1 >= o1 or c1 >= e20:
                continue
            if (e20 - c1) > cfg.max_chase_ema_atr * a14:
                continue
            touched_ema = (h1 >= e20 - cfg.pullback_touch_atr * a14) or (prev_h >= prev_e20 - cfg.pullback_touch_atr * a14)
            is_pullback = touched_ema and (c1 < prev_l)
            is_breakout = (c1 < sl1) and (prev_c >= sl1)
            if is_pullback:
                trigger_kind = "PULLBACK"
            elif is_breakout:
                trigger_kind = "BREAKOUT"

        if trigger_kind:
            signals.append(
                ArrowSignal(
                    bar_idx=k,
                    bar1_time=int(times[k]),
                    entry_time=int(times[k + 1]),
                    direction=bias,
                    atr14=a14,
                    trigger_kind=trigger_kind,
                )
            )
            last_arrow_idx = k
            last_arrow_dir = bias

    return signals, bias_arr


class RealTickBook:
    """Strictly READ-ONLY accessor over packed Exness real ticks in Common\\Files\\aq_ticks\\."""

    def __init__(self, ticks_dir: Path) -> None:
        self.months: list[tuple[int, int, np.memmap]] = []
        self.total_ticks = 0
        for p in sorted(ticks_dir.glob("XAUUSDc_202*.bin")):
            if "2025_11" in p.name:
                continue
            parts = p.stem.split("_")
            ym = (int(parts[1]), int(parts[2]))
            mm = np.memmap(p, dtype=TICK_DTYPE, mode="r")
            self.months.append((ym[0], ym[1], mm))
            self.total_ticks += len(mm)
        self.by_ym = {(y, m): mm for y, m, mm in self.months}

    def get_entry_tick(self, ts_sec: int, delay_ms: int) -> tuple[int, float, float] | None:
        target_msc = int(ts_sec) * 1000 + int(delay_ms)
        dt = datetime.fromtimestamp(ts_sec, tz=timezone.utc)
        mm = self.by_ym.get((dt.year, dt.month))
        if mm is None:
            return None
        t_arr = mm["time_msc"]
        idx = int(np.searchsorted(t_arr, target_msc, side="left"))
        if idx >= len(mm):
            return None
        # Reject if tick is more than 60s away (e.g. closed market)
        if int(t_arr[idx]) - target_msc > 60_000:
            return None
        return int(t_arr[idx]), float(mm["bid"][idx]), float(mm["ask"][idx])

    def scan_first_barrier(
        self,
        start_msc: int,
        max_end_msc: int,
        direction: int,
        tp_px: float,
        sl_px: float,
    ) -> tuple[str, int, float]:
        """Scan real Bid (BUY exit) or Ask (SELL exit) ticks across month boundaries to find first hit."""
        dt0 = datetime.fromtimestamp(start_msc / 1000.0, tz=timezone.utc)
        dt1 = datetime.fromtimestamp(max_end_msc / 1000.0, tz=timezone.utc)

        # Collect relevant monthly memmaps in chronological order
        y, m = dt0.year, dt0.month
        cand_months: list[np.memmap] = []
        while (y, m) <= (dt1.year, dt1.month):
            mm = self.by_ym.get((y, m))
            if mm is not None:
                cand_months.append(mm)
            m += 1
            if m > 12:
                m = 1
                y += 1

        last_px = np.nan
        last_msc = start_msc
        for mm in cand_months:
            t_arr = mm["time_msc"]
            i0 = int(np.searchsorted(t_arr, start_msc, side="right"))
            i1 = int(np.searchsorted(t_arr, max_end_msc, side="right"))
            if i1 <= i0:
                continue
            if direction > 0:
                px = mm["bid"][i0:i1]
                hit_sl = np.flatnonzero(px <= sl_px)
                hit_tp = np.flatnonzero(px >= tp_px)
            else:
                px = mm["ask"][i0:i1]
                hit_sl = np.flatnonzero(px >= sl_px)
                hit_tp = np.flatnonzero(px <= tp_px)

            j_sl = int(hit_sl[0]) if len(hit_sl) > 0 else 10**12
            j_tp = int(hit_tp[0]) if len(hit_tp) > 0 else 10**12
            if j_sl < j_tp:
                idx = i0 + j_sl
                return "SL", int(t_arr[idx]), float(px[j_sl])
            if j_tp < j_sl:
                idx = i0 + j_tp
                return "TP", int(t_arr[idx]), float(px[j_tp])
            if j_sl == j_tp and j_sl < 10**12:
                # Same tick touches both (impossible with spread/normal SL, conservative SL)
                idx = i0 + j_sl
                return "SL", int(t_arr[idx]), float(px[j_sl])

            last_px = float(px[-1])
            last_msc = int(t_arr[i1 - 1])

        return "TIME", last_msc, last_px


def _calc_pf(pnls: list[float]) -> float:
    gp = sum(x for x in pnls if x > 0.0)
    gl = abs(sum(x for x in pnls if x < 0.0))
    if gl <= 1e-12:
        return 999.0 if gp > 0 else 0.0
    return gp / gl


def _pf_ex_top2(pnls: list[float]) -> float:
    wins = sorted([x for x in pnls if x > 0.0], reverse=True)
    losses = [x for x in pnls if x < 0.0]
    trimmed = wins[2:] + losses
    return _calc_pf(trimmed)


def evaluate_directional_accuracy(
    signals: list[ArrowSignal],
    book: RealTickBook,
    delay_ms: int,
    horizon_sec: int = 86400,
) -> dict[str, dict[str, float]]:
    """Direct directional accuracy: % hitting +1.0 ATR before -1.0 ATR on real Bid/Ask ticks."""
    records = []
    for sig in signals:
        tk = book.get_entry_tick(sig.entry_time, delay_ms)
        if tk is None:
            continue
        ent_msc, bid, ask = tk
        entry_px = ask if sig.direction > 0 else bid
        tp_px = entry_px + sig.direction * 1.0 * sig.atr14
        sl_px = entry_px - sig.direction * 1.0 * sig.atr14
        out, _, _ = book.scan_first_barrier(ent_msc, ent_msc + horizon_sec * 1000, sig.direction, tp_px, sl_px)
        records.append((sig.entry_time, sig.direction, out))

    def _agg(sub: list[tuple[int, int, str]]) -> dict[str, float]:
        n = len(sub)
        w = sum(1 for _, _, o in sub if o == "TP")
        l = sum(1 for _, _, o in sub if o == "SL")
        to = sum(1 for _, _, o in sub if o == "TIME")
        decided = w + l
        return {
            "n": n,
            "wins": w,
            "losses": l,
            "timeouts": to,
            "acc_all_pct": (w / n * 100.0) if n > 0 else 0.0,
            "acc_decided_pct": (w / decided * 100.0) if decided > 0 else 0.0,
        }

    return {
        "ALL": _agg(records),
        "BUY": _agg([r for r in records if r[1] > 0]),
        "SELL": _agg([r for r in records if r[1] < 0]),
        "H1": _agg([r for r in records if r[0] < H2_SPLIT_TS]),
        "H2": _agg([r for r in records if r[0] >= H2_SPLIT_TS]),
    }


def simulate_non_overlapping_rr(
    signals: list[ArrowSignal],
    book: RealTickBook,
    delay_ms: int,
    sl_atr_mult: float,
    rr_ratio: float,
    init_eq: float = 10_000.0,
    risk_pct: float = 1.0,
    max_hold_sec: int = 86400,
) -> dict[str, object]:
    """Strict non-overlapping trade backtest on 100% Real Exness Ticks (1 position at a time)."""
    eq = init_eq
    peak_eq = init_eq
    max_dd_pct = 0.0
    free_after_msc = 0
    trades: list[tuple[int, int, str, float, float]] = []  # (entry_ts, dir, outcome, r_mult, pnl_usd)

    for sig in signals:
        ent_req_msc = sig.entry_time * 1000 + delay_ms
        if ent_req_msc <= free_after_msc:
            continue
        tk = book.get_entry_tick(sig.entry_time, delay_ms)
        if tk is None:
            continue
        ent_msc, bid, ask = tk
        if ent_msc <= free_after_msc:
            continue

        entry_px = ask if sig.direction > 0 else bid
        sl_dist = sl_atr_mult * sig.atr14
        tp_dist = sl_dist * rr_ratio
        sl_px = entry_px - sig.direction * sl_dist
        tp_px = entry_px + sig.direction * tp_dist

        out, ex_msc, ex_px = book.scan_first_barrier(
            ent_msc, ent_msc + max_hold_sec * 1000, sig.direction, tp_px, sl_px
        )
        if not np.isfinite(ex_px):
            continue

        pnl_px = (ex_px - entry_px) * sig.direction
        r_mult = pnl_px / sl_dist
        risk_money = eq * (risk_pct / 100.0)
        pnl_money = risk_money * r_mult

        eq += pnl_money
        peak_eq = max(peak_eq, eq)
        dd_pct = (peak_eq - eq) / peak_eq * 100.0
        max_dd_pct = max(max_dd_pct, dd_pct)
        free_after_msc = ex_msc
        trades.append((sig.entry_time, sig.direction, out, r_mult, pnl_money))

    def _stats(sub: list[tuple[int, int, str, float, float]]) -> dict[str, float]:
        n = len(sub)
        pnls = [t[4] for t in sub]
        wins = sum(1 for x in pnls if x > 0.0)
        return {
            "n": n,
            "wr_pct": (wins / n * 100.0) if n > 0 else 0.0,
            "pf": _calc_pf(pnls),
            "pf_ex_top2": _pf_ex_top2(pnls),
            "net_usd": sum(pnls),
            "tot_r": sum(t[3] for t in sub),
        }

    all_st = _stats(trades)
    h1_st = _stats([t for t in trades if t[0] < H2_SPLIT_TS])
    h2_st = _stats([t for t in trades if t[0] >= H2_SPLIT_TS])
    buy_st = _stats([t for t in trades if t[1] > 0])
    sell_st = _stats([t for t in trades if t[1] < 0])

    gates = {
        "H1_PF>=1.15": h1_st["pf"] >= 1.15,
        "H2_PF>=1.15": h2_st["pf"] >= 1.15,
        "PF_exTop2>=1.10": all_st["pf_ex_top2"] >= 1.10,
        "MaxEqDD<=25%": max_dd_pct <= 25.0,
    }
    return {
        "ALL": all_st,
        "H1": h1_st,
        "H2": h2_st,
        "BUY": buy_st,
        "SELL": sell_st,
        "max_dd_pct": max_dd_pct,
        "net_pct": (eq - init_eq) / init_eq * 100.0,
        "gates": gates,
        "passed_all": all(gates.values()),
    }


def main() -> None:
    cfg = TrendArrowConfig()
    feed = MarketDataFeed()
    raw_m15, _ = _fetch_mt5_or_feed("XAUUSDc", "M15", 60000, feed, allow_network=False)

    times = raw_m15["time"].to_numpy(dtype=np.int64)
    opens = raw_m15["open"].to_numpy(dtype=np.float64)
    highs = raw_m15["high"].to_numpy(dtype=np.float64)
    lows = raw_m15["low"].to_numpy(dtype=np.float64)
    closes = raw_m15["close"].to_numpy(dtype=np.float64)

    all_signals, bias_arr = compute_m15_trend_arrows(times, opens, highs, lows, closes, cfg)
    oos_signals = [s for s in all_signals if OOS_START_TS <= s.entry_time < OOS_END_EXCL_TS]

    oos_bar_mask = (times >= OOS_START_TS) & (times < OOS_END_EXCL_TS)
    n_oos_bars = int(np.sum(oos_bar_mask))
    up_pct = float(np.mean(bias_arr[oos_bar_mask] == 1) * 100.0)
    dn_pct = float(np.mean(bias_arr[oos_bar_mask] == -1) * 100.0)
    sw_pct = float(np.mean(bias_arr[oos_bar_mask] == 0) * 100.0)

    n_months = 13.0
    n_buy = sum(1 for s in oos_signals if s.direction > 0)
    n_sell = sum(1 for s in oos_signals if s.direction < 0)
    n_pb = sum(1 for s in oos_signals if s.trigger_kind == "PULLBACK")
    n_bo = sum(1 for s in oos_signals if s.trigger_kind == "BREAKOUT")

    book = RealTickBook(TICKS_DIR)
    print(f"=== M15 Trend-Arrow EA — 100% Real-Tick Validation (2025.12.01 - 2026.12.29) ===")
    print(f"Real Ticks (read-only): {book.total_ticks:,} ticks | OOS M15 bars: {n_oos_bars:,}")
    print(f"M15 Bias Distribution : UP={up_pct:.1f}% | DOWN={dn_pct:.1f}% | SIDEWAYS(filtered)={sw_pct:.1f}%")
    print(
        f"Total OOS Arrows      : {len(oos_signals)} ({len(oos_signals)/n_months:.1f}/month) "
        f"| BUY={n_buy}, SELL={n_sell} | PULLBACK={n_pb}, BREAKOUT={n_bo}"
    )

    for delay_ms in (100, 250):
        print(f"\n==================== EXECUTION DELAY: {delay_ms} ms ====================")
        acc = evaluate_directional_accuracy(oos_signals, book, delay_ms=delay_ms)
        print("[1] Direct Directional Accuracy (+1.0 ATR before -1.0 ATR on Real Bid/Ask Ticks):")
        for k in ("ALL", "BUY", "SELL", "H1", "H2"):
            d = acc[k]
            print(
                f"  {k:4s}: n={int(d['n']):3d} ({int(d['wins']):3d}W / {int(d['losses']):3d}L / {int(d['timeouts']):2d}T) "
                f"| Hit +1ATR (decided) = {d['acc_decided_pct']:5.2f}% | (of all = {d['acc_all_pct']:5.2f}%)"
            )

        for rr in (1.0, 1.5):
            res = simulate_non_overlapping_rr(
                oos_signals, book, delay_ms=delay_ms, sl_atr_mult=cfg.sl_atr_mult, rr_ratio=rr
            )
            a, h1, h2, b, s = res["ALL"], res["H1"], res["H2"], res["BUY"], res["SELL"]
            print(f"\n[2] Non-Overlapping Backtest — RR {rr:.1f}:1 (SL={cfg.sl_atr_mult:.1f} ATR, TP={cfg.sl_atr_mult*rr:.2f} ATR, Risk 1%):")
            print(
                f"  ALL : n={int(a['n']):3d} ({a['n']/n_months:4.1f}/mo) | WR={a['wr_pct']:5.2f}% | "
                f"PF={a['pf']:.3f} | PF_exTop2={a['pf_ex_top2']:.3f} | Net={res['net_pct']:+6.2f}% ({a['tot_r']:+6.2f}R) | MaxEqDD={res['max_dd_pct']:.2f}%"
            )
            print(
                f"  H1  : n={int(h1['n']):3d} | WR={h1['wr_pct']:5.2f}% | PF={h1['pf']:.3f} ({h1['tot_r']:+5.2f}R)   "
                f"||  H2  : n={int(h2['n']):3d} | WR={h2['wr_pct']:5.2f}% | PF={h2['pf']:.3f} ({h2['tot_r']:+5.2f}R)"
            )
            print(
                f"  BUY : n={int(b['n']):3d} | WR={b['wr_pct']:5.2f}% | PF={b['pf']:.3f} ({b['tot_r']:+5.2f}R)   "
                f"||  SELL: n={int(s['n']):3d} | WR={s['wr_pct']:5.2f}% | PF={s['pf']:.3f} ({s['tot_r']:+5.2f}R)"
            )
            g_str = " | ".join(f"{k}: {'PASS' if v else 'FAIL'}" for k, v in res["gates"].items())
            print(f"  GATES: {g_str} ==> {'ALL PASS' if res['passed_all'] else 'FAILED'}")


if __name__ == "__main__":
    main()
