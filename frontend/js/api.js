/** REST & WebSocket API client for AuraQuant MT5. */

export async function apiRequest(path, options = {}) {
  const res = await fetch(path, {
    headers: { "Content-Type": "application/json", ...(options.headers || {}) },
    ...options,
  });
  const text = await res.text();
  let data = {};
  if (text) {
    try {
      data = JSON.parse(text);
    } catch {
      data = { detail: text };
    }
  }
  if (!res.ok) {
    throw new Error(data.detail || data.message || `HTTP ${res.status}`);
  }
  return data;
}

export const Api = {
  getStatus: () => apiRequest("/api/status"),
  getMarketOhlcv: (symbol, timeframe, bars = 280) =>
    apiRequest(`/api/market/ohlcv?symbol=${encodeURIComponent(symbol)}&timeframe=${encodeURIComponent(timeframe)}&bars=${bars}`),
  scanNow: () => apiRequest("/api/scan", { method: "POST" }),
  trainModel: (symbol, timeframe, bars = 800) =>
    apiRequest("/api/ml/train", {
      method: "POST",
      body: JSON.stringify({ symbol, timeframe, bars }),
    }),
  manualOrder: (symbol, timeframe, side) =>
    apiRequest("/api/orders/manual", {
      method: "POST",
      body: JSON.stringify({ symbol, timeframe, side }),
    }),
  closePosition: (ticket) =>
    apiRequest(`/api/positions/${ticket}/close`, { method: "POST" }),
  getTrades: (limit = 100) => apiRequest(`/api/trades?limit=${limit}`),
  getSignals: (limit = 60) => apiRequest(`/api/signals?limit=${limit}`),
  getLogs: (limit = 120) => apiRequest(`/api/logs?limit=${limit}`),
  updateSettings: (updates) =>
    apiRequest("/api/settings", {
      method: "PUT",
      body: JSON.stringify(updates),
    }),
  setAutoTrade: (enabled) =>
    apiRequest("/api/bot/auto-trade", {
      method: "POST",
      body: JSON.stringify({ enabled }),
    }),
  killSwitch: (close_positions = true) =>
    apiRequest("/api/bot/kill-switch", {
      method: "POST",
      body: JSON.stringify({ close_positions }),
    }),
  resetPaper: () =>
    apiRequest("/api/paper/reset", {
      method: "POST",
      body: JSON.stringify({}),
    }),
  testMt5: (payload) =>
    apiRequest("/api/mt5/test", {
      method: "POST",
      body: JSON.stringify(payload),
    }),
  connectMt5: (payload) =>
    apiRequest("/api/mt5/connect", {
      method: "POST",
      body: JSON.stringify(payload),
    }),
  runBacktest: (payload) =>
    apiRequest("/api/backtest/run", {
      method: "POST",
      body: JSON.stringify(payload),
    }),
};

export function connectWebSocket(onMessage, onStateChange) {
  let ws = null;
  let closed = false;
  let pingTimer = null;

  function start() {
    if (closed) return;
    const proto = location.protocol === "https:" ? "wss:" : "ws:";
    ws = new WebSocket(`${proto}//${location.host}/ws`);
    ws.onopen = () => {
      onStateChange(true);
      pingTimer = setInterval(() => {
        if (ws && ws.readyState === WebSocket.OPEN) {
          ws.send("ping");
        }
      }, 20000);
    };
    ws.onmessage = (ev) => {
      try {
        onMessage(JSON.parse(ev.data));
      } catch {
        // ignore malformed frames
      }
    };
    ws.onclose = () => {
      onStateChange(false);
      if (pingTimer) clearInterval(pingTimer);
      if (!closed) {
        setTimeout(start, 2500);
      }
    };
    ws.onerror = () => {
      ws.close();
    };
  }

  start();
  return () => {
    closed = true;
    if (pingTimer) clearInterval(pingTimer);
    if (ws) ws.close();
  };
}
