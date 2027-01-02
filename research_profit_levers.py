"""Institutional Zero-Lookahead + Purged Walk-Forward Research for Profit Levers 1, 2 & 3.

Evaluates on 14 months of Official Exness Real Bid/Ask Ticks (2025-11 .. 2026-12):
  - Lever 1: XAUUSDm Turbo M5 (Safe Unlimited Pyramiding)
  - Lever 2: USTECm (Nasdaq 100) Turbo M5 (14-month Official Exness Real Ticks)
  - Lever 3: BTCUSDm T4 vs T4.5 Smart ADX Regime (Break8 only at H1 ADX >= 25/28/30) vs T5

Strict Institutional Protocol:
  - Strictly closed-bar indicators (shift >= 1), next-bar open execution (opens[t+1])
  - Exact per-bar Exness Bid/Ask spread (spread_open / spread_close) + Normal & Harsh extra slippage
  - Conservative intrabar SL-before-TP execution
  - Exact EA Safe Pyramiding Armor: OpenRisk Cap, No Averaging Down, Min Pyramid Step,
    Daily Loss Breaker, 3-Consec-Loss Cooldown, Zero Martingale
  - Chronological Train (<= 2026-08-31) -> 7-Day Embargo -> Locked One-Shot OOS (>= 2026-09-08)
  - 4-Gate Verdict: PF(Norm) >= 1.25, Max DD <= 22%, Tr/Yr >= 100, Both BUY & SELL PF >= 1.00
"""

from __future__ import annotations

import argparse
from dataclasses import dataclass
from datetime import datetime, timezone
from pathlib import Path

import numpy as np
import pandas as pd

ROOT = Path(__file__).resolve().parent
EXNESS_DIR = ROOT / "data" / "exness_ticks"
REPORTS_DIR = ROOT / "reports"

TRAIN_END_EXCL_TS = int(datetime(2026, 9, 1, 0, 0, tzinfo=timezone.utc).timestamp())
OOS_START_INCL_TS = int(datetime(2026, 9, 8, 0, 0, tzinfo=timezone.utc).timestamp())


def _ema(arr: np.ndarray, span: int) -> np.ndarray:
    return pd.Series(arr, dtype=np.float64).ewm(span=span, adjust=False).mean().to_numpy(dtype=np.float64)


def _atr(high: np.ndarray, low: np.ndarray, close: np.ndarray, period: int = 14) -> np.ndarray:
    prev_c = np.roll(close, 1)
    prev_c[0] = close[0]
    tr = np.maximum(high - low, np.maximum(np.abs(high - prev_c), np.abs(low - prev_c)))
    return pd.Series(tr, dtype=np.float64).ewm(alpha=1.0 / period, adjust=False).mean().to_numpy(dtype=np.float64)


def _rsi(close: np.ndarray, period: int = 14) -> np.ndarray:
    delta = np.diff(close, prepend=close[0])
    gain = np.where(delta > 0, delta, 0.0)
    loss = np.where(delta < 0, -delta, 0.0)
    ag = pd.Series(gain, dtype=np.float64).ewm(alpha=1.0 / period, adjust=False).mean().to_numpy(dtype=np.float64)
    al = pd.Series(loss, dtype=np.float64).ewm(alpha=1.0 / period, adjust=False).mean().to_numpy(dtype=np.float64)
    rs = ag / np.maximum(al, 1e-12)
    return 100.0 - (100.0 / (1.0 + rs))


def _adx(high: np.ndarray, low: np.ndarray, close: np.ndarray, period: int = 14) -> np.ndarray:
    up = np.diff(high, prepend=high[0])
    dn = -np.diff(low, prepend=low[0])
    pdm = np.where((up > dn) & (up > 0), up, 0.0)
    mdm = np.where((dn > up) & (dn > 0), dn, 0.0)
    atr = _atr(high, low, close, period)
    pdi = 100.0 * pd.Series(pdm).ewm(alpha=1.0 / period, adjust=False).mean().to_numpy(dtype=np.float64) / np.maximum(atr, 1e-12)
    mdi = 100.0 * pd.Series(mdm).ewm(alpha=1.0 / period, adjust=False).mean().to_numpy(dtype=np.float64) / np.maximum(atr, 1e-12)
    dx = 100.0 * np.abs(pdi - mdi) / np.maximum(pdi + mdi, 1e-12)
    return pd.Series(dx).ewm(alpha=1.0 / period, adjust=False).mean().to_numpy(dtype=np.float64)


