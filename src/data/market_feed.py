"""Unified market data feed (MT5 -> Binance Real-Time Crypto -> Yahoo Finance -> Simulator)."""

from __future__ import annotations

import json
import time as time_mod
import urllib.request
from typing import TYPE_CHECKING
import pandas as pd
import yfinance as yf

from src.data.simulator import generate_simulated_ohlcv
from src.data.symbols import get_symbol_spec, normalize_symbol
from src.models import Timeframe

BINANCE_SYMBOL_MAP: dict[str, str] = {
    "BTCUSD": "BTCUSDT",
    "ETHUSD": "ETHUSDT",
    "SOLUSD": "SOLUSDT",
    "BNBUSD": "BNBUSDT",
    "XRPUSD": "XRPUSDT",
}

BINANCE_INTERVAL_MAP: dict[Timeframe, str] = {
    Timeframe.M5: "5m",
    Timeframe.M15: "15m",
    Timeframe.M30: "30m",
    Timeframe.H1: "1h",
    Timeframe.H4: "4h",
    Timeframe.D1: "1d",
}

if TYPE_CHECKING:
    from src.broker.mt5_broker import MT5Broker


def _datetime_index_to_unix_seconds(idx: pd.DatetimeIndex) -> list[int]:
    """Convert any pandas DatetimeIndex (ns/us/ms, naive or tz-aware) safely to UTC Unix seconds."""
    if idx.tz is None:
        idx = idx.tz_localize("UTC")
    else:
        idx = idx.tz_convert("UTC")
    return [int(ts.timestamp()) for ts in idx]


def _flatten_ohlcv_columns(df: pd.DataFrame) -> pd.DataFrame:
    if isinstance(df.columns, pd.MultiIndex):
        df = df.copy()
        df.columns = [str(col[0]) for col in df.columns]
    return df


def _resample_h4(df: pd.DataFrame) -> pd.DataFrame:
    if df.empty:
        return df
    tmp = df.copy()
    tmp["dt"] = pd.to_datetime(tmp["time"], unit="s", utc=True)
    tmp = tmp.set_index("dt")
    agg = tmp.resample("4h").agg(
        {
            "open": "first",
            "high": "max",
            "low": "min",
            "close": "last",
            "volume": "sum",
        }
    ).dropna(subset=["open", "high", "low", "close"])
    agg = agg.reset_index()
    agg["time"] = [int(ts.timestamp()) for ts in pd.DatetimeIndex(agg["dt"])]
    return agg[["time", "open", "high", "low", "close", "volume"]]


