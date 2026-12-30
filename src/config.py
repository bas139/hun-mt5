"""Application settings and environment loader."""

from __future__ import annotations

from pathlib import Path
from pydantic_settings import BaseSettings, SettingsConfigDict

from src.models import BotConfig

BASE_DIR = Path(__file__).resolve().parent.parent
DATA_DIR = BASE_DIR / "data"
MODELS_DIR = BASE_DIR / "models"
FRONTEND_DIR = BASE_DIR / "frontend"


class EnvSettings(BaseSettings):
    model_config = SettingsConfigDict(env_file=".env", env_file_encoding="utf-8", extra="ignore")

    mt5_path: str = ""
    mt5_login: int | None = None
    mt5_password: str = ""
    mt5_server: str = ""
    allow_live_accounts: bool = False
    host: str = "127.0.0.1"
    port: int = 8000


def build_default_bot_config() -> BotConfig:
    env = EnvSettings()
    return BotConfig(
        mt5_path=env.mt5_path,
        mt5_login=env.mt5_login,
        mt5_password=env.mt5_password,
        mt5_server=env.mt5_server,
        allow_live_accounts=env.allow_live_accounts,
    )
