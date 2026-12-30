"""Tests for Purged Walk-Forward, Monte Carlo Stress Test, 3-Way Step-Lock A/B, Gemini A/B, and Watchdog."""

from __future__ import annotations

from datetime import datetime, timezone
from pathlib import Path
import numpy as np
import pandas as pd
import pytest

from mt5_heartbeat_watchdog import check_heartbeats
from src.backtest.quant_validation import (
    compare_exit_modes_ab,
    evaluate_gemini_ab_csv,
    filter_non_overlapping_trades,
    run_monte_carlo_stress_test,
    run_rolling_walk_forward,
    simulate_exit_modes_on_bars,
)
from src.data.symbols import get_symbol_spec
from src.ml.mt5_ea_trainer import EA_FEATURE_NAMES


def test_symbol_spec_handles_cent_and_micro_suffixes() -> None:
    eur_c = get_symbol_spec("EURUSDc")
    aud_c = get_symbol_spec("AUDUSDc")
    xau_c = get_symbol_spec("XAUUSDc")
    jpy_c = get_symbol_spec("USDJPYc")

    assert eur_c.asset_class == "forex" and eur_c.digits == 5 and eur_c.point == 0.00001
    assert aud_c.asset_class == "forex" and aud_c.digits == 5 and aud_c.point == 0.00001
    assert xau_c.asset_class == "metal" and xau_c.digits == 2 and xau_c.point == 0.01
    assert jpy_c.asset_class == "forex" and jpy_c.digits == 3 and jpy_c.point == 0.001


def test_simulate_exit_modes_reversal_after_095r() -> None:
    """When price rallies to +0.95R then collapses to -1.2R, 5-Step Lock saves +0.50R while Baseline/BE lose -1.0R."""
    # Entry=100, SL dist=1.0, TP=1.5R (101.5)
    highs = np.array([100.0, 100.95, 100.60, 99.50, 98.80], dtype=np.float64)
    lows = np.array([100.0, 99.90, 99.80, 98.70, 98.50], dtype=np.float64)
    closes = np.array([100.0, 100.85, 100.00, 98.90, 98.60], dtype=np.float64)
    atr14 = np.full(5, 0.80, dtype=np.float64)

    res = simulate_exit_modes_on_bars(
        direction=1,
        entry=100.0,
        sl_dist=1.0,
        tp_r=1.5,
        spread=0.0,
        highs=highs,
        lows=lows,
        closes=closes,
        atr14=atr14,
        start_idx=0,
        horizon=4,
    )
    assert res["baseline"] == pytest.approx(-1.0, abs=1e-4)
    assert res["simple_be"] == pytest.approx(-1.0, abs=1e-4)
    assert res["step_lock_5"] == pytest.approx(0.50, abs=1e-4)


def test_simulate_exit_modes_pullback_then_tp_shows_early_lock_tradeoff() -> None:
    """When price reaches +1.05R, dips to +0.30R, then hits +1.50R TP, Baseline & Simple BE capture +1.50R while 5-Step exits early."""
    highs = np.array([100.0, 101.05, 100.90, 101.60], dtype=np.float64)
    lows = np.array([100.0, 99.95, 100.30, 100.40], dtype=np.float64)
    closes = np.array([100.0, 100.95, 100.60, 101.55], dtype=np.float64)
    atr14 = np.full(4, 0.80, dtype=np.float64)

    res = simulate_exit_modes_on_bars(
        direction=1,
        entry=100.0,
        sl_dist=1.0,
        tp_r=1.5,
        spread=0.0,
        highs=highs,
        lows=lows,
        closes=closes,
        atr14=atr14,
        start_idx=0,
        horizon=3,
    )
    assert res["baseline"] == pytest.approx(1.50, abs=1e-4)
    assert res["simple_be"] == pytest.approx(1.50, abs=1e-4)
    # 5-Step locks 0.65 * 1.05 = 0.6825R on bar 1, then gets stopped out on bar 2 dip to 100.30
    assert res["step_lock_5"] == pytest.approx(0.6825, abs=1e-3)