class MarketDataFeed:
    """Fetches and normalizes OHLCV bars from MT5, Yahoo Finance, or local simulator."""

    def __init__(self, mt5_broker: MT5Broker | None = None) -> None:
        self.mt5_broker = mt5_broker
        self._cache: dict[tuple[str, str, int], tuple[float, pd.DataFrame, str]] = {}

    def set_mt5_broker(self, broker: MT5Broker | None) -> None:
        self.mt5_broker = broker

    def clear_cache(self) -> None:
        self._cache.clear()

    def get_ohlcv(
        self,
        symbol: str,
        timeframe: str | Timeframe,
        bars: int = 300,
        *,
        prefer_mt5: bool = False,
        cache_ttl: float = 20.0,
        allow_network: bool = True,
    ) -> tuple[pd.DataFrame, str]:
        sym = normalize_symbol(symbol)
        tf = timeframe if isinstance(timeframe, Timeframe) else Timeframe(timeframe.upper())
        cache_key = (sym, tf.value, int(bars))

        now = time_mod.monotonic()
        if cache_ttl > 0 and cache_key in self._cache:
            ts_cached, df_cached, src_cached = self._cache[cache_key]
            if now - ts_cached <= cache_ttl:
                return df_cached.copy(), src_cached

        # 1. MetaTrader 5 live terminal data
        if prefer_mt5 and self.mt5_broker is not None and self.mt5_broker.is_connected():
            mt5_df = self.mt5_broker.get_ohlcv(sym, tf, bars)
            if mt5_df is not None and len(mt5_df) >= 30:
                norm = self._normalize_df(mt5_df)
                self._cache[cache_key] = (now, norm, "MT5")
                return norm.copy(), "MT5"

        # 2. Binance real-time public klines for crypto (sub-second live candles when MT5 isn't connected)
        if allow_network and sym in BINANCE_SYMBOL_MAP:
            bn_df = self._fetch_binance(BINANCE_SYMBOL_MAP[sym], tf, bars)
            if bn_df is not None and len(bn_df) >= 50:
                norm = self._normalize_df(bn_df.tail(bars))
                self._cache[cache_key] = (now, norm, "BINANCE")
                return norm.copy(), "BINANCE"

        # 3. Yahoo Finance real market data (safe fallback when MT5 isn't installed/connected)
        if allow_network:
            spec = get_symbol_spec(sym)
            if spec.yahoo_ticker:
                yf_df = self._fetch_yahoo(spec.yahoo_ticker, tf, bars)
                if yf_df is not None and len(yf_df) >= 50:
                    norm = self._normalize_df(yf_df.tail(bars))
                    self._cache[cache_key] = (now, norm, "YAHOO")
                    return norm.copy(), "YAHOO"

        # 3. Deterministic realistic pattern-rich simulator fallback
        sim_df = generate_simulated_ohlcv(sym, tf, bars=bars)
        norm = self._normalize_df(sim_df)
        self._cache[cache_key] = (now, norm, "SIMULATED")
        return norm.copy(), "SIMULATED"

    def _fetch_binance(self, binance_sym: str, tf: Timeframe, bars: int) -> pd.DataFrame | None:
        interval = BINANCE_INTERVAL_MAP.get(tf)
        if not interval:
            return None
        limit = max(60, min(int(bars), 1000))
        url = f"https://api.binance.com/api/v3/klines?symbol={binance_sym}&interval={interval}&limit={limit}"
        try:
            req = urllib.request.Request(url, headers={"User-Agent": "AuraQuant/1.0"})
            with urllib.request.urlopen(req, timeout=4.0) as resp:
                raw = json.loads(resp.read().decode("utf-8"))
            if not isinstance(raw, list) or not raw:
                return None
            rows = [
                (
                    int(k[0]) // 1000,
                    float(k[1]),
                    float(k[2]),
                    float(k[3]),
                    float(k[4]),
                    float(k[5]),
                )
                for k in raw
                if len(k) >= 6
            ]
            if not rows:
                return None
            return pd.DataFrame(rows, columns=["time", "open", "high", "low", "close", "volume"])
        except Exception:
            return None

    def _fetch_yahoo(self, ticker: str, tf: Timeframe, bars: int) -> pd.DataFrame | None:
        try:
            period = tf.yahoo_period
            if bars > 1200 and tf == Timeframe.M15:
                period = "60d"
            hist = yf.Ticker(ticker).history(period=period, interval=tf.yahoo_interval, auto_adjust=False)
            if hist is None or hist.empty:
                return None
            hist = _flatten_ohlcv_columns(hist)
            hist = hist.dropna(subset=["Open", "High", "Low", "Close"])
            if hist.empty:
                return None

            idx = pd.DatetimeIndex(hist.index)
            times = _datetime_index_to_unix_seconds(idx)
            out = pd.DataFrame(
                {
                    "time": times,
                    "open": pd.to_numeric(hist["Open"], errors="coerce"),
                    "high": pd.to_numeric(hist["High"], errors="coerce"),
                    "low": pd.to_numeric(hist["Low"], errors="coerce"),
                    "close": pd.to_numeric(hist["Close"], errors="coerce"),
                    "volume": pd.to_numeric(hist.get("Volume", 0.0), errors="coerce").fillna(0.0),
                }
            ).dropna(subset=["open", "high", "low", "close"])

            if tf == Timeframe.H4:
                out = _resample_h4(out)

            # Avoid zero-volume artifacts if yahoo returns 0 across forex
            if (out["volume"] <= 0).all():
                out["volume"] = ((out["high"] - out["low"]).abs() * 10000.0).clip(lower=10.0).round(1)

            return out.tail(bars).reset_index(drop=True)
        except Exception:
            return None

    @staticmethod
    def _normalize_df(df: pd.DataFrame) -> pd.DataFrame:
        out = df[["time", "open", "high", "low", "close", "volume"]].copy()
        out["time"] = out["time"].astype("int64")
        for col in ("open", "high", "low", "close", "volume"):
            out[col] = pd.to_numeric(out[col], errors="coerce").astype("float64")
        out = out.dropna(subset=["time", "open", "high", "low", "close"])
        out["volume"] = out["volume"].fillna(0.0)
        out = out.drop_duplicates(subset=["time"], keep="last")
        out = out.sort_values("time", ascending=True).reset_index(drop=True)
        return out
