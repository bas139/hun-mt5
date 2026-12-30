"""Core Pydantic v2 domain models and enums for AuraQuant MT5."""

from __future__ import annotations

from enum import Enum
from typing import Any, Literal
from pydantic import BaseModel, Field


class Timeframe(str, Enum):
    M5 = "M5"
    M15 = "M15"
    M30 = "M30"
    H1 = "H1"
    H4 = "H4"
    D1 = "D1"

    @property
    def minutes(self) -> int:
        return {
            Timeframe.M5: 5,
            Timeframe.M15: 15,
            Timeframe.M30: 30,
            Timeframe.H1: 60,
            Timeframe.H4: 240,
            Timeframe.D1: 1440,
        }[self]

    @property
    def seconds(self) -> int:
        return self.minutes * 60

    @property
    def yahoo_interval(self) -> str:
        return {
            Timeframe.M5: "5m",
            Timeframe.M15: "15m",
            Timeframe.M30: "30m",
            Timeframe.H1: "60m",
            Timeframe.H4: "60m",
            Timeframe.D1: "1d",
        }[self]

    @property
    def yahoo_period(self) -> str:
        return {
            Timeframe.M5: "30d",
            Timeframe.M15: "59d",
            Timeframe.M30: "59d",
            Timeframe.H1: "365d",
            Timeframe.H4: "365d",
            Timeframe.D1: "5y",
        }[self]


class Candle(BaseModel):
    time: int
    open: float
    high: float
    low: float
    close: float
    volume: float = 0.0


class SymbolSpec(BaseModel):
    symbol: str
    display_name: str
    asset_class: Literal["forex", "metal", "crypto", "index", "other"] = "other"
    digits: int = 2
    point: float = 0.01
    tick_size: float = 0.01
    tick_value: float = 1.0
    contract_size: float = 100.0
    volume_min: float = 0.01
    volume_max: float = 100.0
    volume_step: float = 0.01
    typical_spread_points: int = 20
    yahoo_ticker: str = ""


class PatternLine(BaseModel):
    label: str
    style: Literal["solid", "dashed"] = "solid"
    color: str = "#38BDF8"
    points: list[tuple[int, float]] = Field(default_factory=list)


class PatternPoint(BaseModel):
    label: str
    time: int
    price: float


class DetectedPattern(BaseModel):
    id: str
    name: str
    thai_name: str
    category: Literal["chart", "candlestick"]
    direction: Literal["BUY", "SELL"]
    confidence: float = Field(ge=0.0, le=1.0)
    detected_at_idx: int
    detected_time: int
    entry_price: float
    invalidation_price: float
    target_price: float
    lines: list[PatternLine] = Field(default_factory=list)
    points: list[PatternPoint] = Field(default_factory=list)
    reason_th: str = ""


class SRZone(BaseModel):
    level: float
    kind: Literal["support", "resistance"]
    touches: int
    strength: float


class MLPrediction(BaseModel):
    prob_sell: float = 0.33
    prob_hold: float = 0.34
    prob_buy: float = 0.33
    predicted_class: Literal["BUY", "SELL", "HOLD"] = "HOLD"
    model_ready: bool = False
    model_version: str = "untrained"
    top_features: list[dict[str, Any]] = Field(default_factory=list)


class TradeSignal(BaseModel):
    id: str
    timestamp: int
    symbol: str
    timeframe: str
    action: Literal["BUY", "SELL", "HOLD"]
    composite_score: float
    entry_price: float
    stop_loss: float
    take_profit: float
    risk_reward: float
    patterns: list[DetectedPattern] = Field(default_factory=list)
    ml_prediction: MLPrediction = Field(default_factory=MLPrediction)
    status: Literal["EXECUTED", "FILTERED", "SIGNAL_ONLY"] = "SIGNAL_ONLY"
    filter_reason: str = ""
    reason_th: str = ""


class Position(BaseModel):
    ticket: int
    symbol: str
    side: Literal["BUY", "SELL"]
    volume: float
    open_price: float
    current_price: float
    sl: float
    tp: float
    profit: float
    open_time: int
    magic: int = 0
    comment: str = ""
    timeframe: str = "M15"
    pattern_name: str = ""


class TradeRecord(BaseModel):
    id: str
    ticket: int
    symbol: str
    timeframe: str
    side: Literal["BUY", "SELL"]
    volume: float
    open_price: float
    close_price: float
    sl: float
    tp: float
    profit: float
    r_multiple: float
    open_time: int
    close_time: int
    close_reason: str
    pattern_name: str = ""
    ml_confidence: float = 0.0
    mode: Literal["paper", "mt5"] = "paper"


