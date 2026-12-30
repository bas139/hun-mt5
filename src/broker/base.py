"""Abstract broker adapter interface."""

from __future__ import annotations

from abc import ABC, abstractmethod
from dataclasses import dataclass

from src.models import AccountInfo, BotConfig, Position, SymbolSpec, TradeRecord


@dataclass(frozen=True, slots=True)
class Quote:
    symbol: str
    bid: float
    ask: float
    spread_price: float
    time: int


class BrokerAdapter(ABC):
    @abstractmethod
    def is_connected(self) -> bool:
        ...

    @abstractmethod
    def get_account_info(self) -> AccountInfo:
        ...

    @abstractmethod
    def get_open_positions(self, magic: int | None = None) -> list[Position]:
        ...

    @abstractmethod
    def get_symbol_spec(self, symbol: str) -> SymbolSpec:
        ...

    @abstractmethod
    def get_quote(self, symbol: str) -> Quote | None:
        ...

    @abstractmethod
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
        ...

    @abstractmethod
    def modify_sl_tp(self, ticket: int, sl: float, tp: float) -> tuple[bool, str]:
        ...

    @abstractmethod
    def close_position(self, ticket: int, reason: str = "MANUAL") -> tuple[bool, str, TradeRecord | None]:
        ...

    def close_all_positions(self, magic: int | None = None, reason: str = "KILL_SWITCH") -> list[TradeRecord]:
        closed: list[TradeRecord] = []
        for pos in self.get_open_positions(magic=magic):
            ok, _, rec = self.close_position(pos.ticket, reason=reason)
            if ok and rec is not None:
                closed.append(rec)
        return closed
