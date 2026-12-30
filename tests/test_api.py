"""Tests for FastAPI REST endpoints and WebSocket handshake."""

from __future__ import annotations

from fastapi.testclient import TestClient

from src.api.main import create_app


def test_api_endpoints_and_websocket(tmp_path):
    app = create_app(
        db_path=tmp_path / "api_test.db",
        models_dir=tmp_path / "models",
        start_background_loop=False,
    )
    with TestClient(app) as client:
        # Force simulated feed during fast unit tests so no external network dependency
        orig_get = app.state.engine.feed.get_ohlcv

        def offline_get(symbol, timeframe, bars=300, **kwargs):
            kwargs["allow_network"] = False
            return orig_get(symbol, timeframe, bars=bars, **kwargs)

        app.state.engine.feed.get_ohlcv = offline_get

        r = client.get("/api/health")
        assert r.status_code == 200
        assert r.json()["status"] == "ok"

        r = client.get("/api/status")
        assert r.status_code == 200
        assert r.json()["account"]["mode"] == "paper"

        r = client.get("/api/market/ohlcv?symbol=XAUUSD&timeframe=M15&bars=260")
        assert r.status_code == 200
        mkt = r.json()
        assert len(mkt["candles"]) == 260
        assert "ml_prediction" in mkt
        assert "signal" in mkt

        r = client.post("/api/orders/manual", json={"symbol": "XAUUSD", "timeframe": "M15", "side": "BUY"})
        assert r.status_code == 200
        assert r.json()["ok"] is True

        r = client.post("/api/bot/auto-trade", json={"enabled": True})
        assert r.status_code == 200
        assert r.json()["auto_trade"] is True

        r = client.post("/api/bot/kill-switch", json={"close_positions": True})
        assert r.status_code == 200
        assert r.json()["auto_trade"] is False
        assert r.json()["closed_count"] == 1

        with client.websocket_connect("/ws") as ws:
            msg = ws.receive_json()
            assert msg["type"] == "status"
