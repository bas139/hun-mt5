"""Autonomous TradingBotEngine orchestrating data, pattern AI, ML, risk, brokers, and WebSockets."""

from __future__ import annotations

import asyncio
from datetime import datetime, timezone
from pathlib import Path
from typing import Any

from fastapi import WebSocket

from src.backtest.engine import BacktestEngine
from src.broker.base import BrokerAdapter
from src.broker.mt5_broker import MT5Broker
from src.broker.paper_broker import PaperBroker
from src.config import DATA_DIR, MODELS_DIR, build_default_bot_config
from src.data.market_feed import MarketDataFeed
from src.data.symbols import normalize_symbol
from src.ml.indicators import atr_series, ema
from src.ml.model import ModelRegistry
from src.models import (
    AccountInfo,
    BacktestRequest,
    BacktestResult,
    BotConfig,
    MT5ConnectionConfig,
    Position,
    Timeframe,
    TradeRecord,
    TradeSignal,
)
from src.patterns.detector import PatternDetector
from src.risk.manager import RiskManager
from src.storage.db import Database
from src.strategy.signal_engine import SignalEngine


class TradingBotEngine:
    """Central coordinator for automated scanning, AI prediction, risk checks, and trade execution."""

    def __init__(
        self,
        *,
        db_path: Path | str | None = None,
        models_dir: Path | str | None = None,
    ) -> None:
        self.db = Database(db_path or (DATA_DIR / "trading.db"))
        self.config: BotConfig = self.db.load_config(build_default_bot_config())
        self.mt5_broker = MT5Broker()
        self.paper_broker = PaperBroker(
            self.db,
            initial_balance=self.config.paper_initial_balance,
            leverage=self.config.paper_leverage,
        )
        self.feed = MarketDataFeed(self.mt5_broker)
        self.detector = PatternDetector()
        self.models = ModelRegistry(models_dir or MODELS_DIR)
        self.signal_engine = SignalEngine(self.detector)
        self.backtester = BacktestEngine(self.feed, self.detector)

        self._ws_clients: set[WebSocket] = set()
        self._loop_task: asyncio.Task[None] | None = None
        self._stop_event = asyncio.Event()
        self._scan_lock = asyncio.Lock()

        self._last_eval_bar: dict[tuple[str, str], int] = {}
        self._last_loss_bar_time: dict[str, int] = {}
        self._latest_signals: dict[tuple[str, str], TradeSignal] = {}
        self._last_scan_time: int = 0
        self._engine_running: bool = False

    @property
    def active_broker(self) -> BrokerAdapter:
        if self.config.execution_mode == "mt5" and self.mt5_broker.is_connected():
            return self.mt5_broker
        return self.paper_broker

    # --- Lifecycle ---
    async def start(self) -> None:
        if self._loop_task is not None and not self._loop_task.done():
            return
        self._stop_event.clear()
        self._engine_running = True
        self.db.add_log("INFO", "SYSTEM", "เริ่มต้นระบบ AuraQuant MT5 AI Engine (โหมดสแกนอัตโนมัติ)")
        if self.config.execution_mode == "mt5":
            ok, msg, _ = await asyncio.to_thread(
                self.mt5_broker.connect,
                path=self.config.mt5_path,
                login=self.config.mt5_login,
                password=self.config.mt5_password,
                server=self.config.mt5_server,
            )
            self.db.add_log("INFO" if ok else "WARN", "MT5", msg)
        self._loop_task = asyncio.create_task(self._background_loop())

    async def stop(self) -> None:
        self._engine_running = False
        self._stop_event.set()
        if self._loop_task is not None:
            self._loop_task.cancel()
            try:
                await self._loop_task
            except asyncio.CancelledError:
                pass
            self._loop_task = None
        self.mt5_broker.disconnect()
        self.db.close()

    async def _background_loop(self) -> None:
        # Initial warm scan right after startup
        try:
            await self.scan_cycle(force=True)
        except Exception as exc:
            self.db.add_log("ERROR", "SCAN", f"Initial scan error: {exc}")

        while not self._stop_event.is_set():
            try:
                await asyncio.wait_for(
                    self._stop_event.wait(),
                    timeout=float(self.config.scan_interval_seconds),
                )
            except asyncio.TimeoutError:
                pass
            if self._stop_event.is_set():
                break
            try:
                await self.scan_cycle(force=False)
            except Exception as exc:
                self.db.add_log("ERROR", "LOOP", f"Scanner cycle error: {exc}")

    # --- WebSockets ---
    async def register_ws(self, ws: WebSocket) -> None:
        await ws.accept()
        self._ws_clients.add(ws)

    def unregister_ws(self, ws: WebSocket) -> None:
        self._ws_clients.discard(ws)

    async def broadcast(self, event_type: str, data: Any) -> None:
        if not self._ws_clients:
            return
        payload = {"type": event_type, "data": data}
        stale: list[WebSocket] = []
        for ws in list(self._ws_clients):
            try:
                await ws.send_json(payload)
            except Exception:
                stale.append(ws)
        for ws in stale:
            self._ws_clients.discard(ws)

    # --- Scanning & Execution ---
    async def scan_cycle(self, force: bool = False) -> list[TradeSignal]:
        async with self._scan_lock:
            signals = await asyncio.to_thread(self._scan_cycle_sync, force)
            await self.broadcast("status", self.get_status_payload())
            if signals:
                await self.broadcast(
                    "signals",
                    [s.model_dump() for s in signals[:10]],
                )
            return signals

    def _sync_prices_and_trailing(self) -> None:
        broker = self.active_broker
        prices: dict[str, tuple[float, int]] = {}
        tf_primary = self.config.active_timeframe or "M15"
        atr_by_sym: dict[str, float] = {}

        for sym in self.config.symbols:
            norm = normalize_symbol(sym)
            df, _ = self.feed.get_ohlcv(
                norm,
                tf_primary,
                bars=80,
                prefer_mt5=(self.config.execution_mode == "mt5"),
                cache_ttl=8.0,
            )
            if not df.empty:
                last_close = float(df["close"].iloc[-1])
                last_ts = int(df["time"].iloc[-1])
                prices[norm] = (last_close, last_ts)
                atr_by_sym[norm] = float(atr_series(df["high"], df["low"], df["close"], 14).iloc[-1])

        if isinstance(broker, PaperBroker):
            closed_trades = broker.sync_market_prices(prices)
            for tr in closed_trades:
                self.db.add_log(
                    "INFO" if tr.profit >= 0 else "WARN",
                    "TRADE",
                    f"ปิดออเดอร์อัตโนมัติ #{tr.ticket} {tr.symbol} ({tr.close_reason}) PnL {tr.profit:+.2f} USD",
                )
                if tr.profit < 0:
                    self._last_loss_bar_time[tr.symbol] = tr.close_time

        # Trailing Stop & Breakeven management
        magic = None if isinstance(broker, PaperBroker) else self.config.magic_number
        for pos in broker.get_open_positions(magic=magic):
            norm = normalize_symbol(pos.symbol)
            spec = broker.get_symbol_spec(norm)
            cur_atr = atr_by_sym.get(norm, 0.0)
            if cur_atr <= 0:
                continue
            new_sl = RiskManager.compute_trailing_sl(
                pos, pos.current_price, cur_atr, spec, self.config
            )
            if new_sl is not None:
                ok, msg = broker.modify_sl_tp(pos.ticket, new_sl, pos.tp)
                if ok:
                    self.db.add_log("INFO", "RISK", f"เลื่อน SL ป้องกันกำไร #{pos.ticket} {pos.symbol} -> {new_sl}")

    def _scan_cycle_sync(self, force: bool = False) -> list[TradeSignal]:
        self._sync_prices_and_trailing()
        generated: list[TradeSignal] = []
        broker = self.active_broker
        account = broker.get_account_info()
        now_ts = int(datetime.now(timezone.utc).timestamp())
        self._last_scan_time = now_ts
        self.db.add_equity_snapshot(now_ts, account.mode, account.balance, account.equity)

        for sym in self.config.symbols:
            norm = normalize_symbol(sym)
            for tf in self.config.timeframes:
                df, data_source = self.feed.get_ohlcv(
                    norm,
                    tf,
                    bars=320,
                    prefer_mt5=(self.config.execution_mode == "mt5"),
                    cache_ttl=12.0,
                )
                if len(df) < 50:
                    continue

                # Evaluate latest closed bar (df.iloc[:-1]) to prevent repainting
                closed_df = df.iloc[:-1].reset_index(drop=True)
                closed_bar_time = int(closed_df["time"].iloc[-1])
                key = (norm, tf.upper())
                is_new_bar = self._last_eval_bar.get(key) != closed_bar_time

                if not force and not is_new_bar:
                    continue
                self._last_eval_bar[key] = closed_bar_time

                ml_pred = self.models.predict_or_train(
                    norm,
                    tf,
                    closed_df,
                    pattern_detector=self.detector,
                    data_source=data_source,
                    auto_train=True,
                )
                sig, patterns, _ = self.signal_engine.evaluate(
                    symbol=norm,
                    timeframe=tf,
                    df=closed_df,
                    ml_prediction=ml_pred,
                    config=self.config,
                    exclude_forming_bar=False,
                )

                # Attempt Auto-Trade when enabled and signal is actionable
                if sig.action in ("BUY", "SELL"):
                    if self.config.auto_trade:
                        sig = self._try_execute_signal(sig, closed_df, broker)
                    else:
                        sig = sig.model_copy(
                            update={"status": "SIGNAL_ONLY"}
                        )

                self._latest_signals[key] = sig
                if sig.action in ("BUY", "SELL") or is_new_bar:
                    self.db.add_signal(sig.model_dump())
                    generated.append(sig)

        return generated

    def _try_execute_signal(
        self,
        sig: TradeSignal,
        df,
        broker: BrokerAdapter,
    ) -> TradeSignal:
        account = broker.get_account_info()
        magic = None if isinstance(broker, PaperBroker) else self.config.magic_number
        open_positions = broker.get_open_positions(magic=magic)
        spec = broker.get_symbol_spec(sig.symbol)
        quote = broker.get_quote(sig.symbol)
        spread = quote.spread_price if quote else spec.typical_spread_points * spec.point
        cur_atr = float(atr_series(df["high"], df["low"], df["close"], 14).iloc[-1])

        tf_sec = Timeframe(sig.timeframe.upper()).seconds
        last_loss_ts = self._last_loss_bar_time.get(sig.symbol)
        bars_since_loss = (
            int((sig.timestamp - last_loss_ts) // tf_sec)
            if last_loss_ts is not None and sig.timestamp >= last_loss_ts
            else None
        )

        allowed, reason = RiskManager.check_trade_allowed(
            account=account,
            open_positions=open_positions,
            symbol=sig.symbol,
            spread_price=spread,
            atr_val=cur_atr,
            config=self.config,
            bars_since_last_loss=bars_since_loss,
        )
        if not allowed:
            self.db.add_log("WARN", "RISK", f"{sig.symbol} {sig.timeframe} ถูกระงับ: {reason}")
            return sig.model_copy(update={"status": "FILTERED", "filter_reason": reason})

        lots = RiskManager.calculate_lot_size(
            account.equity,
            self.config.risk_per_trade_pct,
            sig.entry_price,
            sig.stop_loss,
            spec,
            self.config.max_lot_size,
        )
        pat_name = sig.patterns[0].name if sig.patterns else "AI Signal"
        ml_conf = sig.ml_prediction.prob_buy if sig.action == "BUY" else sig.ml_prediction.prob_sell

        ok, msg, pos = broker.place_order(
            symbol=sig.symbol,
            side=sig.action,
            volume=lots,
            sl=sig.stop_loss,
            tp=sig.take_profit,
            config=self.config,
            timeframe=sig.timeframe,
            pattern_name=pat_name,
            ml_confidence=ml_conf,
        )
        if ok and pos is not None:
            self.db.add_log("INFO", "TRADE", msg)
            return sig.model_copy(update={"status": "EXECUTED"})
        self.db.add_log("ERROR", "TRADE", msg)
        return sig.model_copy(update={"status": "FILTERED", "filter_reason": msg})

    # --- Market View & Actions ---
    def get_market_snapshot(self, symbol: str, timeframe: str, bars: int = 280) -> dict[str, Any]:
        sym = normalize_symbol(symbol)
        tf = timeframe.upper()
        spec = self.active_broker.get_symbol_spec(sym)
        df, data_source = self.feed.get_ohlcv(
            sym,
            tf,
            bars=bars,
            prefer_mt5=(self.config.execution_mode == "mt5"),
            cache_ttl=10.0,
        )
        if df.empty:
            return {"symbol": sym, "timeframe": tf, "candles": [], "data_source": data_source}

        ema20 = ema(df["close"], 20)
        ema50 = ema(df["close"], 50)

        candles = [
            {
                "time": int(r.time),
                "open": round(float(r.open), spec.digits),
                "high": round(float(r.high), spec.digits),
                "low": round(float(r.low), spec.digits),
                "close": round(float(r.close), spec.digits),
                "volume": float(r.volume),
                "ema20": round(float(e20), spec.digits),
                "ema50": round(float(e50), spec.digits),
            }
            for r, e20, e50 in zip(df.itertuples(index=False), ema20, ema50)
        ]

        # Evaluate on closed bars for non-repainting pattern & signal overlay
        eval_df = df.iloc[:-1].reset_index(drop=True) if len(df) > 60 else df
        ml_pred = self.models.predict_or_train(
            sym,
            tf,
            eval_df,
            pattern_detector=self.detector,
            data_source=data_source,
            auto_train=True,
        )
        sig, patterns, sr_zones = self.signal_engine.evaluate(
            symbol=sym,
            timeframe=tf,
            df=eval_df,
            ml_prediction=ml_pred,
            config=self.config,
            exclude_forming_bar=False,
        )
        self._latest_signals[(sym, tf)] = sig

        # Keep quote synced in Paper mode
        if isinstance(self.active_broker, PaperBroker):
            self.active_broker.update_quote(sym, float(df["close"].iloc[-1]), int(df["time"].iloc[-1]))

        return {
            "symbol": sym,
            "timeframe": tf,
            "spec": spec.model_dump(),
            "data_source": data_source,
            "candles": candles,
            "patterns": [p.model_dump() for p in patterns],
            "sr_zones": [z.model_dump() for z in sr_zones],
            "signal": sig.model_dump(),
            "ml_prediction": ml_pred.model_dump(),
        }

    def train_model(self, symbol: str, timeframe: str, bars: int = 800) -> dict[str, Any]:
        sym = normalize_symbol(symbol)
        tf = timeframe.upper()
        df, data_source = self.feed.get_ohlcv(
            sym,
            tf,
            bars=bars,
            prefer_mt5=(self.config.execution_mode == "mt5"),
            cache_ttl=30.0,
        )
        model = self.models.train_and_save(
            sym,
            tf,
            df,
            pattern_detector=self.detector,
            data_source=data_source,
        )
        self.db.add_log(
            "INFO",
            "ML",
            f"เทรนโมเดล LightGBM {sym} {tf} สำเร็จ (Val Acc {model.metrics['val_accuracy']:.1%}, Dir Acc {model.metrics['directional_accuracy']:.1%})",
        )
        return model.metrics

    def execute_manual_order(
        self, symbol: str, timeframe: str, side: str
    ) -> tuple[bool, str, Position | None]:
        sym = normalize_symbol(symbol)
        tf = timeframe.upper()
        broker = self.active_broker
        df, _ = self.feed.get_ohlcv(
            sym,
            tf,
            bars=120,
            prefer_mt5=(self.config.execution_mode == "mt5"),
            cache_ttl=5.0,
        )
        if df.empty:
            return False, f"ไม่สามารถดึงราคา {sym} ได้", None

        close_px = float(df["close"].iloc[-1])
        last_ts = int(df["time"].iloc[-1])
        if isinstance(broker, PaperBroker):
            broker.update_quote(sym, close_px, last_ts)

        spec = broker.get_symbol_spec(sym)
        quote = broker.get_quote(sym)
        entry = (quote.ask if side == "BUY" else quote.bid) if quote else close_px
        spread = quote.spread_price if quote else spec.typical_spread_points * spec.point
        cur_atr = float(atr_series(df["high"], df["low"], df["close"], 14).iloc[-1])
        cur_atr = max(cur_atr, spec.point * 10)

        sl_dist = self.config.sl_atr_mult * cur_atr
        tp_dist = self.config.tp_atr_mult * cur_atr
        sl = round(entry - sl_dist if side == "BUY" else entry + sl_dist, spec.digits)
        tp = round(entry + tp_dist if side == "BUY" else entry - tp_dist, spec.digits)

        account = broker.get_account_info()
        magic = None if isinstance(broker, PaperBroker) else self.config.magic_number
        open_positions = broker.get_open_positions(magic=magic)
        allowed, reason = RiskManager.check_trade_allowed(
            account=account,
            open_positions=open_positions,
            symbol=sym,
            spread_price=spread,
            atr_val=cur_atr,
            config=self.config,
        )
        if not allowed:
            return False, reason, None

        lots = RiskManager.calculate_lot_size(
            account.equity,
            self.config.risk_per_trade_pct,
            entry,
            sl,
            spec,
            self.config.max_lot_size,
        )
        ok, msg, pos = broker.place_order(
            symbol=sym,
            side=side,
            volume=lots,
            sl=sl,
            tp=tp,
            config=self.config,
            timeframe=tf,
            pattern_name="Manual Trade",
            ml_confidence=0.0,
        )
        self.db.add_log("INFO" if ok else "ERROR", "TRADE", msg)
        return ok, msg, pos

    def close_position(self, ticket: int) -> tuple[bool, str, TradeRecord | None]:
        broker = self.active_broker
        ok, msg, rec = broker.close_position(ticket, reason="MANUAL")
        if ok and rec is not None and isinstance(broker, MT5Broker):
            self.db.add_trade_record(rec)
        self.db.add_log("INFO" if ok else "ERROR", "TRADE", msg)
        return ok, msg, rec

    def set_auto_trade(self, enabled: bool) -> BotConfig:
        self.config = self.config.model_copy(update={"auto_trade": enabled})
        self.db.save_config(self.config)
        self.db.add_log(
            "INFO",
            "BOT",
            "เปิดระบบ AI เทรดอัตโนมัติ (AUTO TRADE ON)" if enabled else "ปิดระบบเทรดอัตโนมัติ (เข้าสู่โหมดสแกนสัญญาณอย่างเดียว)",
        )
        return self.config

    def kill_switch(self, close_positions: bool = True) -> dict[str, Any]:
        self.config = self.config.model_copy(update={"auto_trade": False})
        self.db.save_config(self.config)
        closed: list[TradeRecord] = []
        if close_positions:
            broker = self.active_broker
            magic = None if isinstance(broker, PaperBroker) else self.config.magic_number
            closed = broker.close_all_positions(magic=magic, reason="KILL_SWITCH")
            if isinstance(broker, MT5Broker):
                for rec in closed:
                    self.db.add_trade_record(rec)
        self.db.add_log(
            "WARN",
            "RISK",
            f"KILL SWITCH ทำงาน: ปิด Auto-Trade และปิดออเดอร์ทั้งหมด {len(closed)} ไม้",
        )
        return {"auto_trade": False, "closed_count": len(closed)}

    def update_config(self, updates: dict[str, Any]) -> BotConfig:
        # Keep symbols normalized & unique
        if "symbols" in updates and isinstance(updates["symbols"], list):
            cleaned: list[str] = []
            for s in updates["symbols"]:
                ns = normalize_symbol(str(s))
                if ns and ns not in cleaned:
                    cleaned.append(ns)
            if cleaned:
                updates["symbols"] = cleaned
            else:
                updates.pop("symbols")
        if "timeframes" in updates and isinstance(updates["timeframes"], list):
            valid_tfs = [tf.value for tf in Timeframe]
            tfs = [str(t).upper() for t in updates["timeframes"] if str(t).upper() in valid_tfs]
            if tfs:
                updates["timeframes"] = list(dict.fromkeys(tfs))
            else:
                updates.pop("timeframes")
        if "active_symbol" in updates:
            updates["active_symbol"] = normalize_symbol(str(updates["active_symbol"]))
        if "active_timeframe" in updates:
            updates["active_timeframe"] = str(updates["active_timeframe"]).upper()

        merged = self.config.model_dump()
        merged.update({k: v for k, v in updates.items() if v is not None})
        self.config = BotConfig(**merged)
        self.db.save_config(self.config)
        self.db.add_log("INFO", "SETTINGS", "บันทึกการตั้งค่าบอทและความเสี่ยงเรียบร้อย")
        return self.config

    def test_mt5_connection(self, conn: MT5ConnectionConfig) -> tuple[bool, str, dict[str, Any]]:
        return self.mt5_broker.connect(
            path=conn.mt5_path,
            login=conn.mt5_login,
            password=conn.mt5_password,
            server=conn.mt5_server,
        )

    def connect_mt5_and_switch(self, conn: MT5ConnectionConfig) -> tuple[bool, str, dict[str, Any]]:
        ok, msg, info = self.test_mt5_connection(conn)
        if ok:
            self.update_config(
                {
                    "execution_mode": "mt5",
                    "mt5_path": conn.mt5_path,
                    "mt5_login": conn.mt5_login,
                    "mt5_password": conn.mt5_password,
                    "mt5_server": conn.mt5_server,
                }
            )
            self.feed.clear_cache()
        self.db.add_log("INFO" if ok else "ERROR", "MT5", msg)
        return ok, msg, info

    def reset_paper_account(self, initial_balance: float | None = None) -> AccountInfo:
        bal = initial_balance if initial_balance is not None else self.config.paper_initial_balance
        acc = self.paper_broker.reset_account(bal)
        self.db.add_log("INFO", "PAPER", f"รีเซ็ตบัญชี Paper Demo เป็น {bal:,.2f} USD")
        return acc

    def run_backtest(self, req: BacktestRequest) -> BacktestResult:
        res = self.backtester.run(req, self.config)
        self.db.add_log(
            "INFO",
            "BACKTEST",
            f"Backtest {res.symbol} {res.timeframe}: WinRate {res.metrics.win_rate:.1f}% | Net {res.metrics.net_profit:+.2f} USD | PF {res.metrics.profit_factor:.2f}",
        )
        return res

    def get_public_config(self) -> dict[str, Any]:
        d = self.config.model_dump()
        d["mt5_password"] = "••••••••" if self.config.mt5_password else ""
        return d

    def get_status_payload(self) -> dict[str, Any]:
        broker = self.active_broker
        account: AccountInfo = broker.get_account_info()
        magic = None if isinstance(broker, PaperBroker) else self.config.magic_number
        positions = broker.get_open_positions(magic=magic)
        return {
            "engine_running": self._engine_running,
            "auto_trade": self.config.auto_trade,
            "execution_mode": self.config.execution_mode,
            "mt5_connected": self.mt5_broker.is_connected(),
            "mt5_trade_allowed": self.mt5_broker.is_trade_allowed(),
            "mt5_package_available": self.mt5_broker.package_available,
            "last_scan_time": self._last_scan_time,
            "account": account.model_dump(),
            "positions": [p.model_dump() for p in positions],
            "config": self.get_public_config(),
            "models": self.models.list_models_summary(),
            "latest_signals": [s.model_dump() for s in self._latest_signals.values()],
        }
