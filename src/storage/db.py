"""Thread-safe SQLite database for configuration, paper positions, signals, journal, and logs."""

from __future__ import annotations

import json
import sqlite3
import threading
from datetime import datetime, timezone
from pathlib import Path
from typing import Any

from src.models import BotConfig, Position, TradeRecord


def _utc_day_key() -> str:
    return datetime.now(timezone.utc).strftime("%Y-%m-%d")


class Database:
    """SQLite storage using WAL mode and an explicit RLock for thread safety."""

    def __init__(self, db_path: Path | str) -> None:
        self.db_path = Path(db_path)
        self.db_path.parent.mkdir(parents=True, exist_ok=True)
        self._lock = threading.RLock()
        self._conn = sqlite3.connect(str(self.db_path), check_same_thread=False)
        self._conn.row_factory = sqlite3.Row
        with self._lock:
            self._conn.execute("PRAGMA journal_mode=WAL;")
            self._conn.execute("PRAGMA synchronous=NORMAL;")
            self._init_schema()

    def _init_schema(self) -> None:
        self._conn.executescript(
            """
            CREATE TABLE IF NOT EXISTS settings (
                key TEXT PRIMARY KEY,
                value_json TEXT NOT NULL
            );

            CREATE TABLE IF NOT EXISTS paper_account (
                id INTEGER PRIMARY KEY CHECK (id = 1),
                balance REAL NOT NULL,
                peak_equity REAL NOT NULL,
                day_start_equity REAL NOT NULL,
                day_key TEXT NOT NULL,
                next_ticket INTEGER NOT NULL DEFAULT 1000
            );

            CREATE TABLE IF NOT EXISTS paper_positions (
                ticket INTEGER PRIMARY KEY,
                symbol TEXT NOT NULL,
                side TEXT NOT NULL,
                volume REAL NOT NULL,
                open_price REAL NOT NULL,
                current_price REAL NOT NULL,
                sl REAL NOT NULL,
                tp REAL NOT NULL,
                profit REAL NOT NULL,
                open_time INTEGER NOT NULL,
                magic INTEGER NOT NULL DEFAULT 0,
                comment TEXT NOT NULL DEFAULT '',
                timeframe TEXT NOT NULL DEFAULT 'M15',
                pattern_name TEXT NOT NULL DEFAULT '',
                ml_confidence REAL NOT NULL DEFAULT 0.0
            );

            CREATE TABLE IF NOT EXISTS trade_journal (
                id TEXT PRIMARY KEY,
                ticket INTEGER NOT NULL,
                symbol TEXT NOT NULL,
                timeframe TEXT NOT NULL,
                side TEXT NOT NULL,
                volume REAL NOT NULL,
                open_price REAL NOT NULL,
                close_price REAL NOT NULL,
                sl REAL NOT NULL,
                tp REAL NOT NULL,
                profit REAL NOT NULL,
                r_multiple REAL NOT NULL,
                open_time INTEGER NOT NULL,
                close_time INTEGER NOT NULL,
                close_reason TEXT NOT NULL,
                pattern_name TEXT NOT NULL DEFAULT '',
                ml_confidence REAL NOT NULL DEFAULT 0.0,
                mode TEXT NOT NULL DEFAULT 'paper'
            );

            CREATE TABLE IF NOT EXISTS signals_log (
                id TEXT PRIMARY KEY,
                timestamp INTEGER NOT NULL,
                symbol TEXT NOT NULL,
                timeframe TEXT NOT NULL,
                action TEXT NOT NULL,
                composite_score REAL NOT NULL,
                entry_price REAL NOT NULL,
                stop_loss REAL NOT NULL,
                take_profit REAL NOT NULL,
                risk_reward REAL NOT NULL,
                status TEXT NOT NULL,
                filter_reason TEXT NOT NULL DEFAULT '',
                reason_th TEXT NOT NULL DEFAULT '',
                payload_json TEXT NOT NULL
            );

            CREATE TABLE IF NOT EXISTS equity_snapshots (
                id INTEGER PRIMARY KEY AUTOINCREMENT,
                timestamp INTEGER NOT NULL,
                mode TEXT NOT NULL,
                balance REAL NOT NULL,
                equity REAL NOT NULL
            );

            CREATE TABLE IF NOT EXISTS bot_logs (
                id INTEGER PRIMARY KEY AUTOINCREMENT,
                timestamp INTEGER NOT NULL,
                level TEXT NOT NULL,
                category TEXT NOT NULL,
                message TEXT NOT NULL
            );
            """
        )
        self._conn.commit()

    def close(self) -> None:
        with self._lock:
            self._conn.close()

    # --- Settings ---
    def load_config(self, default_config: BotConfig) -> BotConfig:
        with self._lock:
            row = self._conn.execute(
                "SELECT value_json FROM settings WHERE key = 'bot_config'"
            ).fetchone()
            if not row:
                self.save_config(default_config)
                return default_config
            try:
                raw = json.loads(row["value_json"])
                merged = default_config.model_dump()
                merged.update(raw)
                return BotConfig(**merged)
            except Exception:
                return default_config

    def save_config(self, config: BotConfig) -> None:
        with self._lock:
            payload = config.model_dump_json()
            self._conn.execute(
                "INSERT INTO settings(key, value_json) VALUES('bot_config', ?) "
                "ON CONFLICT(key) DO UPDATE SET value_json = excluded.value_json",
                (payload,),
            )
            self._conn.commit()

    # --- Paper account ---
    def ensure_paper_account(self, initial_balance: float = 10000.0) -> dict[str, Any]:
        with self._lock:
            row = self._conn.execute(
                "SELECT * FROM paper_account WHERE id = 1"
            ).fetchone()
            if not row:
                day_key = _utc_day_key()
                self._conn.execute(
                    "INSERT INTO paper_account(id, balance, peak_equity, day_start_equity, day_key, next_ticket) "
                    "VALUES(1, ?, ?, ?, ?, 1000)",
                    (initial_balance, initial_balance, initial_balance, day_key),
                )
                self._conn.commit()
                row = self._conn.execute(
                    "SELECT * FROM paper_account WHERE id = 1"
                ).fetchone()
            return dict(row)

    def reset_paper_account(self, initial_balance: float = 10000.0) -> dict[str, Any]:
        with self._lock:
            day_key = _utc_day_key()
            self._conn.execute("DELETE FROM paper_positions")
            self._conn.execute("DELETE FROM paper_account")
            self._conn.execute(
                "INSERT INTO paper_account(id, balance, peak_equity, day_start_equity, day_key, next_ticket) "
                "VALUES(1, ?, ?, ?, ?, 1000)",
                (initial_balance, initial_balance, initial_balance, day_key),
            )
            self._conn.commit()
            return dict(
                self._conn.execute("SELECT * FROM paper_account WHERE id = 1").fetchone()
            )

    def update_paper_account_stats(
        self,
        *,
        balance: float | None = None,
        peak_equity: float | None = None,
        day_start_equity: float | None = None,
        day_key: str | None = None,
    ) -> dict[str, Any]:
        with self._lock:
            acc = self.ensure_paper_account()
            new_balance = acc["balance"] if balance is None else balance
            new_peak = acc["peak_equity"] if peak_equity is None else peak_equity
            new_day_start = (
                acc["day_start_equity"] if day_start_equity is None else day_start_equity
            )
            new_day_key = acc["day_key"] if day_key is None else day_key
            self._conn.execute(
                "UPDATE paper_account SET balance=?, peak_equity=?, day_start_equity=?, day_key=? WHERE id=1",
                (new_balance, new_peak, new_day_start, new_day_key),
            )
            self._conn.commit()
            return dict(
                self._conn.execute("SELECT * FROM paper_account WHERE id = 1").fetchone()
            )

    def allocate_paper_ticket(self) -> int:
        with self._lock:
            acc = self.ensure_paper_account()
            ticket = int(acc["next_ticket"])
            self._conn.execute(
                "UPDATE paper_account SET next_ticket = ? WHERE id = 1", (ticket + 1,)
            )
            self._conn.commit()
            return ticket

    # --- Paper positions ---
    def list_paper_positions(self) -> list[dict[str, Any]]:
        with self._lock:
            rows = self._conn.execute(
                "SELECT * FROM paper_positions ORDER BY open_time DESC"
            ).fetchall()
            return [dict(r) for r in rows]

    def insert_paper_position(self, pos: Position, ml_confidence: float = 0.0) -> None:
        with self._lock:
            self._conn.execute(
                """
                INSERT INTO paper_positions(
                    ticket, symbol, side, volume, open_price, current_price,
                    sl, tp, profit, open_time, magic, comment, timeframe, pattern_name, ml_confidence
                ) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)
                """,
                (
                    pos.ticket,
                    pos.symbol,
                    pos.side,
                    pos.volume,
                    pos.open_price,
                    pos.current_price,
                    pos.sl,
                    pos.tp,
                    pos.profit,
                    pos.open_time,
                    pos.magic,
                    pos.comment,
                    pos.timeframe,
                    pos.pattern_name,
                    ml_confidence,
                ),
            )
            self._conn.commit()

    def update_paper_position(
        self,
        ticket: int,
        *,
        current_price: float | None = None,
        profit: float | None = None,
        sl: float | None = None,
        tp: float | None = None,
    ) -> None:
        with self._lock:
            row = self._conn.execute(
                "SELECT * FROM paper_positions WHERE ticket = ?", (ticket,)
            ).fetchone()
            if not row:
                return
            self._conn.execute(
                "UPDATE paper_positions SET current_price=?, profit=?, sl=?, tp=? WHERE ticket=?",
                (
                    row["current_price"] if current_price is None else current_price,
                    row["profit"] if profit is None else profit,
                    row["sl"] if sl is None else sl,
                    row["tp"] if tp is None else tp,
                    ticket,
                ),
            )
            self._conn.commit()

    def delete_paper_position(self, ticket: int) -> dict[str, Any] | None:
        with self._lock:
            row = self._conn.execute(
                "SELECT * FROM paper_positions WHERE ticket = ?", (ticket,)
            ).fetchone()
            if not row:
                return None
            self._conn.execute(
                "DELETE FROM paper_positions WHERE ticket = ?", (ticket,)
            )
            self._conn.commit()
            return dict(row)

    # --- Trade journal ---
    def add_trade_record(self, trade: TradeRecord) -> None:
        with self._lock:
            self._conn.execute(
                """
                INSERT OR REPLACE INTO trade_journal(
                    id, ticket, symbol, timeframe, side, volume, open_price, close_price,
                    sl, tp, profit, r_multiple, open_time, close_time, close_reason,
                    pattern_name, ml_confidence, mode
                ) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)
                """,
                (
                    trade.id,
                    trade.ticket,
                    trade.symbol,
                    trade.timeframe,
                    trade.side,
                    trade.volume,
                    trade.open_price,
                    trade.close_price,
                    trade.sl,
                    trade.tp,
                    trade.profit,
                    trade.r_multiple,
                    trade.open_time,
                    trade.close_time,
                    trade.close_reason,
                    trade.pattern_name,
                    trade.ml_confidence,
                    trade.mode,
                ),
            )
            self._conn.commit()

    def list_trades(self, limit: int = 100) -> list[TradeRecord]:
        with self._lock:
            rows = self._conn.execute(
                "SELECT * FROM trade_journal ORDER BY close_time DESC LIMIT ?",
                (limit,),
            ).fetchall()
            return [TradeRecord(**dict(r)) for r in rows]

    # --- Signals log ---
    def add_signal(self, signal_dict: dict[str, Any]) -> None:
        with self._lock:
            self._conn.execute(
                """
                INSERT OR REPLACE INTO signals_log(
                    id, timestamp, symbol, timeframe, action, composite_score,
                    entry_price, stop_loss, take_profit, risk_reward, status,
                    filter_reason, reason_th, payload_json
                ) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)
                """,
                (
                    signal_dict["id"],
                    signal_dict["timestamp"],
                    signal_dict["symbol"],
                    signal_dict["timeframe"],
                    signal_dict["action"],
                    signal_dict["composite_score"],
                    signal_dict["entry_price"],
                    signal_dict["stop_loss"],
                    signal_dict["take_profit"],
                    signal_dict["risk_reward"],
                    signal_dict["status"],
                    signal_dict.get("filter_reason", ""),
                    signal_dict.get("reason_th", ""),
                    json.dumps(signal_dict, ensure_ascii=False),
                ),
            )
            self._conn.commit()

    def list_signals(self, limit: int = 80) -> list[dict[str, Any]]:
        with self._lock:
            rows = self._conn.execute(
                "SELECT payload_json FROM signals_log ORDER BY timestamp DESC LIMIT ?",
                (limit,),
            ).fetchall()
            out: list[dict[str, Any]] = []
            for r in rows:
                try:
                    out.append(json.loads(r["payload_json"]))
                except Exception:
                    continue
            return out

    # --- Equity snapshots ---
    def add_equity_snapshot(
        self, timestamp: int, mode: str, balance: float, equity: float
    ) -> None:
        with self._lock:
            last = self._conn.execute(
                "SELECT timestamp, equity FROM equity_snapshots ORDER BY id DESC LIMIT 1"
            ).fetchone()
            if last and abs(int(last["timestamp"]) - int(timestamp)) < 30 and abs(float(last["equity"]) - equity) < 0.01:
                return
            self._conn.execute(
                "INSERT INTO equity_snapshots(timestamp, mode, balance, equity) VALUES (?, ?, ?, ?)",
                (int(timestamp), mode, float(balance), float(equity)),
            )
            self._conn.execute(
                "DELETE FROM equity_snapshots WHERE id NOT IN (SELECT id FROM equity_snapshots ORDER BY id DESC LIMIT 500)"
            )
            self._conn.commit()

    def list_equity_snapshots(self, limit: int = 300) -> list[dict[str, Any]]:
        with self._lock:
            rows = self._conn.execute(
                "SELECT timestamp, mode, balance, equity FROM equity_snapshots ORDER BY id DESC LIMIT ?",
                (limit,),
            ).fetchall()
            return [dict(r) for r in reversed(rows)]

    # --- Bot logs ---
    def add_log(self, level: str, category: str, message: str, timestamp: int | None = None) -> dict[str, Any]:
        ts = int(datetime.now(timezone.utc).timestamp()) if timestamp is None else int(timestamp)
        with self._lock:
            self._conn.execute(
                "INSERT INTO bot_logs(timestamp, level, category, message) VALUES (?, ?, ?, ?)",
                (ts, level.upper(), category, message),
            )
            self._conn.execute(
                "DELETE FROM bot_logs WHERE id NOT IN (SELECT id FROM bot_logs ORDER BY id DESC LIMIT 400)"
            )
            self._conn.commit()
        return {"timestamp": ts, "level": level.upper(), "category": category, "message": message}

    def list_logs(self, limit: int = 120) -> list[dict[str, Any]]:
        with self._lock:
            rows = self._conn.execute(
                "SELECT timestamp, level, category, message FROM bot_logs ORDER BY id DESC LIMIT ?",
                (limit,),
            ).fetchall()
            return [dict(r) for r in rows]