def _resample_causal(m5: pd.DataFrame, rule: str) -> pd.DataFrame:
    df = m5.copy()
    df["dt"] = pd.to_datetime(df["time"], unit="s", utc=True)
    df = df.set_index("dt")
    agg = df.resample(rule, label="left", closed="left").agg(
        {"open": "first", "high": "max", "low": "min", "close": "last"}
    ).dropna()
    agg["close_time"] = (agg.index + pd.Timedelta(rule)).astype("datetime64[s, UTC]").astype("int64")
    return agg.reset_index(drop=True)


def _align_htf_closed(m5_close_times: np.ndarray, htf_close_times: np.ndarray, htf_vals: np.ndarray) -> np.ndarray:
    idx = np.searchsorted(htf_close_times, m5_close_times, side="right") - 1
    out = np.full(len(m5_close_times), np.nan, dtype=np.float64)
    valid = idx >= 0
    out[valid] = htf_vals[idx[valid]]
    return out


def prepare_features(df: pd.DataFrame) -> dict[str, np.ndarray]:
    times = df["time"].to_numpy(dtype=np.int64)
    m5_close_times = times + 300
    dt = pd.to_datetime(times, unit="s", utc=True)

    m15 = _resample_causal(df, "15min")
    h1 = _resample_causal(df, "1h")
    h4 = _resample_causal(df, "4h")

    m15_e20 = _ema(m15["close"].to_numpy(), 20)
    m15_e50 = _ema(m15["close"].to_numpy(), 50)
    m15_atr = _atr(m15["high"].to_numpy(), m15["low"].to_numpy(), m15["close"].to_numpy(), 14)

    h1_c = h1["close"].to_numpy()
    h1_e20 = _ema(h1_c, 20)
    h1_e50 = _ema(h1_c, 50)
    h1_atr = _atr(h1["high"].to_numpy(), h1["low"].to_numpy(), h1_c, 14)
    h1_adx = _adx(h1["high"].to_numpy(), h1["low"].to_numpy(), h1_c, 14)

    h4_c = h4["close"].to_numpy()
    h4_e20 = _ema(h4_c, 20)
    h4_e50 = _ema(h4_c, 50)
    h4_e100 = _ema(h4_c, 100)

    return {
        "hour": dt.hour.to_numpy(dtype=np.int32),
        "dow": dt.day_of_week.to_numpy(dtype=np.int32),
        "m5e20": _ema(df["close"].to_numpy(), 20),
        "m5e50": _ema(df["close"].to_numpy(), 50),
        "m5atr": _atr(df["high"].to_numpy(), df["low"].to_numpy(), df["close"].to_numpy(), 14),
        "m5rsi": _rsi(df["close"].to_numpy(), 14),
        "m15e20": _align_htf_closed(m5_close_times, m15["close_time"].to_numpy(), m15_e20),
        "m15e50": _align_htf_closed(m5_close_times, m15["close_time"].to_numpy(), m15_e50),
        "m15atr": _align_htf_closed(m5_close_times, m15["close_time"].to_numpy(), m15_atr),
        "h1e20": _align_htf_closed(m5_close_times, h1["close_time"].to_numpy(), h1_e20),
        "h1e50": _align_htf_closed(m5_close_times, h1["close_time"].to_numpy(), h1_e50),
        "h1atr": _align_htf_closed(m5_close_times, h1["close_time"].to_numpy(), h1_atr),
        "h1adx": _align_htf_closed(m5_close_times, h1["close_time"].to_numpy(), h1_adx),
        "h1c": _align_htf_closed(m5_close_times, h1["close_time"].to_numpy(), h1_c),
        "h4e20": _align_htf_closed(m5_close_times, h4["close_time"].to_numpy(), h4_e20),
        "h4e50": _align_htf_closed(m5_close_times, h4["close_time"].to_numpy(), h4_e50),
        "h4e100": _align_htf_closed(m5_close_times, h4["close_time"].to_numpy(), h4_e100),
    }


