r"""CLI & Live Sidecar Daemon for AuraQuant SMC-AI Autonomous System (XAUUSDm & BTCUSDm).

Usage:
  1. Train & Calibrate LightGBM + TreeSHAP models on Official Exness Real Ticks:
       .\.venv\Scripts\python.exe run_smc_ai_brain.py --train
  2. Run Live MT5 Spot -> Common\Files\aq_smc_ai\ Sidecar Brain (XAUUSDm & BTCUSDm):
       .\.venv\Scripts\python.exe run_smc_ai_brain.py --live --symbols XAUUSDm,BTCUSDm
"""

from __future__ import annotations

import argparse
import os
import time
from datetime import datetime, timezone
from pathlib import Path

import pandas as pd

from src.ai.autonomous_brain import AutonomousDecision, AutonomousSMCBrain, LivePositionState
from src.ai.chart_vision import build_numeric_market_packet, render_dual_pane_chart_png
from src.ai.news_guard import BreakingNewsGuard
from src.backtest.btc_m5_strategies import resample_exness_ticks_to_m5
from src.ml.smc_calibrated_ml import (
    SMCCalibratedModel,
    build_smc_feature_matrix,
    resample_ohlc,
    train_and_validate_smc_ml,
)
from src.smc.detector import extract_latest_smc_snapshot

ROOT = Path(__file__).resolve().parent
RAW_TICKS_DIR = ROOT / "data" / "exness_ticks" / "raw"
MODELS_DIR = ROOT / "models"
REPORT_PATH = ROOT / "reports" / "smc_ai_calibrated_ml_report.md"
MT5_COMMON_AI_DIR = Path(
    r"C:\Users\Admin\AppData\Roaming\MetaQuotes\Terminal\Common\Files\aq_smc_ai"
)
CHARTS_DIR = ROOT / "data" / "ai_charts"


def _canonical_asset(symbol: str) -> str:
    s = symbol.upper()
    if "XAU" in s or "GOLD" in s:
        return "XAUUSD"
    if "BTC" in s:
        return "BTCUSD"
    return s[:6]


def _load_dotenv_if_present() -> None:
    env_file = ROOT / ".env"
    if not env_file.exists():
        return
    for line in env_file.read_text(encoding="utf-8", errors="ignore").splitlines():
        line = line.strip()
        if not line or line.startswith("#") or "=" not in line:
            continue
        k, v = line.split("=", 1)
        os.environ.setdefault(k.strip(), v.strip())


def run_training() -> None:
    lines = [
        f"# AuraQuant SMC-AI Calibrated LightGBM + TreeSHAP Report ({datetime.now().strftime('%Y-%m-%d %H:%M')})",
        "",
        "- **Pipeline:** Zero-Lookahead M5/M15/H1/D1 SMC (BOS/OB/Retest/Confirm/Live FVG) -> Chronological 60% Train / 48-bar Embargo / 20% Isotonic Calibration / 48-bar Embargo / 20% True OOS",
        "- **Execution Rules Tested on OOS:** Real Exness Per-Bar Bid/Ask Spread + Extra Slippage, Hard SL + Hard TP (`R:R 1.80 >= 1.50`), `Spread/ATR <= 0.15`, `BE +1.0R`, `ATR Trail +1.2R (1.2x M15 ATR)`",
        "",
        "| Asset | Train Bars | Cal Bars | OOS Bars | Brier BUY (Raw->Cal) | Brier SELL (Raw->Cal) | OOS Trades | WR % | Expectancy | **OOS PF** | Total R | Max DD (R) |",
        "| --- | ---: | ---: | ---: | --- | --- | ---: | ---: | ---: | ---: | ---: | ---: |",
    ]

    jobs = [
        ("XAUUSD", "Exness_XAUUSDc_*.zip", ROOT / "data" / "exness_ticks" / "xau_m5_exness.csv", 0.20),
        ("BTCUSD", "Exness_BTCUSDm_*.zip", ROOT / "data" / "exness_ticks" / "btc_m5_exness.csv", 10.0),
    ]

    for asset, pattern, cache_csv, slip in jobs:
        zips = sorted(RAW_TICKS_DIR.glob(pattern))
        if not zips and not cache_csv.exists():
            print(f"[SKIP] {asset}: no tick zips matching {pattern}")
            continue
        print(f"Resampling/loading {asset} official Exness real ticks ({len(zips)} zips)...")
        m5_df = resample_exness_ticks_to_m5(zips, cache_csv=cache_csv)
        model_path = MODELS_DIR / f"smc_ml_{asset}.joblib"
        _, rep = train_and_validate_smc_ml(
            symbol=asset,
            m5_df=m5_df,
            extra_slip=slip,
            min_prob_threshold=0.42,
            save_path=model_path,
        )
        print(
            f"  [{asset}] Saved -> {model_path.name} | Brier BUY {rep.brier_raw_buy:.4f}->{rep.brier_cal_buy:.4f} | "
            f"OOS n={rep.oos_trades} WR={rep.oos_win_rate_pct:.1f}% Exp={rep.oos_expectancy_r:+.4f}R PF={rep.oos_pf:.3f} Tot={rep.oos_total_r:+.2f}R DD={rep.oos_max_dd_r:.2f}R"
        )
        lines.append(
            f"| {asset} | {rep.train_bars:,} | {rep.cal_bars:,} | {rep.oos_bars:,} | "
            f"{rep.brier_raw_buy:.4f} -> **{rep.brier_cal_buy:.4f}** | {rep.brier_raw_sell:.4f} -> **{rep.brier_cal_sell:.4f}** | "
            f"{rep.oos_trades} | {rep.oos_win_rate_pct:.1f}% | {rep.oos_expectancy_r:+.4f}R | **{rep.oos_pf:.3f}** | {rep.oos_total_r:+.2f}R | {rep.oos_max_dd_r:.2f}R |"
        )

    REPORT_PATH.parent.mkdir(parents=True, exist_ok=True)
    REPORT_PATH.write_text("\n".join(lines) + "\n", encoding="utf-8")
    print(f"\nReport written -> {REPORT_PATH}")


