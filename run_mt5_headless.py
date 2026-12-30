"""Headless Python LightGBM + Chart-Pattern Auto-Trader directly for MetaTrader 5 (no web UI)."""

from __future__ import annotations

import asyncio
import signal
import sys

from src.engine.bot import TradingBotEngine


async def main() -> None:
    engine = TradingBotEngine()
    engine.update_config(
        {
            "execution_mode": "mt5",
            "auto_trade": True,
            "max_open_positions": 1,
            "max_positions_per_symbol": 1,
        }
    )
    await engine.start()

    acc = engine.active_broker.get_account_info()
    print("=== AuraQuant MT5 Headless Auto-Trader (No Browser) ===")
    print(
        f"Mode: {acc.trade_mode_label} | Connected: {engine.mt5_broker.is_connected()} | "
        f"AlgoTrading: {engine.mt5_broker.is_trade_allowed()} | Balance: {acc.balance:.2f} {acc.currency}"
    )
    print(f"Symbols: {', '.join(engine.config.symbols)} | Timeframes: {', '.join(engine.config.timeframes)}")
    print("Max Open Positions: 1 (ทีละไม้) | กด Ctrl+C เพื่อหยุดบอท\n")

    stop_event = asyncio.Event()

    def _stop_handler(*_args: object) -> None:
        stop_event.set()

    for sig_name in ("SIGINT", "SIGTERM"):
        sig = getattr(signal, sig_name, None)
        if sig is not None:
            try:
                signal.signal(sig, _stop_handler)
            except Exception:
                pass

    try:
        while not stop_event.is_set():
            await asyncio.sleep(5)
    except (KeyboardInterrupt, asyncio.CancelledError):
        pass
    finally:
        print("\nStopping AuraQuant MT5 Headless Auto-Trader...")
        await engine.stop()


if __name__ == "__main__":
    try:
        asyncio.run(main())
    except KeyboardInterrupt:
        sys.exit(0)