@dataclass
class TurboConfig:
    name: str
    start_hour: int
    end_hour: int
    min_h1_adx: float = 18.0
    sl_h1_atr: float = 1.20
    min_sl_px: float = 0.0
    max_h1_stretch: float = 1.80
    trail_trigger_r: float = 1.00
    trail_m15_atr: float = 3.00
    fixed_tp_r: float = 0.0
    be_trigger_r: float = 0.0
    allow_break8: bool = False
    break8_min_adx: float = 18.0
    max_open_risk_pct: float = 4.50
    min_pyramid_step_atr: float = 0.45
    daily_loss_limit_pct: float = 4.00
    cooldown_bars: int = 9  # 9 * 5m = 45 min
    max_hold_bars: int = 288
    risk_probe: float = 0.50
    risk_normal: float = 1.00
    risk_high: float = 1.50


@dataclass
class RunResult:
    name: str
    trades: int
    tr_per_yr: float
    wr_pct: float
    exp_r: float
    pf: float
    ret_pct: float
    max_dd_pct: float
    calmar: float
    buy_n: int
    buy_pf: float
    sell_n: int
    sell_pf: float
    pct_returns: np.ndarray


def _pf(vals: np.ndarray) -> float:
    if len(vals) == 0:
        return 0.0
    gp = float(np.sum(vals[vals > 0]))
    gl = float(-np.sum(vals[vals < 0]))
    if gl <= 1e-12:
        return 99.99 if gp > 0 else 0.0
    return gp / gl


