"""Calibrated LightGBM + Exact TreeSHAP Engine for M5/M15/H1/D1 SMC Trading (XAUUSDm & BTCUSDm).

STRICT ZERO-LEAKAGE PIPELINE:
- Features built strictly from closed M15 base bars + causal M5/H1/D1 HTF lookups
  (`t_htf + htf_sec <= t_base + base_sec`).
- Triple-Barrier labels (`TP = 1.8R` vs `SL = 1.0R`, real spread + slippage).
- 3-way Chronological Split with Embargo:
    Train (60%) -> Embargo -> Calibration (20%, Isotonic Regression) -> Embargo -> OOS Test (20%)
- Exact Lundberg TreeSHAP via LightGBM native `pred_contrib=True` so every live AI verdict
  receives calibrated probabilities + top signed TreeSHAP feature drivers (zero hallucination).
"""

from __future__ import annotations

from dataclasses import dataclass
from pathlib import Path
from typing import Any

import joblib
import lightgbm as lgb
import numpy as np
import pandas as pd
from sklearn.isotonic import IsotonicRegression
from sklearn.metrics import brier_score_loss

from src.ml.indicators import mt5_adx, mt5_atr, mt5_ema, mt5_rsi
from src.smc.detector import compute_smc_series

SMC_FEATURE_NAMES: tuple[str, ...] = (
    "m15_bos_dir",
    "m15_ob_dir",
    "m15_ob_dist_atr",
    "m15_ob_retest",
    "m15_ob_confirm",
    "m15_fvg_dir",
    "m15_fvg_dist_atr",
    "m15_fvg_in_zone",
    "m5_bos_dir",
    "m5_ob_confirm",
    "m5_fvg_dir",
    "m15_ema_bias",
    "m15_ema_dist_atr",
    "m15_rsi14",
    "m15_adx14",
    "m15_atr_ratio",
    "m15_body_ratio",
    "m15_close_pos",
    "h1_ema_bias",
    "h1_adx14",
    "h1_stretch_atr",
    "d1_ema_bias",
    "spread_atr_ratio",
    "hour_sin",
    "hour_cos",
    "smc_confluence",
)


@dataclass(frozen=True)
class CalibratedPrediction:
    prob_sell: float
    prob_hold: float
    prob_buy: float
    predicted_action: str   # BUY / SELL / HOLD
    confidence: float       # max(prob_buy, prob_sell) if directional else prob_hold
    top_shap: list[tuple[str, float]]  # [(feature_name, signed_shap_contribution), ...]


@dataclass(frozen=True)
class SMCCalibrationReport:
    symbol: str
    train_bars: int
    cal_bars: int
    oos_bars: int
    brier_raw_buy: float
    brier_cal_buy: float
    brier_raw_sell: float
    brier_cal_sell: float
    oos_trades: int
    oos_win_rate_pct: float
    oos_expectancy_r: float
    oos_pf: float
    oos_total_r: float
    oos_max_dd_r: float