class AccountInfo(BaseModel):
    mode: Literal["paper", "mt5"] = "paper"
    connected: bool = True
    is_demo: bool = True
    trade_mode_label: str = "PAPER DEMO"
    login: int | None = None
    server: str = "Local Simulator"
    currency: str = "USD"
    balance: float = 10000.0
    equity: float = 10000.0
    floating_pnl: float = 0.0
    margin: float = 0.0
    free_margin: float = 10000.0
    leverage: int = 100
    peak_equity: float = 10000.0
    day_start_equity: float = 10000.0
    daily_pnl_pct: float = 0.0
    drawdown_pct: float = 0.0


class MT5ConnectionConfig(BaseModel):
    mt5_path: str = ""
    mt5_login: int | None = None
    mt5_password: str = ""
    mt5_server: str = ""


class BotConfig(BaseModel):
    execution_mode: Literal["paper", "mt5"] = "paper"
    allow_live_accounts: bool = False
    auto_trade: bool = False
    symbols: list[str] = Field(
        default_factory=lambda: [
            "XAUUSD",
            "EURUSD",
            "GBPUSD",
            "USDJPY",
            "BTCUSD",
            "US30",
            "NAS100",
        ]
    )
    timeframes: list[str] = Field(default_factory=lambda: ["M15", "H1"])
    active_symbol: str = "XAUUSD"
    active_timeframe: str = "M15"
    scan_interval_seconds: int = Field(default=15, ge=5, le=3600)

    # Risk management
    risk_per_trade_pct: float = Field(default=1.0, ge=0.1, le=5.0)
    max_daily_loss_pct: float = Field(default=3.0, ge=0.5, le=20.0)
    max_total_drawdown_pct: float = Field(default=10.0, ge=1.0, le=50.0)
    max_open_positions: int = Field(default=3, ge=1, le=20)
    max_positions_per_symbol: int = Field(default=1, ge=1, le=5)
    max_lot_size: float = Field(default=2.0, ge=0.01, le=50.0)
    min_rr_ratio: float = Field(default=1.6, ge=1.0, le=5.0)
    sl_atr_mult: float = Field(default=1.5, ge=0.5, le=5.0)
    tp_atr_mult: float = Field(default=2.7, ge=0.8, le=10.0)
    breakeven_r: float = Field(default=1.0, ge=0.3, le=5.0)
    trailing_start_r: float = Field(default=1.5, ge=0.5, le=6.0)
    trailing_atr_mult: float = Field(default=1.2, ge=0.4, le=4.0)
    cooldown_bars: int = Field(default=3, ge=0, le=20)
    max_spread_atr_ratio: float = Field(default=0.35, ge=0.05, le=1.5)

    # Strategy & ML thresholds
    min_pattern_confidence: float = Field(default=0.55, ge=0.2, le=0.95)
    min_ml_confidence: float = Field(default=0.52, ge=0.2, le=0.95)
    require_pattern_confirmation: bool = True
    magic_number: int = 202605
    paper_initial_balance: float = Field(default=10000.0, ge=100.0, le=10000000.0)
    paper_leverage: int = Field(default=100, ge=10, le=2000)

    # MT5 credentials
    mt5_path: str = ""
    mt5_login: int | None = None
    mt5_password: str = ""
    mt5_server: str = ""


class BacktestRequest(BaseModel):
    symbol: str = "XAUUSD"
    timeframe: str = "M15"
    bars: int = Field(default=1000, ge=300, le=3000)
    initial_balance: float = Field(default=10000.0, ge=100.0)
    risk_per_trade_pct: float = Field(default=1.0, ge=0.1, le=5.0)
    min_pattern_confidence: float = Field(default=0.55, ge=0.2, le=0.95)
    min_ml_confidence: float = Field(default=0.50, ge=0.2, le=0.95)
    train_split: float = Field(default=0.55, ge=0.35, le=0.75)


class BacktestMetrics(BaseModel):
    initial_balance: float
    final_balance: float
    net_profit: float
    net_profit_pct: float
    total_trades: int
    winning_trades: int
    losing_trades: int
    win_rate: float
    profit_factor: float
    max_drawdown_pct: float
    sharpe_ratio: float
    expectancy_r: float
    out_of_sample_bars: int
    data_source: str


class PatternBreakdownItem(BaseModel):
    pattern_name: str
    trades: int
    wins: int
    win_rate: float
    total_pnl: float
    avg_r: float


class BacktestResult(BaseModel):
    symbol: str
    timeframe: str
    metrics: BacktestMetrics
    pattern_breakdown: list[PatternBreakdownItem] = Field(default_factory=list)
    equity_curve: list[dict[str, Any]] = Field(default_factory=list)
    trades: list[TradeRecord] = Field(default_factory=list)
    ml_metrics: dict[str, Any] = Field(default_factory=dict)
