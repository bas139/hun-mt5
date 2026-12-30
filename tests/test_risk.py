"""Tests for RiskManager lot sizing, circuit breakers, Demo-first guard, and trailing SL."""

from __future__ import annotations

from src.data.symbols import get_symbol_spec
from src.models import AccountInfo, BotConfig, Position
from src.risk.manager import RiskManager


def test_lot_sizing_across_asset_classes():
    # XAUUSD: equity 10,000, risk 1% ($100), SL distance 5.0 (500 ticks * $1 = $500/lot) -> 0.20 lot
    gold = get_symbol_spec("XAUUSD")
    lots_gold = RiskManager.calculate_lot_size(10000.0, 1.0, 2650.0, 2645.0, gold, max_lot_size=2.0)
    assert lots_gold == 0.20

    # EURUSD: equity 10,000, risk 1% ($100), SL distance 0.00200 (200 ticks * $1 = $200/lot) -> 0.50 lot
    eur = get_symbol_spec("EURUSD")
    lots_eur = RiskManager.calculate_lot_size(10000.0, 1.0, 1.08500, 1.08300, eur, max_lot_size=2.0)
    assert lots_eur == 0.50

    # Clamped by max_lot_size
    lots_capped = RiskManager.calculate_lot_size(100000.0, 5.0, 2650.0, 2649.0, gold, max_lot_size=1.5)
    assert lots_capped == 1.50


def test_risk_circuit_breakers_and_demo_first_guard():
    cfg = BotConfig(allow_live_accounts=False, max_daily_loss_pct=3.0, max_total_drawdown_pct=10.0)

    # 1. Live account blocked when allow_live_accounts=False
    live_acc = AccountInfo(mode="mt5", is_demo=False, balance=10000, equity=10000)
    ok, msg = RiskManager.check_trade_allowed(
        account=live_acc,
        open_positions=[],
        symbol="XAUUSD",
        spread_price=0.2,
        atr_val=4.0,
        config=cfg,
    )
    assert ok is False and "Demo" in msg

    # 2. Daily loss limit tripped
    daily_loss_acc = AccountInfo(mode="paper", is_demo=True, balance=9650, equity=9650, daily_pnl_pct=-3.5)
    ok, msg = RiskManager.check_trade_allowed(
        account=daily_loss_acc,
        open_positions=[],
        symbol="XAUUSD",
        spread_price=0.2,
        atr_val=4.0,
        config=cfg,
    )
    assert ok is False and "ขาดทุนรายวัน" in msg

    # 3. Max drawdown tripped
    dd_acc = AccountInfo(mode="paper", is_demo=True, balance=8900, equity=8900, drawdown_pct=11.0)
    ok, msg = RiskManager.check_trade_allowed(
        account=dd_acc,
        open_positions=[],
        symbol="XAUUSD",
        spread_price=0.2,
        atr_val=4.0,
        config=cfg,
    )
    assert ok is False and "Drawdown" in msg


def test_breakeven_and_trailing_sl_never_loosens():
    cfg = BotConfig(breakeven_r=1.0, trailing_start_r=1.5, trailing_atr_mult=1.2)
    gold = get_symbol_spec("XAUUSD")
    pos = Position(
        ticket=1,
        symbol="XAUUSD",
        side="BUY",
        volume=0.1,
        open_price=2600.0,
        current_price=2610.0,
        sl=2595.0,
        tp=2620.0,
        profit=100.0,
        open_time=1_700_000_000,
    )
    # At 1.1R -> Breakeven move
    be_sl = RiskManager.compute_trailing_sl(pos, 2605.5, 4.0, gold, cfg)
    assert be_sl is not None and be_sl > pos.open_price

    # At 2.5R -> Trailing stop above breakeven
    trail_sl = RiskManager.compute_trailing_sl(pos, 2615.0, 4.0, gold, cfg)
    assert trail_sl is not None and trail_sl > be_sl