def resample_ohlc(df: pd.DataFrame, bar_seconds: int) -> pd.DataFrame:
    """Strictly causal aggregation of lower-TF bars into M15/H1/D1 BID OHLC + spread."""
    if df.empty:
        return pd.DataFrame(columns=["time", "open", "high", "low", "close", "spread_open", "spread_mean"])
    tmp = df.copy()
    tmp["bucket"] = (tmp["time"].astype(np.int64) // int(bar_seconds)) * int(bar_seconds)
    agg_dict: dict[str, tuple[str, str]] = {
        "open": ("open", "first"),
        "high": ("high", "max"),
        "low": ("low", "min"),
        "close": ("close", "last"),
    }
    if "spread_open" in tmp.columns:
        agg_dict["spread_open"] = ("spread_open", "first")
    if "spread_close" in tmp.columns:
        agg_dict["spread_close"] = ("spread_close", "last")
    if "spread_mean" in tmp.columns:
        agg_dict["spread_mean"] = ("spread_mean", "mean")
    out = tmp.groupby("bucket", as_index=False).agg(**agg_dict).rename(columns={"bucket": "time"})
    return out.sort_values("time").reset_index(drop=True)


def _causal_align(base_close_times: np.ndarray, other_close_times: np.ndarray, values: np.ndarray, default: float = 0.0) -> np.ndarray:
    out = np.full(len(base_close_times), default, dtype=np.float64)
    if len(other_close_times) == 0:
        return out
    idxs = np.searchsorted(other_close_times, base_close_times, side="right") - 1
    valid = idxs >= 0
    out[valid] = values[idxs[valid]]
    return out


def build_smc_feature_matrix(
    *,
    m5_df: pd.DataFrame,
    m15_df: pd.DataFrame,
    h1_df: pd.DataFrame,
    d1_df: pd.DataFrame,
) -> tuple[np.ndarray, dict[str, np.ndarray]]:
    """Build strictly causal 26-feature SMC + MTF matrix aligned to M15 closed bars."""
    times = m15_df["time"].to_numpy(dtype=np.int64)
    opens = m15_df["open"].to_numpy(dtype=np.float64)
    highs = m15_df["high"].to_numpy(dtype=np.float64)
    lows = m15_df["low"].to_numpy(dtype=np.float64)
    closes = m15_df["close"].to_numpy(dtype=np.float64)
    n = len(closes)

    sp_open = (
        m15_df["spread_open"].to_numpy(dtype=np.float64)
        if "spread_open" in m15_df.columns
        else np.full(n, 0.0, dtype=np.float64)
    )
    sp_mean = (
        m15_df["spread_mean"].to_numpy(dtype=np.float64)
        if "spread_mean" in m15_df.columns
        else sp_open.copy()
    )

    m15_smc = compute_smc_series(m15_df)
    m5_smc = compute_smc_series(m5_df) if len(m5_df) >= 30 else None

    m15_atr14 = np.maximum(m15_smc["atr14"], 1e-6)
    m15_atr50 = np.maximum(mt5_atr(highs, lows, closes, 50), 1e-6)
    m15_e20 = mt5_ema(closes, 20)
    m15_e50 = mt5_ema(closes, 50)
    m15_rsi = mt5_rsi(closes, 14)
    m15_adx, _, _ = mt5_adx(highs, lows, closes, 14)

    base_ct = times + 900

    # Causal M5 latest closed bar alignment onto M15 close
    if m5_smc is not None:
        m5_ct = m5_df["time"].to_numpy(dtype=np.int64) + 300
        m5_bos = _causal_align(base_ct, m5_ct, m5_smc["bos_dir"].astype(np.float64))
        m5_obc = _causal_align(base_ct, m5_ct, m5_smc["ob_confirm"].astype(np.float64))
        m5_fvg = _causal_align(base_ct, m5_ct, m5_smc["fvg_dir"].astype(np.float64))
    else:
        m5_bos = np.zeros(n)
        m5_obc = np.zeros(n)
        m5_fvg = np.zeros(n)

    # Causal H1 alignment
    h1_ct = h1_df["time"].to_numpy(dtype=np.int64) + 3600
    h1_c = h1_df["close"].to_numpy(dtype=np.float64)
    h1_h = h1_df["high"].to_numpy(dtype=np.float64)
    h1_l = h1_df["low"].to_numpy(dtype=np.float64)
    h1_e20 = mt5_ema(h1_c, 20)
    h1_e50 = mt5_ema(h1_c, 50)
    h1_atr = np.maximum(mt5_atr(h1_h, h1_l, h1_c, 14), 1e-6)
    h1_adx_raw, _, _ = mt5_adx(h1_h, h1_l, h1_c, 14)

    h1_bias_raw = np.where(h1_e20 > h1_e50, 1.0, np.where(h1_e20 < h1_e50, -1.0, 0.0))
    h1_stretch_raw = np.clip((h1_c - h1_e20) / h1_atr, -5.0, 5.0)
    h1_bias = _causal_align(base_ct, h1_ct, h1_bias_raw)
    h1_adx = _causal_align(base_ct, h1_ct, h1_adx_raw)
    h1_stretch = _causal_align(base_ct, h1_ct, h1_stretch_raw)
    h1_atr_m15 = _causal_align(base_ct, h1_ct, h1_atr, default=np.nan)

    # Causal D1 alignment
    if len(d1_df) >= 25:
        d1_ct = d1_df["time"].to_numpy(dtype=np.int64) + 86400
        d1_c = d1_df["close"].to_numpy(dtype=np.float64)
        d1_e10 = mt5_ema(d1_c, 10)
        d1_e20 = mt5_ema(d1_c, 20)
        d1_bias_raw = np.where(d1_e10 > d1_e20, 1.0, np.where(d1_e10 < d1_e20, -1.0, 0.0))
        d1_bias = _causal_align(base_ct, d1_ct, d1_bias_raw)
    else:
        d1_bias = h1_bias.copy()

    # OB & FVG distances normalized by M15 ATR
    ob_mid = 0.5 * (m15_smc["ob_low"] + m15_smc["ob_high"])
    ob_dist = np.where(np.isfinite(ob_mid), np.clip((closes - ob_mid) / m15_atr14, -6.0, 6.0), 0.0)
    fvg_mid = 0.5 * (m15_smc["fvg_low"] + m15_smc["fvg_high"])
    fvg_dist = np.where(np.isfinite(fvg_mid), np.clip((closes - fvg_mid) / m15_atr14, -6.0, 6.0), 0.0)

    rng = np.maximum(highs - lows, 1e-6)
    body_ratio = np.abs(closes - opens) / rng
    close_pos = (closes - lows) / rng
    m15_bias = np.where(m15_e20 > m15_e50, 1.0, np.where(m15_e20 < m15_e50, -1.0, 0.0))
    m15_ema_dist = np.clip((closes - m15_e20) / m15_atr14, -5.0, 5.0)
    atr_ratio = np.clip(m15_atr14 / m15_atr50, 0.2, 4.0)
    sp_atr_ratio = np.clip(sp_mean / m15_atr14, 0.0, 1.0)

    dt = pd.to_datetime(times, unit="s", utc=True)
    hrs = dt.hour.to_numpy(dtype=np.float64)
    hour_sin = np.sin(2.0 * np.pi * hrs / 24.0)
    hour_cos = np.cos(2.0 * np.pi * hrs / 24.0)

    bos_f = m15_smc["bos_dir"].astype(np.float64)
    ob_f = m15_smc["ob_dir"].astype(np.float64)
    fvg_f = m15_smc["fvg_dir"].astype(np.float64)
    confluence = (
        0.30 * h1_bias
        + 0.20 * d1_bias
        + 0.20 * bos_f
        + 0.15 * ob_f
        + 0.15 * fvg_f
    )

    X = np.column_stack(
        [
            bos_f,
            ob_f,
            ob_dist,
            m15_smc["ob_retest"].astype(np.float64),
            m15_smc["ob_confirm"].astype(np.float64),
            fvg_f,
            fvg_dist,
            m15_smc["fvg_in_zone"].astype(np.float64),
            m5_bos,
            m5_obc,
            m5_fvg,
            m15_bias,
            m15_ema_dist,
            m15_rsi,
            m15_adx,
            atr_ratio,
            body_ratio,
            close_pos,
            h1_bias,
            h1_adx,
            h1_stretch,
            d1_bias,
            sp_atr_ratio,
            hour_sin,
            hour_cos,
            confluence,
        ]
    ).astype(np.float64)
    X = np.nan_to_num(X, nan=0.0, posinf=0.0, neginf=0.0)

    ctx = {
        "time": times,
        "open": opens,
        "high": highs,
        "low": lows,
        "close": closes,
        "spread_open": sp_open,
        "spread_mean": sp_mean,
        "m15_atr14": m15_atr14,
        "h1_atr14": h1_atr_m15,
        "h1_bias": h1_bias,
        "d1_bias": d1_bias,
        "m15_smc": m15_smc,
    }
    return X, ctx


def _build_triple_barrier_labels(
    ctx: dict[str, np.ndarray],
    *,
    sl_atr_mult: float = 1.5,
    tp_r: float = 1.8,
    horizon: int = 32,
    extra_slip: float = 0.0,
) -> np.ndarray:
    """Strictly forward-simulated 3-class labels (0=SELL win, 1=HOLD, 2=BUY win) with real spread."""
    opens = ctx["open"]
    highs = ctx["high"]
    lows = ctx["low"]
    atr = ctx["m15_atr14"]
    sp_o = ctx["spread_open"]
    sp_m = ctx["spread_mean"]
    n = len(opens)
    y = np.ones(n, dtype=np.int32)  # default HOLD (1)

    for t in range(60, n - horizon - 2):
        sl_d = sl_atr_mult * float(atr[t])
        if sl_d <= 1e-6:
            continue
        tp_d = tp_r * sl_d
        idx = t + 1
        sp_entry = max(0.0, float(sp_o[idx]))
        half_s = 0.5 * extra_slip

        # Evaluate BUY barrier from opens[t+1] + spread
        b_fill = float(opens[idx]) + sp_entry + half_s
        b_sl = b_fill - sl_d
        b_tp = b_fill + tp_d
        b_win = False
        for j in range(idx, min(n, idx + horizon)):
            if float(lows[j]) - half_s <= b_sl:
                break
            if float(highs[j]) - half_s >= b_tp:
                b_win = True
                break

        # Evaluate SELL barrier from opens[t+1]
        s_fill = float(opens[idx]) - half_s
        s_sl = s_fill + sl_d
        s_tp = s_fill - tp_d
        s_win = False
        for j in range(idx, min(n, idx + horizon)):
            spj = max(0.0, float(sp_m[j]))
            if float(highs[j]) + spj + half_s >= s_sl:
                break
            if float(lows[j]) + spj + half_s <= s_tp:
                s_win = True
                break

        if b_win and not s_win:
            y[t] = 2
        elif s_win and not b_win:
            y[t] = 0
        else:
            y[t] = 1
    return y


class SMCCalibratedModel:
    """Calibrated 3-class LightGBM + Exact TreeSHAP predictor."""

    def __init__(
        self,
        *,
        symbol: str,
        model: lgb.LGBMClassifier,
        calibrators: list[IsotonicRegression],
        feature_names: tuple[str, ...] = SMC_FEATURE_NAMES,
        meta: dict[str, Any] | None = None,
    ) -> None:
        self.symbol = symbol
        self.model = model
        self.calibrators = calibrators  # [cal_sell, cal_hold, cal_buy]
        self.feature_names = feature_names
        self.meta = meta or {}

    def predict_calibrated_probs(self, X: np.ndarray) -> np.ndarray:
        raw = self.model.predict_proba(X)
        cal = np.zeros_like(raw, dtype=np.float64)
        for c in range(3):
            cal[:, c] = np.clip(self.calibrators[c].predict(raw[:, c]), 0.001, 0.999)
        row_sums = np.maximum(cal.sum(axis=1, keepdims=True), 1e-9)
        return cal / row_sums

    def predict_with_shap(self, x_row: np.ndarray) -> CalibratedPrediction:
        """Predict single bar with calibrated probabilities + exact Lundberg TreeSHAP drivers."""
        X1 = np.asarray(x_row, dtype=np.float64).reshape(1, -1)
        probs = self.predict_calibrated_probs(X1)[0]
        p_sell, p_hold, p_buy = float(probs[0]), float(probs[1]), float(probs[2])

        # Choose target class for TreeSHAP explanation (class 2=BUY or class 0=SELL)
        if p_buy >= p_sell and p_buy >= p_hold:
            action = "BUY"
            cls_idx = 2
            conf = p_buy
        elif p_sell > p_buy and p_sell >= p_hold:
            action = "SELL"
            cls_idx = 0
            conf = p_sell
        else:
            action = "HOLD"
            cls_idx = 2 if p_buy >= p_sell else 0
            conf = max(p_buy, p_sell)

        # Exact TreeSHAP via LightGBM native pred_contrib=True
        # Shape for multiclass (3 classes, F features): (1, 3 * (F + 1))
        n_f = len(self.feature_names)
        contrib = self.model.booster_.predict(X1, pred_contrib=True)[0]
        stride = n_f + 1
        cls_shap = contrib[cls_idx * stride : cls_idx * stride + n_f]
        top_idx = np.argsort(np.abs(cls_shap))[::-1][:3]
        top_shap = [(self.feature_names[i], round(float(cls_shap[i]), 4)) for i in top_idx]

        return CalibratedPrediction(
            prob_sell=round(p_sell, 4),
            prob_hold=round(p_hold, 4),
            prob_buy=round(p_buy, 4),
            predicted_action=action,
            confidence=round(conf, 4),
            top_shap=top_shap,
        )

    def save(self, path: Path) -> None:
        path.parent.mkdir(parents=True, exist_ok=True)
        joblib.dump(
            {
                "symbol": self.symbol,
                "model": self.model,
                "calibrators": self.calibrators,
                "feature_names": self.feature_names,
                "meta": self.meta,
            },
            path,
        )

    @classmethod
    def load(cls, path: Path) -> "SMCCalibratedModel":
        blob = joblib.load(path)
        return cls(
            symbol=blob["symbol"],
            model=blob["model"],
            calibrators=blob["calibrators"],
            feature_names=tuple(blob["feature_names"]),
            meta=blob.get("meta", {}),
        )


def train_and_validate_smc_ml(
    *,
    symbol: str,
    m5_df: pd.DataFrame,
    extra_slip: float = 0.0,
    min_prob_threshold: float = 0.42,
    save_path: Path | None = None,
) -> tuple[SMCCalibratedModel, SMCCalibrationReport]:
    """Chronologically Train -> Calibrate (Isotonic) -> OOS Validate with BE+1.0R & ATR Trail+1.2R."""
    m15_df = resample_ohlc(m5_df, 900)
    h1_df = resample_ohlc(m5_df, 3600)
    d1_df = resample_ohlc(m5_df, 86400)

    X, ctx = build_smc_feature_matrix(m5_df=m5_df, m15_df=m15_df, h1_df=h1_df, d1_df=d1_df)
    y = _build_triple_barrier_labels(ctx, sl_atr_mult=1.5, tp_r=1.8, horizon=32, extra_slip=extra_slip)

    # Valid range after warmup & before tail horizon
    start_i = 120
    end_i = len(y) - 36
    total_n = end_i - start_i
    embargo = 48

    tr_end = start_i + int(total_n * 0.60)
    cal_start = tr_end + embargo
    cal_end = start_i + int(total_n * 0.80)
    oos_start = cal_end + embargo

    model = lgb.LGBMClassifier(
        objective="multiclass",
        num_class=3,
        n_estimators=180,
        learning_rate=0.04,
        num_leaves=15,
        max_depth=4,
        min_child_samples=45,
        subsample=0.80,
        colsample_bytree=0.80,
        reg_alpha=1.0,
        reg_lambda=2.0,
        random_state=42,
        verbose=-1,
        n_jobs=-1,
    )
    model.fit(X[start_i:tr_end], y[start_i:tr_end])

    # Strictly held-out chronological Isotonic Calibration
    raw_cal = model.predict_proba(X[cal_start:cal_end])
    y_cal = y[cal_start:cal_end]
    calibrators: list[IsotonicRegression] = []
    for c in range(3):
        iso = IsotonicRegression(out_of_bounds="clip")
        iso.fit(raw_cal[:, c], (y_cal == c).astype(np.float64))
        calibrators.append(iso)

    wrapped = SMCCalibratedModel(symbol=symbol, model=model, calibrators=calibrators)

    # Measure calibration improvement (Brier Score) strictly on OOS
    X_oos = X[oos_start:end_i]
    y_oos = y[oos_start:end_i]
    raw_oos = model.predict_proba(X_oos)
    cal_oos = wrapped.predict_calibrated_probs(X_oos)

    b_raw_buy = float(brier_score_loss((y_oos == 2).astype(int), raw_oos[:, 2]))
    b_cal_buy = float(brier_score_loss((y_oos == 2).astype(int), cal_oos[:, 2]))
    b_raw_sell = float(brier_score_loss((y_oos == 0).astype(int), raw_oos[:, 0]))
    b_cal_sell = float(brier_score_loss((y_oos == 0).astype(int), cal_oos[:, 0]))

    # Realistic OOS trade simulation honoring exact user spec:
    # - Hard SL + Hard TP (R:R >= 1.8), Spread/ATR <= 0.15
    # - Breakeven at +1.0R
    # - ATR Trailing Stop at +1.2R with 1.2x M15 ATR
    opens, highs, lows, closes = ctx["open"], ctx["high"], ctx["low"], ctx["close"]
    atr = ctx["m15_atr14"]
    sp_o, sp_m = ctx["spread_open"], ctx["spread_mean"]
    smc = ctx["m15_smc"]
    h1_bias = ctx["h1_bias"]

    r_list: list[float] = []
    nxt = oos_start
    half_s = 0.5 * extra_slip

    for t in range(oos_start, end_i - 2):
        if t < nxt:
            continue
        a = float(atr[t])
        if a <= 1e-6 or (float(sp_m[t]) / a) > 0.15:
            continue

        k = t - oos_start
        p_sell, _, p_buy = float(cal_oos[k, 0]), float(cal_oos[k, 1]), float(cal_oos[k, 2])
        bos = int(smc["bos_dir"][t])
        h1b = float(h1_bias[t])

        direction = 0
        if p_buy >= min_prob_threshold and p_buy > p_sell + 0.05 and h1b > 0 and bos >= 0:
            direction = 1
        elif p_sell >= min_prob_threshold and p_sell > p_buy + 0.05 and h1b < 0 and bos <= 0:
            direction = -1
        if direction == 0:
            continue

        idx = t + 1
        sl_d = 1.5 * a
        tp_d = 1.8 * sl_d  # R:R = 1.8 (>= 1.5 hard floor)
        sp_e = max(0.0, float(sp_o[idx]))
        fill = (float(opens[idx]) + sp_e + half_s) if direction > 0 else (float(opens[idx]) - half_s)
        cur_sl = (fill - sl_d) if direction > 0 else (fill + sl_d)
        tp_px = (fill + tp_d) if direction > 0 else (fill - tp_d)

        pk_fav = 0.0
        end_j = min(len(opens) - 1, idx + 48)
        ex_j = end_j
        ex_px = (float(closes[end_j]) - half_s) if direction > 0 else (float(closes[end_j]) + float(sp_m[end_j]) + half_s)
        for j in range(idx, end_j + 1):
            hj, lj, cj, spj, aj = float(highs[j]), float(lows[j]), float(closes[j]), float(sp_m[j]), max(float(atr[j]), 1e-6)
            if direction > 0:
                if lj - half_s <= cur_sl:
                    ex_j, ex_px = j, cur_sl
                    break
                if hj - half_s >= tp_px:
                    ex_j, ex_px = j, tp_px
                    break
                fav = hj - fill
            else:
                if hj + spj + half_s >= cur_sl:
                    ex_j, ex_px = j, cur_sl
                    break
                if lj + spj + half_s <= tp_px:
                    ex_j, ex_px = j, tp_px
                    break
                fav = fill - (lj + spj)
            if fav > pk_fav:
                pk_fav = fav
            r_pk = pk_fav / sl_d
            # Breakeven @ +1.0R
            if r_pk >= 1.0:
                be = (fill + 0.05 * sl_d) if direction > 0 else (fill - 0.05 * sl_d)
                if direction > 0 and be > cur_sl and be < cj:
                    cur_sl = be
                elif direction < 0 and be < cur_sl and be > (cj + spj):
                    cur_sl = be
            # ATR Trailing Stop @ +1.2R (1.2x M15 ATR)
            if r_pk >= 1.2:
                cand = (cj - 1.2 * aj) if direction > 0 else ((cj + spj) + 1.2 * aj)
                if direction > 0 and cand > cur_sl and cand < cj:
                    cur_sl = cand
                elif direction < 0 and cand < cur_sl and cand > (cj + spj):
                    cur_sl = cand

        r_val = ((ex_px - fill) if direction > 0 else (fill - ex_px)) / sl_d
        r_list.append(float(r_val))
        nxt = ex_j + 1

    r_arr = np.array(r_list, dtype=np.float64)
    if len(r_arr) > 0:
        wins = r_arr[r_arr > 0]
        losses = r_arr[r_arr <= 0]
        gw = float(np.sum(wins))
        gl = float(np.abs(np.sum(losses)))
        pf = (gw / gl) if gl > 1e-9 else (99.99 if gw > 0 else 0.0)
        cum = np.cumsum(r_arr)
        peaks = np.maximum.accumulate(np.insert(cum, 0, 0.0))[1:]
        max_dd = float(np.max(peaks - cum))
        wr = len(wins) / len(r_arr) * 100.0
        exp_r = float(np.mean(r_arr))
        tot_r = float(np.sum(r_arr))
    else:
        wr = exp_r = pf = tot_r = max_dd = 0.0

    rep = SMCCalibrationReport(
        symbol=symbol,
        train_bars=tr_end - start_i,
        cal_bars=cal_end - cal_start,
        oos_bars=end_i - oos_start,
        brier_raw_buy=round(b_raw_buy, 4),
        brier_cal_buy=round(b_cal_buy, 4),
        brier_raw_sell=round(b_raw_sell, 4),
        brier_cal_sell=round(b_cal_sell, 4),
        oos_trades=int(len(r_arr)),
        oos_win_rate_pct=round(wr, 1),
        oos_expectancy_r=round(exp_r, 4),
        oos_pf=round(pf, 3),
        oos_total_r=round(tot_r, 2),
        oos_max_dd_r=round(max_dd, 2),
    )

    wrapped.meta = {
        "brier_cal_buy": rep.brier_cal_buy,
        "brier_cal_sell": rep.brier_cal_sell,
        "oos_pf": rep.oos_pf,
        "oos_trades": rep.oos_trades,
    }
    if save_path is not None:
        wrapped.save(save_path)
    return wrapped, rep
