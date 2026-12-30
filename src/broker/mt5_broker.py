"""Official MetaTrader 5 Python API broker adapter with symbol suffix resolution & Demo-first safety."""

from __future__ import annotations

import uuid
from datetime import datetime, timezone
from typing import Any
import pandas as pd

try:
    import MetaTrader5 as mt5
except Exception:  # pragma: no cover
    mt5 = None

from src.broker.base import BrokerAdapter, Quote
from src.data.symbols import get_symbol_spec, normalize_symbol
from src.models import AccountInfo, BotConfig, Position, SymbolSpec, Timeframe, TradeRecord

_MT5_TF_MAP: dict[Timeframe, str] = {
    Timeframe.M5: "TIMEFRAME_M5",
    Timeframe.M15: "TIMEFRAME_M15",
    Timeframe.M30: "TIMEFRAME_M30",
    Timeframe.H1: "TIMEFRAME_H1",
    Timeframe.H4: "TIMEFRAME_H4",
    Timeframe.D1: "TIMEFRAME_D1",
}


class MT5Broker(BrokerAdapter):
    """Connects to local Windows MetaTrader 5 terminal via official `MetaTrader5` package."""

    def __init__(self) -> None:
        self._connected: bool = False
        self._symbol_map: dict[str, str] = {}
        self._last_error: str = ""
        self._day_start_equity: float | None = None
        self._peak_equity: float | None = None
        self._day_key: str = ""

    @property
    def package_available(self) -> bool:
        return mt5 is not None

    @property
    def last_error(self) -> str:
        return self._last_error

    def is_connected(self) -> bool:
        if mt5 is None or not self._connected:
            return False
        try:
            term = mt5.terminal_info()
            acc = mt5.account_info()
            return bool(term is not None and acc is not None and getattr(term, "connected", True))
        except Exception:
            return False

    def is_trade_allowed(self) -> bool:
        if mt5 is None or not self.is_connected():
            return False
        try:
            term = mt5.terminal_info()
            return bool(term is not None and getattr(term, "trade_allowed", False))
        except Exception:
            return False

    def connect(
        self,
        *,
        path: str = "",
        login: int | None = None,
        password: str = "",
        server: str = "",
    ) -> tuple[bool, str, dict[str, Any]]:
        if mt5 is None:
            self._last_error = "ไม่พบแพ็กเกจ MetaTrader5 ใน Python environment"
            return False, self._last_error, {}

        kwargs: dict[str, Any] = {}
        if path.strip():
            kwargs["path"] = path.strip()
        if login is not None and int(login) > 0:
            kwargs["login"] = int(login)
        if password:
            kwargs["password"] = password
        if server.strip():
            kwargs["server"] = server.strip()

        ok = mt5.initialize(**kwargs) if kwargs else mt5.initialize()
        if not ok:
            err = mt5.last_error()
            self._connected = False
            self._last_error = f"เชื่อมต่อ MT5 ไม่สำเร็จ: {err} (โปรดเปิดโปรแกรม MetaTrader 5 บน Windows และเปิด Algo Trading)"
            return False, self._last_error, {}

        term = mt5.terminal_info()
        acc = mt5.account_info()
        if acc is None:
            err = mt5.last_error()
            self._connected = False
            self._last_error = f"เปิด MT5 แล้วแต่ยังไม่ได้ล็อกอินบัญชีเทรด: {err}"
            return False, self._last_error, {}

        self._connected = True
        self._symbol_map.clear()
        self._last_error = ""

        trade_mode = int(getattr(acc, "trade_mode", 0))
        is_demo = trade_mode != getattr(mt5, "ACCOUNT_TRADE_MODE_REAL", 2)
        trade_allowed = bool(getattr(term, "trade_allowed", False)) if term else False

        info = {
            "login": int(acc.login),
            "server": str(acc.server),
            "balance": float(acc.balance),
            "equity": float(acc.equity),
            "currency": str(acc.currency),
            "leverage": int(acc.leverage),
            "is_demo": is_demo,
            "trade_allowed": trade_allowed,
            "company": str(getattr(acc, "company", "")),
        }
        msg = (
            f"เชื่อมต่อ MT5 สำเร็จ ({'DEMO' if is_demo else 'REAL'} | Login {acc.login} @ {acc.server})"
            + ("" if trade_allowed else " — คำเตือน: ปุ่ม Algo Trading ใน MT5 ยังปิดอยู่")
        )
        return True, msg, info

    def disconnect(self) -> None:
        if mt5 is not None and self._connected:
            try:
                mt5.shutdown()
            except Exception:
                pass
        self._connected = False

    def resolve_symbol(self, canonical_symbol: str) -> str | None:
        """Find actual broker symbol name handling suffixes like `XAUUSDm`, `XAUUSD.c`, `GOLD`."""
        if mt5 is None or not self.is_connected():
            return None
        sym = normalize_symbol(canonical_symbol)
        if sym in self._symbol_map:
            return self._symbol_map[sym]

        # Direct match first
        direct = mt5.symbol_info(sym)
        if direct is not None:
            mt5.symbol_select(sym, True)
            self._symbol_map[sym] = sym
            return sym

        aliases = [sym]
        if sym == "XAUUSD":
            aliases.extend(["XAUUSD#", "XAUUSDm", "XAUUSD.c", "XAUUSD.raw", "XAUUSD.a", "GOLD#", "GOLDmicro#", "GOLD"])
        elif sym == "NAS100":
            aliases.extend(["USTEC", "US100", "NAS100.c", "NDX"])
        elif sym == "US30":
            aliases.extend(["DJ30", "WS30", "US30.c"])

        all_syms = mt5.symbols_get() or []
        names = [str(s.name) for s in all_syms]

        for alias in aliases:
            if alias in names:
                mt5.symbol_select(alias, True)
                self._symbol_map[sym] = alias
                return alias

        # Prefix / substring match
        for name in names:
            upper = name.upper()
            if upper.startswith(sym) or sym in upper:
                mt5.symbol_select(name, True)
                self._symbol_map[sym] = name
                return name
        return None

    def get_ohlcv(self, symbol: str, timeframe: Timeframe, count: int = 300) -> pd.DataFrame | None:
        if mt5 is None or not self.is_connected():
            return None
        actual = self.resolve_symbol(symbol)
        if not actual:
            return None
        tf_attr = _MT5_TF_MAP.get(timeframe, "TIMEFRAME_M15")
        mt5_tf = getattr(mt5, tf_attr, None)
        if mt5_tf is None:
            return None
        rates = mt5.copy_rates_from_pos(actual, mt5_tf, 0, int(count))
        if rates is None or len(rates) == 0:
            return None
        df = pd.DataFrame(rates)
        vol_col = "tick_volume" if "tick_volume" in df.columns else "real_volume"
        return pd.DataFrame(
            {
                "time": df["time"].astype("int64"),
                "open": df["open"].astype("float64"),
                "high": df["high"].astype("float64"),
                "low": df["low"].astype("float64"),
                "close": df["close"].astype("float64"),
                "volume": df[vol_col].astype("float64") if vol_col in df.columns else 0.0,
            }
        )

    def get_account_info(self) -> AccountInfo:
        if mt5 is None or not self.is_connected():
            return AccountInfo(
                mode="mt5",
                connected=False,
                is_demo=True,
                trade_mode_label="MT5 DISCONNECTED",
                server="Not Connected",
            )
        acc = mt5.account_info()
        if acc is None:
            return AccountInfo(mode="mt5", connected=False, trade_mode_label="MT5 DISCONNECTED")

        balance = float(acc.balance)
        equity = float(acc.equity)
        floating = float(acc.profit)
        today = datetime.now(timezone.utc).strftime("%Y-%m-%d")
        if self._day_key != today or self._day_start_equity is None:
            self._day_key = today
            self._day_start_equity = equity
        if self._peak_equity is None:
            self._peak_equity = equity
        self._peak_equity = max(self._peak_equity, equity)

        daily_pnl_pct = (
            (equity - self._day_start_equity) / self._day_start_equity * 100.0
            if self._day_start_equity > 0
            else 0.0
        )
        dd_pct = (
            (self._peak_equity - equity) / self._peak_equity * 100.0
            if self._peak_equity > 0
            else 0.0
        )
        trade_mode = int(getattr(acc, "trade_mode", 0))
        is_demo = trade_mode != getattr(mt5, "ACCOUNT_TRADE_MODE_REAL", 2)
        return AccountInfo(
            mode="mt5",
            connected=True,
            is_demo=is_demo,
            trade_mode_label="MT5 DEMO" if is_demo else "MT5 LIVE (REAL)",
            login=int(acc.login),
            server=str(acc.server),
            currency=str(acc.currency),
            balance=round(balance, 2),
            equity=round(equity, 2),
            floating_pnl=round(floating, 2),
            margin=round(float(acc.margin), 2),
            free_margin=round(float(acc.margin_free), 2),
            leverage=int(acc.leverage),
            peak_equity=round(self._peak_equity, 2),
            day_start_equity=round(self._day_start_equity, 2),
            daily_pnl_pct=round(daily_pnl_pct, 2),
            drawdown_pct=round(max(0.0, dd_pct), 2),
        )

    def get_open_positions(self, magic: int | None = None) -> list[Position]:
        if mt5 is None or not self.is_connected():
            return []
        raw = mt5.positions_get() or []
        out: list[Position] = []
        buy_type = getattr(mt5, "POSITION_TYPE_BUY", 0)
        for p in raw:
            p_magic = int(getattr(p, "magic", 0))
            if magic is not None and p_magic != magic:
                continue
            side = "BUY" if int(p.type) == buy_type else "SELL"
            out.append(
                Position(
                    ticket=int(p.ticket),
                    symbol=str(p.symbol),
                    side=side,  # type: ignore[arg-type]
                    volume=float(p.volume),
                    open_price=float(p.price_open),
                    current_price=float(p.price_current),
                    sl=float(p.sl),
                    tp=float(p.tp),
                    profit=float(p.profit),
                    open_time=int(p.time),
                    magic=p_magic,
                    comment=str(getattr(p, "comment", "")),
                )
            )
        return out

    def get_symbol_spec(self, symbol: str) -> SymbolSpec:
        fallback = get_symbol_spec(symbol)
        if mt5 is None or not self.is_connected():
            return fallback
        actual = self.resolve_symbol(symbol)
        if not actual:
            return fallback
        info = mt5.symbol_info(actual)
        if info is None:
            return fallback
        return SymbolSpec(
            symbol=normalize_symbol(symbol),
            display_name=fallback.display_name,
            asset_class=fallback.asset_class,
            digits=int(info.digits),
            point=float(info.point),
            tick_size=float(info.trade_tick_size) or float(info.point),
            tick_value=float(info.trade_tick_value) or fallback.tick_value,
            contract_size=float(info.trade_contract_size) or fallback.contract_size,
            volume_min=float(info.volume_min) or 0.01,
            volume_max=float(info.volume_max) or 100.0,
            volume_step=float(info.volume_step) or 0.01,
            typical_spread_points=int(info.spread),
            yahoo_ticker=fallback.yahoo_ticker,
        )

    def get_quote(self, symbol: str) -> Quote | None:
        if mt5 is None or not self.is_connected():
            return None
        actual = self.resolve_symbol(symbol)
        if not actual:
            return None
        tick = mt5.symbol_info_tick(actual)
        if tick is None:
            return None
        return Quote(
            symbol=normalize_symbol(symbol),
            bid=float(tick.bid),
            ask=float(tick.ask),
            spread_price=max(0.0, float(tick.ask) - float(tick.bid)),
            time=int(tick.time),
        )

    @staticmethod
    def _candidate_filling_modes(symbol_info: Any) -> list[int]:
        if mt5 is None:
            return []
        fok = getattr(mt5, "ORDER_FILLING_FOK", 0)
        ioc = getattr(mt5, "ORDER_FILLING_IOC", 1)
        ret = getattr(mt5, "ORDER_FILLING_RETURN", 2)
        mask = int(getattr(symbol_info, "filling_mode", 0))
        modes: list[int] = []
        if mask & 1:
            modes.append(fok)
        if mask & 2:
            modes.append(ioc)
        modes.extend([m for m in (ioc, fok, ret) if m not in modes])
        return modes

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
        if mt5 is None or not self.is_connected():
            return False, "MT5 ยังไม่ได้เชื่อมต่อ", None

        acc = self.get_account_info()
        if not acc.is_demo and not config.allow_live_accounts:
            return False, "ปฏิเสธคำสั่ง: บัญชี MT5 เป็นบัญชีจริง (Live) และระบบตั้งป้องกัน Demo-First ไว้", None

        term = mt5.terminal_info()
        if term is not None and not getattr(term, "trade_allowed", True):
            return False, "กรุณากดเปิดปุ่ม Algo Trading ในโปรแกรม MetaTrader 5 ก่อน", None

        actual = self.resolve_symbol(symbol)
        if not actual:
            return False, f"ไม่พบ Symbol {symbol} บนโบรคเกอร์ MT5 นี้", None

        info = mt5.symbol_info(actual)
        tick = mt5.symbol_info_tick(actual)
        if info is None or tick is None:
            return False, f"ดึงข้อมูลราคา {actual} จาก MT5 ไม่สำเร็จ", None

        if int(getattr(info, "trade_mode", 4)) == 0:
            return False, f"Symbol {actual} ปิดการส่งคำสั่งเทรดบนเซิร์ฟเวอร์ MT5 นี้ (trade_mode=disabled)", None

        digits = int(info.digits)
        price = float(tick.ask if side == "BUY" else tick.bid)
        order_type = mt5.ORDER_TYPE_BUY if side == "BUY" else mt5.ORDER_TYPE_SELL

        # Respect broker minimum stops level
        min_stop_dist = max(0, int(getattr(info, "trade_stops_level", 0))) * float(info.point)
        adj_sl = round(sl, digits)
        adj_tp = round(tp, digits)
        if min_stop_dist > 0:
            if side == "BUY":
                adj_sl = min(adj_sl, round(price - min_stop_dist * 1.2, digits))
                adj_tp = max(adj_tp, round(price + min_stop_dist * 1.2, digits))
            else:
                adj_sl = max(adj_sl, round(price + min_stop_dist * 1.2, digits))
                adj_tp = min(adj_tp, round(price - min_stop_dist * 1.2, digits))

        comment = f"AQ:{pattern_name[:18]}" if pattern_name else "AQ:AUTO"
        for filling in self._candidate_filling_modes(info):
            request = {
                "action": mt5.TRADE_ACTION_DEAL,
                "symbol": actual,
                "volume": round(float(volume), 2),
                "type": order_type,
                "price": price,
                "sl": adj_sl,
                "tp": adj_tp,
                "deviation": 25,
                "magic": int(config.magic_number),
                "comment": comment,
                "type_time": mt5.ORDER_TIME_GTC,
                "type_filling": filling,
            }
            res = mt5.order_send(request)
            if res is None:
                continue
            if int(res.retcode) in (
                getattr(mt5, "TRADE_RETCODE_DONE", 10009),
                getattr(mt5, "TRADE_RETCODE_PLACED", 10008),
            ):
                pos = Position(
                    ticket=int(res.order or res.deal),
                    symbol=actual,
                    side=side,  # type: ignore[arg-type]
                    volume=round(float(volume), 2),
                    open_price=float(res.price or price),
                    current_price=price,
                    sl=adj_sl,
                    tp=adj_tp,
                    profit=0.0,
                    open_time=int(datetime.now(timezone.utc).timestamp()),
                    magic=config.magic_number,
                    comment=comment,
                    timeframe=timeframe,
                    pattern_name=pattern_name,
                )
                return True, f"ส่งคำสั่ง MT5 {side} {actual} {volume:.2f} lot สำเร็จ (Ticket #{pos.ticket})", pos
            # Retry alternate filling mode on invalid filling (10030)
            if int(res.retcode) != 10030:
                return False, f"MT5 ปฏิเสธออเดอร์ (retcode={res.retcode}): {res.comment}", None

        return False, f"ส่งคำสั่ง MT5 ไม่สำเร็จ: {mt5.last_error()}", None

    def modify_sl_tp(self, ticket: int, sl: float, tp: float) -> tuple[bool, str]:
        if mt5 is None or not self.is_connected():
            return False, "MT5 ยังไม่ได้เชื่อมต่อ"
        pos_list = mt5.positions_get(ticket=ticket)
        if not pos_list:
            return False, f"ไม่พบ Position #{ticket} ใน MT5"
        pos = pos_list[0]
        info = mt5.symbol_info(pos.symbol)
        digits = int(info.digits) if info else 2
        res = mt5.order_send(
            {
                "action": mt5.TRADE_ACTION_SLTP,
                "symbol": pos.symbol,
                "position": int(ticket),
                "sl": round(sl, digits),
                "tp": round(tp, digits),
            }
        )
        if res is not None and int(res.retcode) == getattr(mt5, "TRADE_RETCODE_DONE", 10009):
            return True, f"อัปเดต SL/TP #{ticket} ใน MT5 สำเร็จ"
        return False, f"แก้ไข SL/TP ไม่สำเร็จ: {getattr(res, 'comment', mt5.last_error())}"

    def close_position(
        self, ticket: int, reason: str = "MANUAL"
    ) -> tuple[bool, str, TradeRecord | None]:
        if mt5 is None or not self.is_connected():
            return False, "MT5 ยังไม่ได้เชื่อมต่อ", None
        pos_list = mt5.positions_get(ticket=ticket)
        if not pos_list:
            return False, f"ไม่พบ Position #{ticket} ใน MT5", None

        p = pos_list[0]
        info = mt5.symbol_info(p.symbol)
        tick = mt5.symbol_info_tick(p.symbol)
        if info is None or tick is None:
            return False, f"ดึงราคาปิด {p.symbol} ไม่สำเร็จ", None

        is_buy = int(p.type) == getattr(mt5, "POSITION_TYPE_BUY", 0)
        close_type = mt5.ORDER_TYPE_SELL if is_buy else mt5.ORDER_TYPE_BUY
        close_price = float(tick.bid if is_buy else tick.ask)

        for filling in self._candidate_filling_modes(info):
            res = mt5.order_send(
                {
                    "action": mt5.TRADE_ACTION_DEAL,
                    "symbol": p.symbol,
                    "volume": float(p.volume),
                    "type": close_type,
                    "position": int(ticket),
                    "price": close_price,
                    "deviation": 30,
                    "magic": int(p.magic),
                    "comment": f"AQ:CLOSE:{reason[:10]}",
                    "type_time": mt5.ORDER_TIME_GTC,
                    "type_filling": filling,
                }
            )
            if res is not None and int(res.retcode) == getattr(mt5, "TRADE_RETCODE_DONE", 10009):
                rec = TradeRecord(
                    id=str(uuid.uuid4())[:12],
                    ticket=int(ticket),
                    symbol=str(p.symbol),
                    timeframe="MT5",
                    side="BUY" if is_buy else "SELL",
                    volume=float(p.volume),
                    open_price=float(p.price_open),
                    close_price=float(res.price or close_price),
                    sl=float(p.sl),
                    tp=float(p.tp),
                    profit=float(p.profit),
                    r_multiple=0.0,
                    open_time=int(p.time),
                    close_time=int(datetime.now(timezone.utc).timestamp()),
                    close_reason=reason,
                    pattern_name=str(getattr(p, "comment", "")),
                    mode="mt5",
                )
                return True, f"ปิดออเดอร์ MT5 #{ticket} สำเร็จ", rec
            if res is not None and int(res.retcode) != 10030:
                return False, f"ปิดออเดอร์ MT5 ไม่สำเร็จ: {res.comment}", None

        return False, f"ปิดออเดอร์ MT5 #{ticket} ไม่สำเร็จ", None
