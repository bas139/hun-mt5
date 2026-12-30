"""Out-of-sample event-driven backtester with chart-pattern + LightGBM confirmation."""

from __future__ import annotations

import uuid
from datetime import datetime, timezone
import numpy as np
import pandas as pd

from src.data.market_feed import MarketDataFeed
from src.data.symbols import get_symbol_spec, normalize_symbol
from src.ml.features import build_feature_dataframe
from src.ml.indicators import atr_series
from src.ml.model import PatternMLModel
from src.models import (
    AccountInfo,
    BacktestMetrics,
    BacktestRequest,
    BacktestResult,
    BotConfig,
    MLPrediction,
    PatternBreakdownItem,
    Position,
    TradeRecord,
)
from src.patterns.detector import PatternDetector
from src.patterns.pivots import compute_atr_array
from src.risk.manager import RiskManager
from src.strategy.signal_engine import SignalEngine


class BacktestEngine:
    """Walk-forward out-of-sample backtester using zero-leakage causal signals."""

    def __init__(self, feed: MarketDataFeed, pattern_detector: PatternDetector | None = None) -> None:
        self.feed = feed
        self.detector = pattern_detector or PatternDetector()
        self.signal_engine = SignalEngine(self.detector)

    def run(self, request: BacktestRequest, base_config: BotConfig) -> BacktestResult:
        sym = normalize_symbol(request.symbol)
        tf = request.timeframe.upper()
        spec = get_symbol_spec(sym)

        df, data_source = self.feed.get_ohlcv(
            sym,
            tf,
            bars=request.bars,
            prefer_mt5=(base_config.execution_mode == "mt5"),
            cache_ttl=120.0,
        )
        if len(df) < 260:
            raise ValueError(f"มีข้อมูลกราฟเพียง {len(df)} แท่ง (ต้องมีอย่างน้อย 260 แท่งสำหรับ Backtest)")

        n = len(df)
        train_end = max(200, min(n - 60, int(n * request.train_split)))
        embargo = 16
        oos_start = min(n - 30, train_end + embargo)

        # Train fresh model strictly on earlier training window
        train_df = df.iloc[:train_end].reset_index(drop=True)
        model = PatternMLModel(sym, tf)
        ml_metrics = model.train(
            train_df,
            pattern_detector=self.detector,
            data_source=data_source,
            horizon=embargo,
        )

        # Build causal features across entire series (each row t uses only 0..t)
        all_features = build_feature_dataframe(df, pattern_detector=self.detector)
        atr_arr = compute_atr_array(
            df["high"].to_numpy(dtype=np.float64),
            df["low"].to_numpy(dtype=np.float64),
            df["close"].to_numpy(dtype=np.float64),
            period=14,
        )

        # Precompute raw signals lazily via sliding window slices using cached patterns/ML
        bt_config = base_config.model_copy(
            update={
                "risk_per_trade_pct": request.risk_per_trade_pct,
                "min_pattern_confidence": request.min_pattern_confidence,
                "min_ml_confidence": request.min_ml_confidence,
            }
        )

        balance = float(request.initial_balance)
        peak_equity = balance
        max_dd_pct = 0.0
        spread = spec.typical_spread_points * spec.point
        half_spread = spread * 0.5

        open_pos: Position | None = None
        open_ml_conf: float = 0.0
        last_loss_bar: int | None = None
        day_key = ""
        day_start_equity = balance

        trades: list[TradeRecord] = []
        equity_curve: list[dict[str, float | int]] = []
        bar_returns: list[float] = []
        prev_equity = balance

        opens = df["open"].to_numpy(dtype=np.float64)
        highs = df["high"].to_numpy(dtype=np.float64)
        lows = df["low"].to_numpy(dtype=np.float64)
        closes = df["close"].to_numpy(dtype=np.float64)
        times = df["time"].to_numpy(dtype=np.int64)

        for t in range(oos_start, n):
            bar_ts = int(times[t])
            cur_day = datetime.fromtimestamp(bar_ts, tz=timezone.utc).strftime("%Y-%m-%d")
            if cur_day != day_key:
                day_key = cur_day
                day_start_equity = balance + (
                    RiskManager.calculate_pnl(open_pos.side, open_pos.open_price, closes[t], open_pos.volume, spec)
                    if open_pos
                    else 0.0
                )

            # 1. Check SL / TP hit on bar t (conservative: SL checked first)
            if open_pos is not None:
                hit_reason = ""
                exit_price = closes[t]
                if open_pos.side == "BUY":
                    if lows[t] <= open_pos.sl:
                        hit_reason = "SL"
                        exit_price = open_pos.sl
                    elif highs[t] >= open_pos.tp:
                        hit_reason = "TP"
                        exit_price = open_pos.tp
                else:
                    if highs[t] >= open_pos.sl:
                        hit_reason = "SL"
                        exit_price = open_pos.sl
                    elif lows[t] <= open_pos.tp:
                        hit_reason = "TP"
                        exit_price = open_pos.tp

                if hit_reason:
                    pnl = RiskManager.calculate_pnl(
                        open_pos.side, open_pos.open_price, exit_price, open_pos.volume, spec
                    )
                    init_risk = abs(open_pos.open_price - open_pos.sl)
                    r_mult = (
                        ((exit_price - open_pos.open_price) if open_pos.side == "BUY" else (open_pos.open_price - exit_price))
                        / init_risk
                        if init_risk > spec.point
                        else 0.0
                    )
                    balance = round(balance + pnl, 2)
                    if pnl < 0:
                        last_loss_bar = t
                    trades.append(
                        TradeRecord(
                            id=str(uuid.uuid4())[:12],
                            ticket=open_pos.ticket,
                            symbol=sym,
                            timeframe=tf,
                            side=open_pos.side,
                            volume=open_pos.volume,
                            open_price=open_pos.open_price,
                            close_price=round(exit_price, spec.digits),
                            sl=open_pos.sl,
                            tp=open_pos.tp,
                            profit=pnl,
                            r_multiple=round(r_mult, 2),
                            open_time=open_pos.open_time,
                            close_time=bar_ts,
                            close_reason=hit_reason,
                            pattern_name=open_pos.pattern_name,
                            ml_confidence=round(open_ml_conf, 3),
                            mode="paper",
                        )
                    )
                    open_pos = None
                else:
                    # Update trailing stop after bar close
                    new_sl = RiskManager.compute_trailing_sl(open_pos, float(closes[t]), float(atr_arr[t]), spec, bt_config)
                    if new_sl is not None:
                        open_pos = open_pos.model_copy(update={"sl": new_sl})

            # 2. Mark-to-market equity
            floating = (
                RiskManager.calculate_pnl(open_pos.side, open_pos.open_price, float(closes[t]), open_pos.volume, spec)
                if open_pos
                else 0.0
            )
            equity = balance + floating
            peak_equity = max(peak_equity, equity)
            dd_pct = ((peak_equity - equity) / peak_equity * 100.0) if peak_equity > 0 else 0.0
            max_dd_pct = max(max_dd_pct, dd_pct)
            if prev_equity > 0:
                bar_returns.append((equity - prev_equity) / prev_equity)
            prev_equity = equity
            equity_curve.append({"time": bar_ts, "equity": round(equity, 2), "balance": round(balance, 2)})

            # 3. Evaluate entry if flat
            if open_pos is None and t < n - 1:
                daily_pnl_pct = ((equity - day_start_equity) / day_start_equity * 100.0) if day_start_equity > 0 else 0.0
                acc_state = AccountInfo(
                    mode="paper",
                    is_demo=True,
                    balance=balance,
                    equity=equity,
                    peak_equity=peak_equity,
                    day_start_equity=day_start_equity,
                    daily_pnl_pct=daily_pnl_pct,
                    drawdown_pct=dd_pct,
                )
                loss_gap = (t - last_loss_bar) if last_loss_bar is not None else None
                allowed, _ = RiskManager.check_trade_allowed(
                    account=acc_state,
                    open_positions=[],
                    symbol=sym,
                    spread_price=spread,
                    atr_val=float(atr_arr[t]),
                    config=bt_config,
                    bars_since_last_loss=loss_gap,
                )
                if not allowed:
                    continue

                ml_pred: MLPrediction = model.predict_latest_from_features(all_features.iloc[t : t + 1])
                sub_df = df.iloc[max(0, t - 180) : t + 1].reset_index(drop=True)
                sig, patterns, _ = self.signal_engine.evaluate(
                    symbol=sym,
                    timeframe=tf,
                    df=sub_df,
                    ml_prediction=ml_pred,
                    config=bt_config,
                    exclude_forming_bar=False,
                )
                if sig.action in ("BUY", "SELL"):
                    entry = float(closes[t]) + half_spread if sig.action == "BUY" else float(closes[t]) - half_spread
                    sl_dist = abs(sig.entry_price - sig.stop_loss)
                    tp_dist = abs(sig.take_profit - sig.entry_price)
                    adj_sl = round(entry - sl_dist if sig.action == "BUY" else entry + sl_dist, spec.digits)
                    adj_tp = round(entry + tp_dist if sig.action == "BUY" else entry - tp_dist, spec.digits)
                    lots = RiskManager.calculate_lot_size(
                        equity,
                        bt_config.risk_per_trade_pct,
                        entry,
                        adj_sl,
                        spec,
                        bt_config.max_lot_size,
                    )
                    pat_name = patterns[0].name if patterns else "ML Structure"
                    open_ml_conf = ml_pred.prob_buy if sig.action == "BUY" else ml_pred.prob_sell
                    open_pos = Position(
                        ticket=len(trades) + 1,
                        symbol=sym,
                        side=sig.action,
                        volume=lots,
                        open_price=round(entry, spec.digits),
                        current_price=round(entry, spec.digits),
                        sl=adj_sl,
                        tp=adj_tp,
                        profit=0.0,
                        open_time=bar_ts,
                        timeframe=tf,
                        pattern_name=pat_name,
                    )

        # Close leftover open position at final close
        if open_pos is not None:
            final_px = float(closes[-1])
            pnl = RiskManager.calculate_pnl(open_pos.side, open_pos.open_price, final_px, open_pos.volume, spec)
            init_risk = abs(open_pos.open_price - open_pos.sl)
            r_mult = (
                ((final_px - open_pos.open_price) if open_pos.side == "BUY" else (open_pos.open_price - final_px))
                / init_risk
                if init_risk > spec.point
                else 0.0
            )
            balance = round(balance + pnl, 2)
            trades.append(
                TradeRecord(
                    id=str(uuid.uuid4())[:12],
                    ticket=open_pos.ticket,
                    symbol=sym,
                    timeframe=tf,
                    side=open_pos.side,
                    volume=open_pos.volume,
                    open_price=open_pos.open_price,
                    close_price=round(final_px, spec.digits),
                    sl=open_pos.sl,
                    tp=open_pos.tp,
                    profit=pnl,
                    r_multiple=round(r_mult, 2),
                    open_time=open_pos.open_time,
                    close_time=int(times[-1]),
                    close_reason="EOD",
                    pattern_name=open_pos.pattern_name,
                    ml_confidence=round(open_ml_conf, 3),
                    mode="paper",
                )
            )
            if equity_curve:
                equity_curve[-1]["balance"] = balance
                equity_curve[-1]["equity"] = balance

        # Compute summary metrics
        total_trades = len(trades)
        wins = [tr for tr in trades if tr.profit > 0]
        losses = [tr for tr in trades if tr.profit <= 0]
        gross_win = sum(tr.profit for tr in wins)
        gross_loss = abs(sum(tr.profit for tr in losses))
        profit_factor = (gross_win / gross_loss) if gross_loss > 0 else (99.0 if gross_win > 0 else 0.0)
        win_rate = (len(wins) / total_trades * 100.0) if total_trades > 0 else 0.0
        expectancy_r = (sum(tr.r_multiple for tr in trades) / total_trades) if total_trades > 0 else 0.0
        net_profit = balance - float(request.initial_balance)
        net_profit_pct = (net_profit / float(request.initial_balance) * 100.0) if request.initial_balance > 0 else 0.0

        sharpe = 0.0
        if len(bar_returns) > 10:
            arr_r = np.asarray(bar_returns, dtype=np.float64)
            std_r = float(np.std(arr_r))
            if std_r > 1e-12:
                sharpe = float((np.mean(arr_r) / std_r) * np.sqrt(252 * 24))

        # Pattern breakdown
        by_pat: dict[str, list[TradeRecord]] = {}
        for tr in trades:
            key = tr.pattern_name or "Other"
            by_pat.setdefault(key, []).append(tr)
        breakdown = [
            PatternBreakdownItem(
                pattern_name=pname,
                trades=len(items),
                wins=sum(1 for it in items if it.profit > 0),
                win_rate=round(sum(1 for it in items if it.profit > 0) / len(items) * 100.0, 1),
                total_pnl=round(sum(it.profit for it in items), 2),
                avg_r=round(sum(it.r_multiple for it in items) / len(items), 2),
            )
            for pname, items in sorted(by_pat.items(), key=lambda kv: len(kv[1]), reverse=True)
        ]

        return BacktestResult(
            symbol=sym,
            timeframe=tf,
            metrics=BacktestMetrics(
                initial_balance=round(float(request.initial_balance), 2),
                final_balance=round(balance, 2),
                net_profit=round(net_profit, 2),
                net_profit_pct=round(net_profit_pct, 2),
                total_trades=total_trades,
                winning_trades=len(wins),
                losing_trades=len(losses),
                win_rate=round(win_rate, 1),
                profit_factor=round(min(99.0, profit_factor), 2),
                max_drawdown_pct=round(max_dd_pct, 2),
                sharpe_ratio=round(sharpe, 2),
                expectancy_r=round(expectancy_r, 2),
                out_of_sample_bars=n - oos_start,
                data_source=data_source,
            ),
            pattern_breakdown=breakdown,
            equity_curve=equity_curve,
            trades=list(reversed(trades)),
            ml_metrics=ml_metrics,
        )