def _clean_field(text: str, max_len: int = 160) -> str:
    cleaned = text.replace("\r", " ").replace("\n", " ").replace("\t", " ").strip()
    return cleaned[:max_len]


def _write_signal_atomic(out_dir: Path, symbol: str, dec: AutonomousDecision) -> Path:
    out_dir.mkdir(parents=True, exist_ok=True)
    safe_sym = symbol.replace("/", "_").replace(" ", "_")
    target = out_dir / f"signal_{safe_sym}.txt"
    tmp = target.with_suffix(".tmp")
    now_utc = int(time.time())
    payload = "\n".join(
        [
            f"ts_utc={now_utc}",
            f"bar_time={dec.bar_time}",
            f"symbol={symbol}",
            f"action={dec.action}",
            f"risk_pct={dec.risk_pct:.2f}",
            f"risk_tier={dec.risk_tier_label}",
            f"entry_ref={dec.entry_ref:.5f}",
            f"sl={dec.stop_loss:.5f}",
            f"tp={dec.take_profit:.5f}",
            f"rr={dec.rr_ratio:.2f}",
            f"prob_buy={dec.prob_buy:.4f}",
            f"prob_sell={dec.prob_sell:.4f}",
            f"prob_hold={dec.prob_hold:.4f}",
            f"top_shap={_clean_field(dec.top_shap_summary, 120)}",
            f"news_blackout={1 if dec.news_blackout else 0}",
            f"news_reason={_clean_field(dec.news_reason, 120)}",
            f"engine={_clean_field(dec.engine_used, 48)}",
            f"reason_th={_clean_field(dec.reason_th, 140)}",
        ]
    ) + "\n"
    tmp.write_text(payload, encoding="utf-8")
    for _ in range(6):
        try:
            tmp.replace(target)
            return target
        except PermissionError:
            time.sleep(0.05)
    # Fallback direct overwrite if MT5 holds a transient share-read handle
    try:
        target.write_text(payload, encoding="utf-8")
        tmp.unlink(missing_ok=True)
    except PermissionError:
        pass
    return target


