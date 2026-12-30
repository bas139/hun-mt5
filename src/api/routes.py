"""FastAPI REST API routes and WebSocket handler."""

from __future__ import annotations

import asyncio
from typing import Any
from fastapi import APIRouter, HTTPException, Request, WebSocket, WebSocketDisconnect
from pydantic import BaseModel

from src.engine.bot import TradingBotEngine
from src.models import BacktestRequest, MT5ConnectionConfig

router = APIRouter()


def _engine(request: Request) -> TradingBotEngine:
    return request.app.state.engine


class AutoTradePayload(BaseModel):
    enabled: bool


class KillSwitchPayload(BaseModel):
    close_positions: bool = True


class TrainPayload(BaseModel):
    symbol: str
    timeframe: str = "M15"
    bars: int = 800


class ManualOrderPayload(BaseModel):
    symbol: str
    timeframe: str = "M15"
    side: str


class PaperResetPayload(BaseModel):
    initial_balance: float | None = None


@router.get("/api/health")
async def health(request: Request) -> dict[str, Any]:
    eng = _engine(request)
    return {
        "status": "ok",
        "engine_running": eng._engine_running,
        "mode": eng.config.execution_mode,
    }


@router.get("/api/status")
async def get_status(request: Request) -> dict[str, Any]:
    return _engine(request).get_status_payload()


@router.get("/api/market/ohlcv")
async def get_market_ohlcv(
    request: Request,
    symbol: str = "XAUUSD",
    timeframe: str = "M15",
    bars: int = 280,
) -> dict[str, Any]:
    eng = _engine(request)
    return await asyncio.to_thread(eng.get_market_snapshot, symbol, timeframe, bars)


@router.post("/api/scan")
async def force_scan(request: Request) -> dict[str, Any]:
    eng = _engine(request)
    signals = await eng.scan_cycle(force=True)
    return {"scanned": len(signals), "signals": [s.model_dump() for s in signals]}


@router.post("/api/ml/train")
async def train_ml(request: Request, payload: TrainPayload) -> dict[str, Any]:
    eng = _engine(request)
    try:
        metrics = await asyncio.to_thread(
            eng.train_model, payload.symbol, payload.timeframe, payload.bars
        )
        await eng.broadcast("status", eng.get_status_payload())
        return {"ok": True, "metrics": metrics}
    except Exception as exc:
        raise HTTPException(status_code=400, detail=str(exc)) from exc


@router.get("/api/ml/models")
async def list_models(request: Request) -> dict[str, Any]:
    return {"models": _engine(request).models.list_models_summary()}


@router.get("/api/positions")
async def list_positions(request: Request) -> dict[str, Any]:
    eng = _engine(request)
    broker = eng.active_broker
    magic = None if eng.config.execution_mode == "paper" else eng.config.magic_number
    return {"positions": [p.model_dump() for p in broker.get_open_positions(magic=magic)]}


@router.post("/api/positions/{ticket}/close")
async def close_position(request: Request, ticket: int) -> dict[str, Any]:
    eng = _engine(request)
    ok, msg, rec = await asyncio.to_thread(eng.close_position, ticket)
    await eng.broadcast("status", eng.get_status_payload())
    if not ok:
        raise HTTPException(status_code=400, detail=msg)
    return {"ok": True, "message": msg, "trade": rec.model_dump() if rec else None}


@router.post("/api/orders/manual")
async def manual_order(request: Request, payload: ManualOrderPayload) -> dict[str, Any]:
    eng = _engine(request)
    side = payload.side.upper()
    if side not in ("BUY", "SELL"):
        raise HTTPException(status_code=400, detail="side must be BUY or SELL")
    ok, msg, pos = await asyncio.to_thread(
        eng.execute_manual_order, payload.symbol, payload.timeframe, side
    )
    await eng.broadcast("status", eng.get_status_payload())
    if not ok:
        raise HTTPException(status_code=400, detail=msg)
    return {"ok": True, "message": msg, "position": pos.model_dump() if pos else None}


