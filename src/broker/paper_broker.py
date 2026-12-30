"""Persistent SQLite-backed Paper / Demo trading broker."""

from __future__ import annotations

import uuid
from datetime import datetime, timezone

from src.broker.base import BrokerAdapter, Quote
from src.data.symbols import get_symbol_spec, normalize_symbol
from src.models import AccountInfo, BotConfig, Position, SymbolSpec, TradeRecord
from src.risk.manager import RiskManager
from src.storage.db import Database


def _utc_day_key() -> str:
    return datetime.now(timezone.utc).strftime("%Y-%m-%d")


class PaperBroker(BrokerAdapter):
    """Virtual Demo broker with persistent SQLite positions, realistic spread, and SL/TP execution."""

    def __init__(self, db: Database, initial_balance: float = 10000.0, leverage: int = 100) -> None:
        self.db = db
        self.leverage = leverage
        self.db.ensure_paper_account(initial_balance)
        self._quotes: dict[str, Quote] = {}

    def is_connected(self) -> bool:
        return True

    def update_quote(self, symbol: str, mid_price: float, timestamp: int | None = None) -> Quote:
        sym = normalize_symbol(symbol)
        spec = get_symbol_spec(sym)
        spread = spec.typical_spread_points * spec.point
        half = spread * 0.5
        ts = int(datetime.now(timezone.utc).timestamp()) if timestamp is None else int(timestamp)
        q = Quote(
            symbol=sym,
            bid=round(mid_price - half, spec.digits),
            ask=round(mid_price + half, spec.digits),
            spread_price=spread,
            time=ts,
        )
        self._quotes[sym] = q
        return q

    def sync_market_prices(self, prices_by_symbol: dict[str, tuple[float, int]]) -> list[TradeRecord]:
        """Update live floating PnL and close any position whose SL or TP has been hit."""
        for sym, (price, ts) in prices_by_symbol.items():
            self.update_quote(sym, price, ts)

        closed_trades: list[TradeRecord] = []
        rows = self.db.list_paper_positions()
        for row in rows:
            sym = row["symbol"]
            q = self._quotes.get(sym)
            if q is None:
                continue
            spec = get_symbol_spec(sym)
            side = row["side"]
            mark_price = q.bid if side == "BUY" else q.ask
            pnl = RiskManager.calculate_pnl(side, float(row["open_price"]), mark_price, float(row["volume"]), spec)
            self.db.update_paper_position(int(row["ticket"]), current_price=mark_price, profit=pnl)

            sl = float(row["sl"])
            tp = float(row["tp"])
            close_reason = ""
            if side == "BUY":
                if sl > 0 and mark_price <= sl:
                    close_reason = "SL"
                elif tp > 0 and mark_price >= tp:
                    close_reason = "TP"
            else:
                if sl > 0 and mark_price >= sl:
                    close_reason = "SL"
                elif tp > 0 and mark_price <= tp:
                    close_reason = "TP"

            if close_reason:
                ok, _, rec = self.close_position(int(row["ticket"]), reason=close_reason)
                if ok and rec is not None:
                    closed_trades.append(rec)

        self._refresh_equity_stats()
        return closed_trades

    def _refresh_equity_stats(self) -> AccountInfo:
        acc = self.db.ensure_paper_account()
        positions = self.get_open_positions()
        floating = sum(p.profit for p in positions)
        balance = float(acc["balance"])
        equity = balance + floating
        peak_equity = max(float(acc["peak_equity"]), equity)

        today = _utc_day_key()
        day_start = float(acc["day_start_equity"])
        if acc["day_key"] != today:
            day_start = equity
            self.db.update_paper_account_stats(
                peak_equity=peak_equity,
                day_start_equity=day_start,
                day_key=today,
            )
        elif peak_equity > float(acc["peak_equity"]):
            self.db.update_paper_account_stats(peak_equity=peak_equity)

        daily_pnl_pct = ((equity - day_start) / day_start * 100.0) if day_start > 0 else 0.0
        drawdown_pct = ((peak_equity - equity) / peak_equity * 100.0) if peak_equity > 0 else 0.0

        margin_used = 0.0
        for p in positions:
            spec = get_symbol_spec(p.symbol)
            margin_used += (p.volume * spec.contract_size * p.open_price) / max(1, self.leverage)

        return AccountInfo(
            mode="paper",
            connected=True,
            is_demo=True,
            trade_mode_label="PAPER DEMO",
            login=9990001,
            server="AuraQuant Paper Simulator",
            currency="USD",
            balance=round(balance, 2),
            equity=round(equity, 2),
            floating_pnl=round(floating, 2),
            margin=round(margin_used, 2),
            free_margin=round(max(0.0, equity - margin_used), 2),
            leverage=self.leverage,
            peak_equity=round(peak_equity, 2),
            day_start_equity=round(day_start, 2),
            daily_pnl_pct=round(daily_pnl_pct, 2),
            drawdown_pct=round(max(0.0, drawdown_pct), 2),
        )

    def get_account_info(self) -> AccountInfo:
        return self._refresh_equity_stats()

    def get_open_positions(self, magic: int | None = None) -> list[Position]:
        rows = self.db.list_paper_positions()
        out: list[Position] = []
        for r in rows:
            if magic is not None and int(r["magic"]) != magic:
                continue
            out.append(
                Position(
                    ticket=int(r["ticket"]),
                    symbol=r["symbol"],
                    side=r["side"],
                    volume=float(r["volume"]),
                    open_price=float(r["open_price"]),
                    current_price=float(r["current_price"]),
                    sl=float(r["sl"]),
                    tp=float(r["tp"]),
                    profit=float(r["profit"]),
                    open_time=int(r["open_time"]),
                    magic=int(r["magic"]),
                    comment=r["comment"],
                    timeframe=r["timeframe"],
                    pattern_name=r["pattern_name"],
                )
            )
        return out

    def get_symbol_spec(self, symbol: str) -> SymbolSpec:
        return get_symbol_spec(symbol)

    def get_quote(self, symbol: str) -> Quote | None:
        return self._quotes.get(normalize_symbol(symbol))

    def place_order(
        self,
        *,
        symbol: str,
        side: str,
        volume: float,
        sl: float,
        tp: float,
        config: BotConfig,
        timeframe: str = "M15",
        pattern_name: str = "",
        ml_confidence: float = 0.0,
    ) -> tuple[bool, str, Position | None]:
        sym = normalize_symbol(symbol)
        spec = get_symbol_spec(sym)
        q = self._quotes.get(sym)
        if q is None:
            return False, f"ยังไม่มีราคาตลาดล่าสุดของ {sym}", None

        entry = q.ask if side == "BUY" else q.bid
        ticket = self.db.allocate_paper_ticket()
        now_ts = int(datetime.now(timezone.utc).timestamp())
        pos = Position(
            ticket=ticket,
            symbol=sym,
            side=side,  # type: ignore[arg-type]
            volume=round(volume, 2),
            open_price=round(entry, spec.digits),
            current_price=round(q.bid if side == "BUY" else q.ask, spec.digits),
            sl=round(sl, spec.digits),
            tp=round(tp, spec.digits),
            profit=RiskManager.calculate_pnl(side, entry, q.bid if side == "BUY" else q.ask, volume, spec),
            open_time=now_ts,
            magic=config.magic_number,
            comment=f"AQ:{pattern_name[:18]}" if pattern_name else "AQ:AUTO",
            timeframe=timeframe,
            pattern_name=pattern_name,
        )
        self.db.insert_paper_position(pos, ml_confidence=ml_confidence)
        self._refresh_equity_stats()
        return True, f"เปิดออเดอร์ Paper {side} {sym} {volume:.2f} lot @ {entry:.{spec.digits}f}", pos

    def modify_sl_tp(self, ticket: int, sl: float, tp: float) -> tuple[bool, str]:
        self.db.update_paper_position(ticket, sl=sl, tp=tp)
        return True, f"อัปเดต SL/TP ของ #{ticket} สำเร็จ"

    def close_position(
        self, ticket: int, reason: str = "MANUAL"
    ) -> tuple[bool, str, TradeRecord | None]:
        row = self.db.delete_paper_position(ticket)
        if not row:
            return False, f"ไม่พบออเดอร์ #{ticket}", None

        sym = row["symbol"]
        spec = get_symbol_spec(sym)
        q = self._quotes.get(sym)
        side = row["side"]
        open_price = float(row["open_price"])
        if q is not None:
            close_price = q.bid if side == "BUY" else q.ask
        else:
            close_price = float(row["current_price"])

        if reason == "SL" and float(row["sl"]) > 0:
            close_price = float(row["sl"])
        elif reason == "TP" and float(row["tp"]) > 0:
            close_price = float(row["tp"])

        volume = float(row["volume"])
        pnl = RiskManager.calculate_pnl(side, open_price, close_price, volume, spec)
        init_risk_dist = abs(open_price - float(row["sl"]))
        if init_risk_dist > spec.point:
            signed_move = (close_price - open_price) if side == "BUY" else (open_price - close_price)
            r_mult = round(signed_move / init_risk_dist, 2)
        else:
            r_mult = 0.0

        acc = self.db.ensure_paper_account()
        new_balance = round(float(acc["balance"]) + pnl, 2)
        self.db.update_paper_account_stats(balance=new_balance)

        close_ts = int(datetime.now(timezone.utc).timestamp())
        rec = TradeRecord(
            id=str(uuid.uuid4())[:12],
            ticket=ticket,
            symbol=sym,
            timeframe=row["timeframe"],
            side=side,
            volume=volume,
            open_price=open_price,
            close_price=round(close_price, spec.digits),
            sl=float(row["sl"]),
            tp=float(row["tp"]),
            profit=pnl,
            r_multiple=r_mult,
            open_time=int(row["open_time"]),
            close_time=close_ts,
            close_reason=reason,
            pattern_name=row["pattern_name"],
            ml_confidence=float(row.get("ml_confidence", 0.0)),
            mode="paper",
        )
        self.db.add_trade_record(rec)
        self._refresh_equity_stats()
        return True, f"ปิดออเดอร์ #{ticket} ({reason}) กำไร/ขาดทุน {pnl:+.2f} USD", rec

    def reset_account(self, initial_balance: float = 10000.0) -> AccountInfo:
        self.db.reset_paper_account(initial_balance)
        return self._refresh_equity_stats()