def run_live_bridge(
    symbols: list[str],
    interval_sec: int = 10,
    *,
    mode: str = "vision",
    allow_btc_weekend: bool = False,
) -> None:
    import MetaTrader5 as mt5

    _load_dotenv_if_present()
    if not mt5.initialize():
        raise RuntimeError(f"MT5 initialize failed: {mt5.last_error()}")

    models: dict[str, SMCCalibratedModel] = {}
    for sym in symbols:
        asset = _canonical_asset(sym)
        mp = MODELS_DIR / f"smc_ml_{asset}.joblib"
        if not mp.exists():
            raise FileNotFoundError(f"Missing calibrated model {mp}. Run `python run_smc_ai_brain.py --train` first.")
        models[asset] = SMCCalibratedModel.load(mp)

    brain = AutonomousSMCBrain()
    news_guard = BreakingNewsGuard(blackout_minutes=45, cache_ttl_sec=90)
    last_scorecard_sync = 0.0
    print(
        f"AuraQuant SMC-AI Live Brain started | mode={mode.upper()} | symbols={symbols} | "
        f"gemini={'ON (' + brain.gemini_model + ')' if brain.gemini_api_key else 'OFF (Calibrated ML+SHAP)'} | out={MT5_COMMON_AI_DIR}"
    )

    try:
        while True:
            if mt5.terminal_info() is None:
                print(f"[{datetime.now().strftime('%H:%M:%S')}] MT5 IPC disconnected — attempting reconnect...")
                mt5.shutdown()
                if not mt5.initialize():
                    time.sleep(max(5, interval_sec))
                    continue
            # Auto-record closed trades & per-engine Profit/Loss Scorecard every 60s (atomic, fail-safe)
            if time.time() - last_scorecard_sync >= 60.0:
                try:
                    from magic_scorecard import sync_live_mt5_scorecard_from_session

                    sync_live_mt5_scorecard_from_session(mt5, days=30, include_smoke=False)
                    last_scorecard_sync = time.time()
                except Exception as exc:
                    print(f"[{datetime.now().strftime('%H:%M:%S')}] Scorecard auto-sync error (non-fatal): {exc}")
                    last_scorecard_sync = time.time()
            try:
                news_state = news_guard.poll_live(allow_network=True)
            except Exception as exc:
                print(f"[{datetime.now().strftime('%H:%M:%S')}] News poll error (fail-safe): {exc}")
                news_state = news_guard.poll_live(allow_network=False)
            for sym in symbols:
                try:
                    mt5.symbol_select(sym, True)
                    tick = mt5.symbol_info_tick(sym)
                    if tick is None or tick.bid <= 0 or tick.ask <= 0:
                        continue
                    spread_px = max(0.0, float(tick.ask - tick.bid))

                    def _pull(tf_const: int, count: int) -> pd.DataFrame:
                        rates = mt5.copy_rates_from_pos(sym, tf_const, 1, count)  # shift=1 -> strictly CLOSED bars!
                        if rates is None or len(rates) == 0:
                            return pd.DataFrame()
                        df = pd.DataFrame(rates)[["time", "open", "high", "low", "close"]].copy()
                        df["spread_open"] = spread_px
                        df["spread_mean"] = spread_px
                        return df

                    m5 = _pull(mt5.TIMEFRAME_M5, 360)
                    m15 = _pull(mt5.TIMEFRAME_M15, 240)
                    h1 = _pull(mt5.TIMEFRAME_H1, 180)
                    h4 = _pull(mt5.TIMEFRAME_H4, 140)
                    d1 = _pull(mt5.TIMEFRAME_D1, 60)
                    if len(m15) < 80 or len(h1) < 60:
                        continue

                    X, ctx = build_smc_feature_matrix(m5_df=m5, m15_df=m15, h1_df=h1, d1_df=d1)
                    asset = _canonical_asset(sym)
                    ml_pred = models[asset].predict_with_shap(X[-1])
                    smc_snap = extract_latest_smc_snapshot(m15, sym, "M15")

                    # Inspect ALL live MT5 positions managed by the AI Brain
                    # (XAU=202651, BTC AI Vision=202653; never interfere with BTC TURBO T4 magic 202652!)
                    ai_magics = (202651,) if "XAU" in sym.upper() else (202653,)
                    open_pos: LivePositionState | None = None
                    positions = mt5.positions_get(symbol=sym) or []
                    our_states: list[LivePositionState] = []
                    for p in positions:
                        if p.magic in ai_magics:
                            sl_d = abs(p.price_open - p.sl) if p.sl > 0 else max(smc_snap.atr14 * 1.5, 1e-4)
                            r_now = ((p.price_current - p.price_open) if p.type == 0 else (p.price_open - p.price_current)) / sl_d
                            held = max(1, int((time.time() - p.time) // 900))
                            our_states.append(
                                LivePositionState(
                                    ticket=int(p.ticket),
                                    side="BUY" if p.type == 0 else "SELL",
                                    open_price=float(p.price_open),
                                    current_price=float(p.price_current),
                                    sl=float(p.sl),
                                    tp=float(p.tp),
                                    floating_pnl=float(p.profit),
                                    r_multiple=round(r_now, 2),
                                    held_bars=held,
                                )
                            )
                    if our_states:
                        open_pos = min(our_states, key=lambda st_p: st_p.r_multiple)

                    if mode == "vision":
                        packet = build_numeric_market_packet(
                            symbol=sym,
                            m5_df=m5,
                            m15_df=m15,
                            h1_df=h1,
                            h4_df=h4,
                            d1_bias=int(ctx["d1_bias"][-1]),
                            smc_m15=smc_snap,
                            spread_px=spread_px,
                        )
                        mtf = packet["mtf_bias"]
                        hdr = (
                            f"{sym} | {packet['closed_bar_utc']} | H4:{mtf['h4']:+d} H1:{mtf['h1']:+d} M15:{mtf['m15']:+d} M5:{mtf['m5']:+d} "
                            f"| ADX:{packet['indicators']['h1_adx14']:.0f} | Sp/ATR:{packet['spread_m15_atr_ratio']:.3f} "
                            f"| ML B:{ml_pred.prob_buy*100:.0f}% S:{ml_pred.prob_sell*100:.0f}%"
                        )
                        chart_png = render_dual_pane_chart_png(
                            symbol=sym,
                            m5_df=m5,
                            m15_df=m15,
                            smc_m15=smc_snap,
                            header_text=hdr,
                            open_pos=open_pos.__dict__ if open_pos is not None else None,
                            save_path=CHARTS_DIR / f"latest_{sym}.png",
                        )
                        eval_bar_time = int(m5["time"].iloc[-1]) if "BTC" in sym.upper() else int(m15["time"].iloc[-1])
                        dec = brain.decide_autonomous_vision(
                            symbol=sym,
                            price=float(tick.bid),
                            spread_px=spread_px,
                            atr_m15=smc_snap.atr14,
                            atr_h1=float(packet["indicators"]["h1_atr14"]),
                            bar_time=eval_bar_time,
                            smc_m15=smc_snap,
                            numeric_packet=packet,
                            chart_png=chart_png,
                            ml_pred=ml_pred,
                            news_state=news_state,
                            open_position=open_pos,
                            block_btc_weekend=not allow_btc_weekend,
                        )
                    else:
                        dec = brain.decide(
                            symbol=sym,
                            price=float(tick.bid),
                            spread_px=spread_px,
                            atr_m15=smc_snap.atr14,
                            smc_m15=smc_snap,
                            h1_bias=int(ctx["h1_bias"][-1]),
                            d1_bias=int(ctx["d1_bias"][-1]),
                            ml_pred=ml_pred,
                            news_state=news_state,
                            open_position=open_pos,
                            allow_gemini=True,
                        )
                    _write_signal_atomic(MT5_COMMON_AI_DIR, sym, dec)
                    print(
                        f"[{datetime.now().strftime('%H:%M:%S')}] {sym} -> {dec.action} (Risk {dec.risk_pct:.2f}% | "
                        f"ML B:{dec.prob_buy*100:.0f}% S:{dec.prob_sell*100:.0f}% | {dec.engine_used}) {dec.reason_th}"
                    )
                except Exception as exc:
                    print(f"[{datetime.now().strftime('%H:%M:%S')}] {sym} poll error (fail-safe skip): {exc}")
            time.sleep(max(5, interval_sec))
    finally:
        mt5.shutdown()


def main() -> None:
    parser = argparse.ArgumentParser(description="AuraQuant SMC-AI Calibrated ML & Live Vision+Numeric Bridge")
    parser.add_argument("--train", action="store_true", help="Train & calibrate XAUUSD & BTCUSD models on real ticks")
    parser.add_argument("--live", action="store_true", help="Run live MT5 Spot -> Common/Files/aq_smc_ai bridge")
    parser.add_argument("--mode", choices=["vision", "classic"], default="vision", help="AI decision mode (vision=Multimodal Chart+Numeric, classic=ML Gatekeeper)")
    parser.add_argument("--symbols", type=str, default="BTCUSDm,XAUUSDm", help="Comma-separated MT5 symbols for --live")
    parser.add_argument("--interval", type=int, default=10, help="Poll interval seconds for --live")
    parser.add_argument("--allow-btc-weekend", action="store_true", help="Allow BTC autonomous AI evaluation on Sat/Sun (default: blocked)")
    args = parser.parse_args()

    if args.train:
        run_training()
    if args.live:
        syms = [s.strip() for s in args.symbols.split(",") if s.strip()]
        run_live_bridge(syms, interval_sec=args.interval, mode=args.mode, allow_btc_weekend=args.allow_btc_weekend)
    if not args.train and not args.live:
        parser.print_help()


if __name__ == "__main__":
    main()