@router.get("/api/trades")
async def list_trades(request: Request, limit: int = 100) -> dict[str, Any]:
    trades = _engine(request).db.list_trades(limit=limit)
    return {"trades": [t.model_dump() for t in trades]}


@router.get("/api/signals")
async def list_signals(request: Request, limit: int = 60) -> dict[str, Any]:
    return {"signals": _engine(request).db.list_signals(limit=limit)}


@router.get("/api/logs")
async def list_logs(request: Request, limit: int = 120) -> dict[str, Any]:
    return {"logs": _engine(request).db.list_logs(limit=limit)}


@router.get("/api/equity-curve")
async def equity_curve(request: Request, limit: int = 300) -> dict[str, Any]:
    return {"points": _engine(request).db.list_equity_snapshots(limit=limit)}


@router.post("/api/backtest/run")
async def run_backtest(request: Request, payload: BacktestRequest) -> dict[str, Any]:
    eng = _engine(request)
    try:
        res = await asyncio.to_thread(eng.run_backtest, payload)
        return res.model_dump()
    except Exception as exc:
        raise HTTPException(status_code=400, detail=str(exc)) from exc


@router.get("/api/settings")
async def get_settings(request: Request) -> dict[str, Any]:
    return _engine(request).get_public_config()


@router.put("/api/settings")
async def update_settings(request: Request, updates: dict[str, Any]) -> dict[str, Any]:
    eng = _engine(request)
    # Ignore masked password placeholder
    if updates.get("mt5_password") == "••••••••":
        updates.pop("mt5_password")
    eng.update_config(updates)
    await eng.broadcast("status", eng.get_status_payload())
    return eng.get_public_config()


@router.post("/api/bot/auto-trade")
async def toggle_auto_trade(request: Request, payload: AutoTradePayload) -> dict[str, Any]:
    eng = _engine(request)
    eng.set_auto_trade(payload.enabled)
    await eng.broadcast("status", eng.get_status_payload())
    return {"auto_trade": eng.config.auto_trade}


@router.post("/api/bot/kill-switch")
async def kill_switch(request: Request, payload: KillSwitchPayload) -> dict[str, Any]:
    eng = _engine(request)
    res = await asyncio.to_thread(eng.kill_switch, payload.close_positions)
    await eng.broadcast("status", eng.get_status_payload())
    return res


@router.post("/api/paper/reset")
async def reset_paper(request: Request, payload: PaperResetPayload) -> dict[str, Any]:
    eng = _engine(request)
    acc = await asyncio.to_thread(eng.reset_paper_account, payload.initial_balance)
    await eng.broadcast("status", eng.get_status_payload())
    return {"ok": True, "account": acc.model_dump()}


@router.post("/api/mt5/test")
async def test_mt5(request: Request, payload: MT5ConnectionConfig) -> dict[str, Any]:
    eng = _engine(request)
    ok, msg, info = await asyncio.to_thread(eng.test_mt5_connection, payload)
    return {"ok": ok, "message": msg, "info": info}


@router.post("/api/mt5/connect")
async def connect_mt5(request: Request, payload: MT5ConnectionConfig) -> dict[str, Any]:
    eng = _engine(request)
    ok, msg, info = await asyncio.to_thread(eng.connect_mt5_and_switch, payload)
    await eng.broadcast("status", eng.get_status_payload())
    return {"ok": ok, "message": msg, "info": info}


@router.websocket("/ws")
async def websocket_endpoint(websocket: WebSocket) -> None:
    eng: TradingBotEngine = websocket.app.state.engine
    await eng.register_ws(websocket)
    try:
        await websocket.send_json({"type": "status", "data": eng.get_status_payload()})
        while True:
            # Keep alive; client may send ping text
            await websocket.receive_text()
    except WebSocketDisconnect:
        eng.unregister_ws(websocket)
    except Exception:
        eng.unregister_ws(websocket)
