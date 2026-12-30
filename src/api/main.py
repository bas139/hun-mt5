"""FastAPI application entrypoint serving REST/WebSocket API and static dashboard."""

from __future__ import annotations

from contextlib import asynccontextmanager
from pathlib import Path
from fastapi import FastAPI
from fastapi.middleware.cors import CORSMiddleware
from fastapi.staticfiles import StaticFiles

from src.api.routes import router
from src.config import FRONTEND_DIR
from src.engine.bot import TradingBotEngine


def create_app(
    *,
    db_path: Path | str | None = None,
    models_dir: Path | str | None = None,
    start_background_loop: bool = True,
) -> FastAPI:
    @asynccontextmanager
    async def lifespan(app: FastAPI):
        engine = TradingBotEngine(db_path=db_path, models_dir=models_dir)
        app.state.engine = engine
        if start_background_loop:
            await engine.start()
        try:
            yield
        finally:
            await engine.stop()

    app = FastAPI(
        title="AuraQuant MT5 — AI Chart Pattern Trading Terminal",
        version="1.0.0",
        lifespan=lifespan,
    )
    app.add_middleware(
        CORSMiddleware,
        allow_origins=["*"],
        allow_methods=["*"],
        allow_headers=["*"],
    )
    app.include_router(router)

    if FRONTEND_DIR.exists():
        app.mount("/", StaticFiles(directory=str(FRONTEND_DIR), html=True), name="frontend")

    return app


app = create_app()