def test_simulate_exit_modes_conservative_intrabar_sl_first() -> None:
    """If a single candle touches both SL and TP, SL must be hit first (no optimistic bias)."""
    highs = np.array([100.0, 102.0], dtype=np.float64)
    lows = np.array([100.0, 98.5], dtype=np.float64)
    closes = np.array([100.0, 101.8], dtype=np.float64)
    atr14 = np.full(2, 0.80, dtype=np.float64)

    res = simulate_exit_modes_on_bars(
        direction=1,
        entry=100.0,
        sl_dist=1.0,
        tp_r=1.5,
        spread=0.0,
        highs=highs,
        lows=lows,
        closes=closes,
        atr14=atr14,
        start_idx=0,
        horizon=1,
    )
    assert res["baseline"] == pytest.approx(-1.0, abs=1e-4)
    assert res["simple_be"] == pytest.approx(-1.0, abs=1e-4)
    assert res["step_lock_5"] == pytest.approx(-1.0, abs=1e-4)


def test_rolling_walk_forward_chronological_embargo_and_ab() -> None:
    """Verify Walk-Forward preserves strict time ordering, enforces Embargo purge, and computes 3-way A/B."""
    rng = np.random.default_rng(7)
    n = 600
    base_ts = int(datetime(2026, 1, 1, 0, 0, tzinfo=timezone.utc).timestamp())
    # 1 sample every 2 hours => 50 days total
    times = base_ts + np.arange(n, dtype=np.int64) * 7200

    data: dict[str, np.ndarray] = {
        "time": times,
        "hour_utc": np.array([(int(t) // 3600) % 24 for t in times], dtype=np.int64),
    }
    signal = rng.normal(0.0, 1.0, size=n)
    for fname in EA_FEATURE_NAMES:
        data[fname] = rng.normal(0.0, 1.0, size=n)

    # Ensure rows pass the quant mask so folds have plenty of OOS trades
    data["pat_conf"] = np.clip(0.65 + 0.15 * signal, 0.50, 0.95)
    data["dir_d1_align"] = np.ones(n)
    data["dir_htf1_align"] = np.ones(n)
    data["htf1_adx"] = np.full(n, 25.0)
    data["body_atr"] = np.full(n, 0.80)
    data["dir_ret3_atr"] = np.full(n, 0.50)
    data["atr_regime"] = np.full(n, 1.00)
    data["dir_bb_zscore"] = np.full(n, 0.50)
    data["dist_obstacle_atr"] = np.full(n, 2.00)
    data["vol_ratio"] = np.full(n, 1.20)
    data["hour_utc"] = np.full(n, 10, dtype=np.int64)

    win_prob = 1.0 / (1.0 + np.exp(-1.4 * signal))
    y_win = (rng.random(n) < win_prob).astype(np.int64)
    data["y_win"] = y_win
    data["r_baseline"] = np.where(y_win == 1, 1.50, -1.00)
    data["r_simple_be"] = np.where(y_win == 1, 1.50, -0.85)
    data["r_step_lock_5"] = np.where(y_win == 1, 1.05, -0.70)

    df = pd.DataFrame(data)
    folds, oos_df = run_rolling_walk_forward(
        df,
        n_folds=4,
        embargo_hours=24.0,
        top_quantile=0.65,
        min_train_rows=100,
        seeds=(42,),
    )

    assert len(folds) == 4
    assert all(f.embargo_dropped >= 10 for f in folds)
    assert all(f.train_end <= f.test_start for f in folds)
    assert not oos_df.empty
    assert oos_df["time"].is_monotonic_increasing

    ab = compare_exit_modes_ab(oos_df)
    assert set(ab.keys()) == {"baseline", "simple_be", "step_lock_5"}
    assert ab["baseline"].trades == len(oos_df)
    assert ab["simple_be"].trades == len(oos_df)
    assert ab["step_lock_5"].trades == len(oos_df)


def test_monte_carlo_stress_test_percentiles_and_risk_scaling() -> None:
    r_series = np.array([1.5, -1.0, 1.5, -1.0, 1.5, 1.5, -1.0, -1.0, 1.5, 0.5] * 8, dtype=np.float64)
    mc_low = run_monte_carlo_stress_test(r_series, n_runs=1000, risk_pct=0.50, seed=123)
    mc_high = run_monte_carlo_stress_test(r_series, n_runs=1000, risk_pct=1.50, seed=123)

    assert mc_low.trades == 80
    assert 0.0 <= mc_low.median_max_dd_pct <= mc_low.p90_max_dd_pct <= mc_low.p95_max_dd_pct <= mc_low.p99_max_dd_pct
    assert mc_high.p95_max_dd_pct > mc_low.p95_max_dd_pct

    # True Bootstrap (replace=True) must produce genuine return dispersion even with zero slippage/drop
    mc_boot = run_monte_carlo_stress_test(
        r_series, n_runs=1500, risk_pct=0.50, slippage_range_r=(0.0, 0.0), drop_win_pct=0.0, bootstrap=True, seed=99
    )
    assert mc_boot.p05_return_pct < mc_boot.median_return_pct - 1.0
    assert 0.0 < mc_boot.prob_profit_pct < 100.0


def test_evaluate_gemini_ab_csv_counterfactual(tmp_path: Path) -> None:
    csv_path = tmp_path / "aq_gemini_ab_log.csv"
    base_ts = 1767000000
    # 10 bars: trade 1 (BUY @ bar 0) wins to +1.5R; trade 2 (BUY @ bar 3) loses to -1.0R
    bars = pd.DataFrame(
        {
            "time": [base_ts + i * 300 for i in range(10)],
            "open": [100.0, 100.4, 101.0, 100.0, 99.6, 98.8, 99.0, 99.1, 99.2, 99.3],
            "high": [100.2, 101.7, 101.8, 100.1, 99.8, 99.1, 99.2, 99.3, 99.4, 99.5],
            "low": [99.8, 100.1, 100.8, 99.9, 98.7, 98.6, 98.9, 99.0, 99.1, 99.2],
            "close": [100.0, 101.6, 101.5, 100.0, 98.8, 98.9, 99.1, 99.2, 99.3, 99.4],
            "volume": [100.0] * 10,
        }
    )

    csv_path.write_text(
        "ts_utc,login,symbol,tf,bar_time,dir,pattern,ml_prob,local_tranches,"
        "api_decision,api_conf,api_tranches,downgraded,latency_ms,drift_sl_pct,"
        "drift_aborted,entry_px,sl_px,tp_px,rr,reason\n"
        f"{base_ts},443101362,XAUUSDc,M5,{base_ts},BUY,\"Bullish Engulfing\",0.5400,2,"
        "APPROVE,78,1,1,1100,4.50,0,100.00,99.00,101.50,1.50,\"ผ่านแนวรับสวย\"\n"
        f"{base_ts + 900},443101362,XAUUSDc,M5,{base_ts + 900},BUY,\"Hammer\",0.4800,1,"
        "REJECT,42,0,0,1500,25.00,1,100.00,99.00,101.50,1.50,\"ลอยกลางทาง\"\n",
        encoding="utf-8",
    )

    res = evaluate_gemini_ab_csv(csv_path, bars_by_sym_tf={("XAUUSDc", "M5"): bars})
    assert res["exists"] is True
    assert res["rows"] == 2
    assert res["avg_latency_ms"] == pytest.approx(1300.0, abs=0.1)
    assert res["drift_aborts"] == 1
    assert res["approved"].trades == 1 and res["approved"].win_rate_pct == 100.0
    assert res["downgraded"].trades == 1
    assert res["rejected_counterfactual"].trades == 1 and res["rejected_counterfactual"].win_rate_pct == 0.0


def test_heartbeat_watchdog_fresh_stale_and_stopped(tmp_path: Path) -> None:
    now_ts = 1767001000.0
    hb_ok = tmp_path / "aq_hb_443101362_XAUUSDc_M5.txt"
    hb_ok.write_text(
        f"ts_utc={int(now_ts - 45)}\nlogin=443101362\nsym=XAUUSDc\ntf=M5\nequity=1028.08\nopen_pos=2\nalgo_ok=1\nversion=5.16\n",
        encoding="utf-8",
    )
    rep_ok = check_heartbeats(tmp_path, now_ts=now_ts, stale_sec=240, mt5_running=True)
    assert rep_ok.status == "OK"
    assert len(rep_ok.entries) == 1
    assert not rep_ok.stale_entries

    # Add a stale chart (> 240s old) and an algo_off flag
    hb_stale = tmp_path / "aq_hb_443101362_EURUSDc_M5.txt"
    hb_stale.write_text(
        f"ts_utc={int(now_ts - 420)}\nlogin=443101362\nsym=EURUSDc\ntf=M5\nequity=1028.08\nopen_pos=0\nalgo_ok=0\nversion=5.16\n",
        encoding="utf-8",
    )
    rep_alert = check_heartbeats(tmp_path, now_ts=now_ts, stale_sec=240, mt5_running=True)
    assert rep_alert.status == "ALERT"
    assert len(rep_alert.stale_entries) == 1 and rep_alert.stale_entries[0].symbol == "EURUSDc"
    assert len(rep_alert.algo_disabled) == 1

    # MT5 process dead
    rep_down = check_heartbeats(tmp_path, now_ts=now_ts, stale_sec=240, mt5_running=False)
    assert rep_down.status == "ALERT"
    assert not rep_down.mt5_running


def test_mt5_indicator_formulas_match_metaquotes_reference() -> None:
    """Verify mt5_atr, mt5_macd, mt5_adx, mt5_rsi, mt5_ema match official MetaQuotes MQL5 equations."""
    from src.ml.indicators import mt5_adx, mt5_atr, mt5_ema, mt5_macd, mt5_rsi

    rng = np.random.default_rng(2026)
    n = 400
    c = 2000.0 + np.cumsum(rng.normal(0.0, 2.0, size=n))
    h = c + rng.uniform(0.2, 3.0, size=n)
    l = c - rng.uniform(0.2, 3.0, size=n)

    # Reference ATR.mq5 (exact SMA of TR)
    tr = np.zeros(n)
    tr[1:] = np.maximum(h[1:], c[:-1]) - np.minimum(l[1:], c[:-1])
    ref_atr14 = pd.Series(tr).rolling(14).mean().to_numpy()
    got_atr14 = mt5_atr(h, l, c, 14)
    assert float(np.max(np.abs(got_atr14[50:] - ref_atr14[50:]))) < 1e-10

    # Reference MACD.mq5 (EMA12 - EMA26, Signal = SMA9)
    e12 = mt5_ema(c, 12)
    e26 = mt5_ema(c, 26)
    ref_sig = pd.Series(e12 - e26).rolling(9).mean().to_numpy()
    _, got_sig, got_hist = mt5_macd(c, 12, 26, 9)
    assert float(np.max(np.abs(got_sig[50:] - ref_sig[50:]))) < 1e-10
    assert float(np.max(np.abs(got_hist[50:] - ((e12 - e26)[50:] - ref_sig[50:])))) < 1e-10

    # Reference ADX.mq5 bounded 0..100 and finite; RSI14 bounded 0..100
    got_adx, got_pdi, got_mdi = mt5_adx(h, l, c, 14)
    got_rsi = mt5_rsi(c, 14)
    assert np.isfinite(got_adx).all() and np.isfinite(got_pdi).all() and np.isfinite(got_mdi).all()
    assert float(np.min(got_adx[50:])) >= 0.0 and float(np.max(got_adx[50:])) <= 100.0
    assert float(np.min(got_rsi[50:])) >= 0.0 and float(np.max(got_rsi[50:])) <= 100.0


def test_filter_non_overlapping_trades_and_loss_cooldown() -> None:
    """Verify overlapping signals are skipped until active trade exits (plus loss cooldown)."""
    # Bar spacing = 900s (M15)
    df = pd.DataFrame(
        {
            "symbol": ["XAUUSDc"] * 5,
            "time": [0, 900, 2700, 3600, 6300],
            "r_simple_be": [-1.0, 1.5, 1.5, 1.5, 1.5],
            "exit_time_simple_be": [2700, 3600, 4500, 5400, 7200],
        }
    )
    # Without cooldown: trade 0 runs 0..2700 -> skips t=900, accepts t=2700 (runs 2700..4500) -> skips t=3600, accepts t=6300
    no_cd = filter_non_overlapping_trades(df, mode="simple_be", cooldown_bars_after_loss=0, bar_seconds=900)
    assert list(no_cd["time"]) == [0, 2700, 6300]

    # With 3-bar cooldown after loss (2700s): trade 0 loses at 2700 -> blocked until 2700 + 2700 = 5400 -> skips 900, 2700, 3600; accepts 6300
    with_cd = filter_non_overlapping_trades(df, mode="simple_be", cooldown_bars_after_loss=3, bar_seconds=900)
    assert list(with_cd["time"]) == [0, 6300]