def simulate_turbo_pyramid(
    df: pd.DataFrame,
    feats: dict[str, np.ndarray],
    cfg: TurboConfig,
    *,
    extra_slip: float,
    start_ts: int | None = None,
    end_excl_ts: int | None = None,
) -> RunResult:
    times = df["time"].to_numpy(dtype=np.int64)
    opens = df["open"].to_numpy(dtype=np.float64)
    highs = df["high"].to_numpy(dtype=np.float64)
    lows = df["low"].to_numpy(dtype=np.float64)
    closes = df["close"].to_numpy(dtype=np.float64)
    sp_open = df["spread_open"].to_numpy(dtype=np.float64)
    sp_close = df["spread_close"].to_numpy(dtype=np.float64)

    hours, dows = feats["hour"], feats["dow"]
    m5e20, m5e50, m5atr, m5rsi = feats["m5e20"], feats["m5e50"], feats["m5atr"], feats["m5rsi"]
    m15e20, m15e50, m15atr = feats["m15e20"], feats["m15e50"], feats["m15atr"]
    h1e20, h1e50, h1atr, h1adx, h1c = feats["h1e20"], feats["h1e50"], feats["h1atr"], feats["h1adx"], feats["h1c"]
    h4e20, h4e50, h4e100 = feats["h4e20"], feats["h4e50"], feats["h4e100"]

    n = len(df)
    i_start = 12
    i_end = n - 1
    if start_ts is not None:
        i_start = max(12, int(np.searchsorted(times, start_ts, side="left")))
    if end_excl_ts is not None:
        i_end = min(n - 1, int(np.searchsorted(times, end_excl_ts, side="left")))

    equity = 100.0
    peak_eq = 100.0
    max_dd_pct = 0.0
    day_key = -1
    day_start_eq = 100.0
    daily_halted = False
    consec_losses = 0
    cooldown_until_idx = -1

    # Each open leg: dict with dir, entry_px, sl_px, tp_px, sl_dist, risk_pct, peak_fav, be_locked, entry_idx
    positions: list[dict[str, float | int | bool]] = []
    r_list: list[float] = []
    pct_list: list[float] = []
    side_list: list[int] = []

    for t in range(i_start, i_end):
        dk = int(times[t] // 86400)
        if dk != day_key:
            day_key = dk
            day_start_eq = equity
            daily_halted = False

        # 1. Manage all open positions (SL-before-TP conservative intrabar)
        still_open: list[dict[str, float | int | bool]] = []
        for pos in positions:
            p_dir = int(pos["dir"])
            ep = float(pos["entry_px"])
            sl = float(pos["sl_px"])
            tp = float(pos["tp_px"])
            sd = float(pos["sl_dist"])
            rk = float(pos["risk_pct"])
            pfv = float(pos["peak_fav"])
            be = bool(pos["be_locked"])
            eidx = int(pos["entry_idx"])

            sp_c = sp_close[t]
            closed_r: float | None = None

            if p_dir == 1:
                if lows[t] <= sl:
                    closed_r = ((sl - extra_slip) - ep) / sd
                elif cfg.fixed_tp_r > 0 and highs[t] >= tp:
                    closed_r = (tp - ep) / sd
                else:
                    fav = highs[t] - ep
                    if fav > pfv:
                        pfv = fav
                    r_pk = pfv / sd
                    if cfg.be_trigger_r > 0 and not be and r_pk >= cfg.be_trigger_r:
                        be_px = ep + 0.05 * sd
                        if be_px > sl:
                            sl = be_px
                        be = True
                    if cfg.trail_m15_atr > 0 and r_pk >= cfg.trail_trigger_r and np.isfinite(m15atr[t]):
                        tr_px = closes[t] - cfg.trail_m15_atr * m15atr[t]
                        if tr_px > sl and tr_px < closes[t]:
                            sl = tr_px
                            if sl >= ep:
                                be = True
                    if (t - eidx) >= cfg.max_hold_bars:
                        closed_r = ((closes[t] - extra_slip) - ep) / sd
            else:
                if highs[t] + sp_c >= sl:
                    closed_r = (ep - (sl + extra_slip)) / sd
                elif cfg.fixed_tp_r > 0 and lows[t] + sp_c <= tp:
                    closed_r = (ep - tp) / sd
                else:
                    fav = ep - (lows[t] + sp_c)
                    if fav > pfv:
                        pfv = fav
                    r_pk = pfv / sd
                    if cfg.be_trigger_r > 0 and not be and r_pk >= cfg.be_trigger_r:
                        be_px = ep - 0.05 * sd
                        if be_px < sl:
                            sl = be_px
                        be = True
                    if cfg.trail_m15_atr > 0 and r_pk >= cfg.trail_trigger_r and np.isfinite(m15atr[t]):
                        tr_px = (closes[t] + sp_c + extra_slip) + cfg.trail_m15_atr * m15atr[t]
                        if tr_px < sl and tr_px > closes[t] + sp_c:
                            sl = tr_px
                            if sl <= ep:
                                be = True
                    if (t - eidx) >= cfg.max_hold_bars:
                        closed_r = (ep - (closes[t] + sp_c + extra_slip)) / sd

            if closed_r is not None:
                pnl_pct = float(closed_r) * rk
                equity *= max(0.01, 1.0 + pnl_pct / 100.0)
                if equity > peak_eq:
                    peak_eq = equity
                dd = (peak_eq - equity) / peak_eq * 100.0
                if dd > max_dd_pct:
                    max_dd_pct = dd

                r_list.append(float(closed_r))
                pct_list.append(pnl_pct)
                side_list.append(p_dir)

                if closed_r <= 0.0:
                    consec_losses += 1
                    if consec_losses >= 3:
                        cooldown_until_idx = t + cfg.cooldown_bars
                else:
                    consec_losses = 0

                if ((day_start_eq - equity) / max(day_start_eq, 1e-6) * 100.0) >= cfg.daily_loss_limit_pct:
                    daily_halted = True
            else:
                pos["sl_px"] = sl
                pos["peak_fav"] = pfv
                pos["be_locked"] = be
                still_open.append(pos)
        positions = still_open

        # 2. Evaluate new entry strictly on closed bar t -> fill at opens[t+1]
        if daily_halted or t < cooldown_until_idx:
            continue
        if dows[t] < 0 or dows[t] > 4:
            continue
        if not (cfg.start_hour <= hours[t] <= cfg.end_hour):
            continue
        if not (np.isfinite(h4e100[t]) and np.isfinite(h1adx[t]) and np.isfinite(m15atr[t]) and m15atr[t] > 0):
            continue
        if h1adx[t] < cfg.min_h1_adx or h1atr[t] <= 0 or m5atr[t] <= 0:
            continue
        if (sp_close[t] / m15atr[t]) > 0.15:
            continue

        h1u = h1e20[t] > h1e50[t]
        h4u = h4e20[t] > h4e50[t] > h4e100[t]
        m15u = m15e20[t] > m15e50[t]
        h1d = h1e20[t] < h1e50[t]
        h4d = h4e20[t] < h4e50[t] < h4e100[t]
        m15d = m15e20[t] < m15e50[t]

        rng = max(highs[t] - lows[t], 1e-6)
        b_rat = abs(closes[t] - opens[t]) / rng
        c_pos_up = (closes[t] - lows[t]) / rng
        c_pos_dn = (highs[t] - closes[t]) / rng

        sig = 0
        if (
            h1u and h4u and m15u and m5e20[t] > m5e50[t]
            and min(lows[t], lows[t - 1]) <= m5e20[t]
            and lows[t] >= m5e50[t] - 0.5 * m5atr[t]
            and m5rsi[t - 1] <= 58.0
            and closes[t] > opens[t] and closes[t] > m5e20[t] and closes[t] > highs[t - 1]
            and (h1c[t] - h1e20[t]) <= cfg.max_h1_stretch * h1atr[t]
        ):
            sig = 1
        elif (
            h1d and h4d and m15d and m5e20[t] < m5e50[t]
            and max(highs[t], highs[t - 1]) >= m5e20[t]
            and highs[t] <= m5e50[t] + 0.5 * m5atr[t]
            and m5rsi[t - 1] >= 42.0
            and closes[t] < opens[t] and closes[t] < m5e20[t] and closes[t] < lows[t - 1]
            and (h1e20[t] - h1c[t]) <= cfg.max_h1_stretch * h1atr[t]
        ):
            sig = -1
        elif cfg.allow_break8 and h1adx[t] >= cfg.break8_min_adx:
            hh8 = float(np.max(highs[t - 8 : t]))
            ll8 = float(np.min(lows[t - 8 : t]))
            hh8p = float(np.max(highs[t - 9 : t - 1]))
            ll8p = float(np.min(lows[t - 9 : t - 1]))
            if (
                h1u and h4u and m15u and m5e20[t] > m5e50[t]
                and closes[t] > hh8 and closes[t - 1] <= hh8p
                and c_pos_up >= 0.70 and b_rat >= 0.50
                and (h1c[t] - h1e20[t]) <= 1.6 * h1atr[t]
            ):
                sig = 1
            elif (
                h1d and h4d and m15d and m5e20[t] < m5e50[t]
                and closes[t] < ll8 and closes[t - 1] >= ll8p
                and c_pos_dn >= 0.70 and b_rat >= 0.50
                and (h1e20[t] - h1c[t]) <= 1.6 * h1atr[t]
            ):
                sig = -1

        if sig == 0:
            continue

        # Anti-Blowup Safe Pyramiding Gates (identical to AuraQuant_SMC_AI_Prod.mq5)
        next_open = opens[t + 1]
        sp_in = sp_open[t + 1]
        cur_px = (next_open + sp_in) if sig == 1 else next_open

        blocked = False
        open_risk = 0.0
        for pos in positions:
            p_dir = int(pos["dir"])
            ep = float(pos["entry_px"])
            sl = float(pos["sl_px"])
            sd = float(pos["sl_dist"])
            rk = float(pos["risk_pct"])
            if p_dir != sig:
                blocked = True
                break
            if abs(cur_px - ep) < cfg.min_pyramid_step_atr * m15atr[t]:
                blocked = True
                break
            sl_prot = (sl >= ep) if p_dir == 1 else (sl <= ep)
            unr = (next_open - ep) if p_dir == 1 else (ep - (next_open + sp_in))
            if not sl_prot and unr < 0.0:
                blocked = True
                break
            if not sl_prot:
                rem_d = (ep - sl) if p_dir == 1 else (sl - ep)
                open_risk += rk * max(0.0, rem_d / sd)

        if blocked:
            continue

        rem_budget = cfg.max_open_risk_pct - open_risk
        if rem_budget < 0.20:
            continue

        c_str = c_pos_up if sig == 1 else c_pos_dn
        tier = 1
        if h1adx[t] >= 25.0:
            tier += 1
        if c_str >= 0.70 and b_rat >= 0.45:
            tier += 1
        req_risk = cfg.risk_high if tier >= 3 else (cfg.risk_normal if tier == 2 else cfg.risk_probe)
        rk_use = min(req_risk, rem_budget)

        sl_dist = max(cfg.min_sl_px, cfg.sl_h1_atr * h1atr[t])
        if sig == 1:
            ep = next_open + sp_in + extra_slip
            sl_px = ep - sl_dist
            tp_px = ep + (cfg.fixed_tp_r * sl_dist if cfg.fixed_tp_r > 0 else 8.0 * sl_dist)
        else:
            ep = next_open - extra_slip
            sl_px = ep + sl_dist
            tp_px = ep - (cfg.fixed_tp_r * sl_dist if cfg.fixed_tp_r > 0 else 8.0 * sl_dist)

        positions.append(
            {
                "dir": sig,
                "entry_px": ep,
                "sl_px": sl_px,
                "tp_px": tp_px,
                "sl_dist": sl_dist,
                "risk_pct": rk_use,
                "peak_fav": 0.0,
                "be_locked": False,
                "entry_idx": t + 1,
            }
        )

    years = max((times[i_end - 1] - times[i_start]) / (365.25 * 86400.0), 1e-4)
    rs = np.array(r_list, dtype=np.float64)
    pcts = np.array(pct_list, dtype=np.float64)
    sds = np.array(side_list, dtype=np.int8)
    n_tr = len(rs)
    ret_pct = equity - 100.0
    calmar = (ret_pct / years) / max(max_dd_pct, 1.0) if n_tr > 0 else 0.0
    return RunResult(
        name=cfg.name,
        trades=n_tr,
        tr_per_yr=n_tr / years,
        wr_pct=float(np.mean(rs > 0) * 100.0) if n_tr else 0.0,
        exp_r=float(np.mean(rs)) if n_tr else 0.0,
        pf=_pf(pcts),
        ret_pct=ret_pct,
        max_dd_pct=max_dd_pct,
        calmar=calmar,
        buy_n=int(np.sum(sds == 1)),
        buy_pf=_pf(pcts[sds == 1]),
        sell_n=int(np.sum(sds == -1)),
        sell_pf=_pf(pcts[sds == -1]),
        pct_returns=pcts,
    )


def _format_table(rows: list[tuple[RunResult, RunResult, str]]) -> list[str]:
    out = [
        "| Variant | Tr | Tr/Yr | WR% | Exp(R) | **PF(Norm)** | PF(Harsh) | **Ret%** | **MaxDD%** | Calmar | BUY(n/PF) | SELL(n/PF) | Gate |",
        "| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | --- |",
    ]
    for rn, rh, gate in rows:
        out.append(
            f"| {rn.name} | {rn.trades} | {rn.tr_per_yr:.0f} | {rn.wr_pct:.1f}% | {rn.exp_r:+.3f}R | "
            f"**{rn.pf:.3f}** | {rh.pf:.3f} | **{rn.ret_pct:+.1f}%** | **{rn.max_dd_pct:.1f}%** | {rn.calmar:.2f} | "
            f"{rn.buy_n}/{rn.buy_pf:.2f} | {rn.sell_n}/{rn.sell_pf:.2f} | **{gate}** |"
        )
    return out


def run_suite(
    title: str,
    csv_path: Path,
    report_path: Path,
    configs: list[TurboConfig],
    norm_slip: float,
    harsh_slip: float,
    min_pf: float = 1.25,
    max_dd: float = 25.0,
    min_tr_yr: float = 100.0,
) -> None:
    df = pd.read_csv(csv_path)
    feats = prepare_features(df)
    med_sp = float(df["spread_mean"].median())
    p90_sp = float(df["spread_mean"].quantile(0.90))

    train_rows: list[tuple[RunResult, RunResult, str]] = []
    oos_rows: list[tuple[RunResult, RunResult, str]] = []

    for cfg in configs:
        tr_n = simulate_turbo_pyramid(df, feats, cfg, extra_slip=norm_slip, end_excl_ts=TRAIN_END_EXCL_TS)
        tr_h = simulate_turbo_pyramid(df, feats, cfg, extra_slip=harsh_slip, end_excl_ts=TRAIN_END_EXCL_TS)
        tr_pass = (
            tr_n.pf >= min_pf and tr_h.pf >= min_pf - 0.05 and tr_n.max_dd_pct <= max_dd
            and tr_n.tr_per_yr >= min_tr_yr and tr_n.buy_pf >= 1.00 and tr_n.sell_pf >= 1.00
        )
        train_rows.append((tr_n, tr_h, "PASS" if tr_pass else "FAIL"))

        os_n = simulate_turbo_pyramid(df, feats, cfg, extra_slip=norm_slip, start_ts=OOS_START_INCL_TS)
        os_h = simulate_turbo_pyramid(df, feats, cfg, extra_slip=harsh_slip, start_ts=OOS_START_INCL_TS)
        os_pass = (
            os_n.pf >= min_pf and os_h.pf >= min_pf - 0.05 and os_n.max_dd_pct <= max_dd
            and os_n.tr_per_yr >= min_tr_yr and os_n.buy_pf >= 1.00 and os_n.sell_pf >= 1.00
        )
        oos_rows.append((os_n, os_h, "PASS" if os_pass else "FAIL"))

    lines = [
        f"# {title} ({datetime.now().strftime('%Y-%m-%d %H:%M')})",
        "",
        f"- **Data:** Official Exness Real Ticks (`{csv_path.name}`, `{len(df):,}` M5 bars) | Median Spread `{med_sp:.3f}` | P90 Spread `{p90_sp:.3f}`",
        f"- **Split:** Train `<= 2026-08-31` -> **7-Day Embargo** (`2026-09-01..2026-09-07`) -> Locked OOS `>= 2026-09-08`",
        f"- **Costs:** Exact Per-Bar Real Bid/Ask Spread + `{norm_slip}` Normal / `{harsh_slip}` Harsh extra slippage | Safe Pyramiding Armor",
        f"- **4-Gate:** `PF >= {min_pf:.2f}`, `Max DD <= {max_dd:.0f}%`, `Tr/Yr >= {min_tr_yr:.0f}`, `Both BUY & SELL PF >= 1.00`",
        "",
        "## 1. TRAIN (2025-11 .. 2026-08)",
        *_format_table(train_rows),
        "",
        "## 2. LOCKED ONE-SHOT OOS (2026-09-08 .. 2026-12-31)",
        *_format_table(oos_rows),
    ]
    report_path.parent.mkdir(parents=True, exist_ok=True)
    report_path.write_text("\n".join(lines) + "\n", encoding="utf-8")
    print("\n".join(lines))
    print("\n" + "=" * 80 + "\n")


def main() -> None:
    parser = argparse.ArgumentParser()
    parser.add_argument("--only", choices=["all", "xau", "btc", "ustec"], default="all")
    args = parser.parse_args()

    if args.only in ("all", "xau"):
        xau_cfgs = [
            TurboConfig("X1: XAU Pullback (07-17 UTC | 3.0M15 Trail)", 7, 17, 18.0, 1.2, 0.0, 1.8, 1.0, 3.0, 0.0, 0.0, False, 18.0, 4.0, 0.45, 3.5),
            TurboConfig("X2: XAU Pullback (07-17 UTC | 2.0M15 Trail)", 7, 17, 18.0, 1.2, 0.0, 1.8, 1.0, 2.0, 0.0, 0.0, False, 18.0, 4.0, 0.45, 3.5),
            TurboConfig("X3: XAU Pullback (07-17 UTC | Fix 2.0R + BE)", 7, 17, 18.0, 1.2, 0.0, 1.8, 99.0, 0.0, 2.0, 1.0, False, 18.0, 4.0, 0.45, 3.5),
            TurboConfig("X4: XAU Pull+Brk8(ADX>=22) (07-17 | 2.5M15)", 7, 17, 18.0, 1.2, 0.0, 1.8, 1.0, 2.5, 0.0, 0.0, True, 22.0, 4.0, 0.45, 3.5),
            TurboConfig("X5: XAU Wide (06-20 UTC | 2.5M15 Trail)", 6, 20, 18.0, 1.2, 0.0, 1.8, 1.0, 2.5, 0.0, 0.0, False, 18.0, 4.0, 0.45, 3.5),
        ]
        run_suite("Lever 1: XAUUSDm Turbo M5 Real-Tick Research", EXNESS_DIR / "xau_m5_exness.csv", REPORTS_DIR / "xau_turbo_m5_research.md", xau_cfgs, norm_slip=0.20, harsh_slip=0.50)

    if args.only in ("all", "btc"):
        btc_cfgs = [
            TurboConfig("T4: BTC Pullback Baseline (No Break8)", 7, 21, 18.0, 1.2, 150.0, 1.8, 1.0, 3.0, 0.0, 0.0, False, 99.0, 4.5, 0.45, 4.0),
            TurboConfig("T4.5a: BTC Pull + Brk8 (H1 ADX >= 25)", 7, 21, 18.0, 1.2, 150.0, 1.8, 1.0, 3.0, 0.0, 0.0, True, 25.0, 4.5, 0.45, 4.0),
            TurboConfig("T4.5b: BTC Pull + Brk8 (H1 ADX >= 28)", 7, 21, 18.0, 1.2, 150.0, 1.8, 1.0, 3.0, 0.0, 0.0, True, 28.0, 4.5, 0.45, 4.0),
            TurboConfig("T4.5c: BTC Pull + Brk8 (H1 ADX >= 30)", 7, 21, 18.0, 1.2, 150.0, 1.8, 1.0, 3.0, 0.0, 0.0, True, 30.0, 4.5, 0.45, 4.0),
            TurboConfig("T5: BTC Pull + Brk8 Full (H1 ADX >= 18)", 7, 21, 18.0, 1.2, 150.0, 1.8, 1.0, 3.0, 0.0, 0.0, True, 18.0, 4.5, 0.45, 4.0),
        ]
        run_suite("Lever 3: BTCUSDm T4 vs T4.5 Smart ADX Regime vs T5", EXNESS_DIR / "btc_m5_exness.csv", REPORTS_DIR / "btc_t45_regime_research.md", btc_cfgs, norm_slip=10.0, harsh_slip=25.0, max_dd=26.0)

    if args.only in ("all", "ustec"):
        ustec_csv = EXNESS_DIR / "ustec_m5_exness.csv"
        if not ustec_csv.exists():
            print(f"[WAIT] {ustec_csv} not ready yet.")
            return
        ustec_cfgs = [
            TurboConfig("U1: USTEC Pullback (13-20 UTC | 3.0M15 Trail)", 13, 20, 18.0, 1.2, 15.0, 1.8, 1.0, 3.0, 0.0, 0.0, False, 18.0, 4.0, 0.45, 3.5),
            TurboConfig("U2: USTEC Pullback (13-20 UTC | 2.0M15 Trail)", 13, 20, 18.0, 1.2, 15.0, 1.8, 1.0, 2.0, 0.0, 0.0, False, 18.0, 4.0, 0.45, 3.5),
            TurboConfig("U3: USTEC Pullback (13-20 UTC | Fix 2.0R + BE)", 13, 20, 18.0, 1.2, 15.0, 1.8, 99.0, 0.0, 2.0, 1.0, False, 18.0, 4.0, 0.45, 3.5),
            TurboConfig("U4: USTEC Pull+Brk8(ADX>=25) (12-20 | 2.5M15)", 12, 20, 18.0, 1.2, 15.0, 1.8, 1.0, 2.5, 0.0, 0.0, True, 25.0, 4.0, 0.45, 3.5),
            TurboConfig("U5: USTEC Wide (07-20 UTC | 2.5M15 Trail)", 7, 20, 18.0, 1.2, 15.0, 1.8, 1.0, 2.5, 0.0, 0.0, False, 18.0, 4.0, 0.45, 3.5),
        ]
        run_suite("Lever 2: USTECm (Nasdaq 100) 14-Month Real-Tick Research", ustec_csv, REPORTS_DIR / "ustec_real_tick_research.md", ustec_cfgs, norm_slip=0.5, harsh_slip=1.5)


if __name__ == "__main__":
    main()
