"""Tests for PaperBroker SQLite persistence, SL/TP execution, and BacktestEngine."""

from __future__ import annotations

from src.backtest.engine import BacktestEngine
from src.broker.paper_broker import PaperBroker
from src.data.market_feed import MarketDataFeed
from src.models import BacktestRequest, BotConfig
from src.storage.db import Database


def test_paper_broker_open_and_tp_auto_close(tmp_path):
    db = Database(tmp_path / "test.db")
    broker = PaperBroker(db, initial_balance=10000.0)
    cfg = BotConfig()

    broker.update_quote("XAUUSD", 2600.0, 1_700_000_000)
    ok, _, pos = broker.place_order(
        symbol="XAUUSD",
        side="BUY",
        volume=0.10,
        sl=2595.0,
        tp=2610.0,
        config=cfg,
        timeframe="M15",
        pattern_name="Double Bottom",
    )
    assert ok and pos is not None
    assert len(broker.get_open_positions()) == 1

    # Price hits TP -> auto-closes into journal and increases balance
    closed = broker.sync_market_prices({"XAUUSD": (2611.0, 1_700_000_900)})
    assert len(closed) == 1
    assert closed[0].close_reason == "TP"
    assert closed[0].profit > 0
    assert len(broker.get_open_positions()) == 0
    assert broker.get_account_info().balance > 10000.0
    assert len(db.list_trades()) == 1
    db.close()


def test_backtest_engine_out_of_sample_run():
    feed = MarketDataFeed()
    # Monkeypatch network off to keep test fast and deterministic
    orig_get = feed.get_ohlcv

    def offline_get(symbol, timeframe, bars=300, **kwargs):
        kwargs["allow_network"] = False
        return orig_get(symbol, timeframe, bars=bars, **kwargs)

    feed.get_ohlcv = offline_get  # type: ignore[method-assign]
    engine = BacktestEngine(feed)
    req = BacktestRequest(
        symbol="XAUUSD",
        timeframe="M15",
        bars=600,
        initial_balance=10000.0,
        min_pattern_confidence=0.50,
        min_ml_confidence=0.42,
    )
    res = engine.run(req, BotConfig())
    assert res.metrics.out_of_sample_bars > 100
    assert res.metrics.data_source == "SIMULATED"
    assert len(res.equity_curve) == res.metrics.out_of_sample_bars
    assert res.metrics.max_drawdown_pct >= 0.0
