"""Position sizing, portfolio risk limits, spread filter, and trailing-stop manager."""

from __future__ import annotations

import math

from src.models import AccountInfo, BotConfig, Position, SymbolSpec


class RiskManager:
    """Enforces account protection, risk-based lot sizing, and breakeven/trailing SL."""

    @staticmethod
    def calculate_lot_size(
        equity: float,
        risk_pct: float,
        entry_price: float,
        sl_price: float,
        spec: SymbolSpec,
        max_lot_size: float = 2.0,
    ) -> float:
        stop_dist = abs(entry_price - sl_price)
        if stop_dist <= 1e-9 or equity <= 0 or risk_pct <= 0:
            return spec.volume_min

        risk_amount = equity * (risk_pct / 100.0)
        ticks = stop_dist / max(spec.tick_size, 1e-9)
        loss_per_lot = max(ticks * max(spec.tick_value, 1e-9), 1e-9)
        raw_lots = risk_amount / loss_per_lot

        step = max(spec.volume_step, 0.01)
        quantized = math.floor((raw_lots / step) + 1e-9) * step
        upper = min(spec.volume_max, max_lot_size)
        clamped = max(spec.volume_min, min(upper, quantized))
        return round(clamped, 2)

    @staticmethod
    def calculate_pnl(
        side: str,
        open_price: float,
        close_price: float,
        volume: float,
        spec: SymbolSpec,
    ) -> float:
        diff = (close_price - open_price) if side == "BUY" else (open_price - close_price)
        ticks = diff / max(spec.tick_size, 1e-9)
        return round(ticks * spec.tick_value * volume, 2)

    @staticmethod
    def check_trade_allowed(
        *,
        account: AccountInfo,
        open_positions: list[Position],
        symbol: str,
        spread_price: float,
        atr_val: float,
        config: BotConfig,
        bars_since_last_loss: int | None = None,
    ) -> tuple[bool, str]:
        # 1. Demo-first safety check
        if not account.is_demo and not config.allow_live_accounts:
            return (
                False,
                "ป้องกันบัญชีจริง: บัญชีนี้ไม่ใช่ Demo และยังไม่ได้เปิด Allow Live Accounts",
            )

        # 2. Daily loss circuit breaker
        if account.daily_pnl_pct <= -abs(config.max_daily_loss_pct):
            return (
                False,
                f"หยุดเทรดอัตโนมัติ: ขาดทุนรายวันถึงลิมิต ({account.daily_pnl_pct:.2f}% / -{config.max_daily_loss_pct:.2f}%)",
            )

        # 3. Total drawdown circuit breaker
        if account.drawdown_pct >= abs(config.max_total_drawdown_pct):
            return (
                False,
                f"หยุดเทรดอัตโนมัติ: Drawdown รวมถึงลิมิต ({account.drawdown_pct:.2f}% / {config.max_total_drawdown_pct:.2f}%)",
            )

        # 4. Concurrent position limits
        if len(open_positions) >= config.max_open_positions:
            return (
                False,
                f"เปิดออเดอร์ครบโควตาสูงสุดแล้ว ({len(open_positions)}/{config.max_open_positions} ไม้)",
            )

        sym_positions = [p for p in open_positions if p.symbol == symbol]
        if len(sym_positions) >= config.max_positions_per_symbol:
            return (
                False,
                f"มีออเดอร์ของ {symbol} เปิดอยู่แล้ว ({len(sym_positions)}/{config.max_positions_per_symbol})",
            )

        # 5. Spread vs ATR filter
        if atr_val > 1e-9 and spread_price > config.max_spread_atr_ratio * atr_val:
            ratio = spread_price / atr_val
            return (
                False,
                f"สเปรดกว้างเกินไป ({ratio:.2f}x ATR > {config.max_spread_atr_ratio:.2f}x ATR)",
            )

        # 6. Cooldown after stop loss
        if bars_since_last_loss is not None and bars_since_last_loss < config.cooldown_bars:
            return (
                False,
                f"อยู่ในช่วง Cooldown หลังแพ้ ({bars_since_last_loss}/{config.cooldown_bars} แท่ง)",
            )

        return True, ""

    @staticmethod
    def compute_trailing_sl(
        position: Position,
        current_price: float,
        atr_val: float,
        spec: SymbolSpec,
        config: BotConfig,
    ) -> float | None:
        """Return updated SL if Breakeven or ATR trailing stop improves protection; else None."""
        if position.sl <= 0 or atr_val <= 1e-9:
            return None

        init_risk = abs(position.open_price - position.sl)
        if init_risk <= spec.point:
            return None

        new_sl: float | None = None
        if position.side == "BUY":
            profit_dist = current_price - position.open_price
            r_now = profit_dist / init_risk
            if r_now >= config.trailing_start_r:
                candidate = round(current_price - config.trailing_atr_mult * atr_val, spec.digits)
                if candidate > position.sl + spec.point * 2 and candidate < current_price - spec.point * 2:
                    new_sl = candidate
            elif r_now >= config.breakeven_r:
                be_price = round(position.open_price + spec.point * 3, spec.digits)
                if be_price > position.sl + spec.point and be_price < current_price - spec.point:
                    new_sl = be_price
        else:
            profit_dist = position.open_price - current_price
            r_now = profit_dist / init_risk
            if r_now >= config.trailing_start_r:
                candidate = round(current_price + config.trailing_atr_mult * atr_val, spec.digits)
                if candidate < position.sl - spec.point * 2 and candidate > current_price + spec.point * 2:
                    new_sl = candidate
            elif r_now >= config.breakeven_r:
                be_price = round(position.open_price - spec.point * 3, spec.digits)
                if be_price < position.sl - spec.point and be_price > current_price + spec.point:
                    new_sl = be_price

        return new_sl
