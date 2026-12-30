/** Central reactive frontend state store. */

export const ALL_TIMEFRAMES = ["M5", "M15", "M30", "H1", "H4", "D1"];

export const state = {
  activeSymbol: "XAUUSD",
  activeTimeframe: "M15",
  status: null,
  market: null,
  trades: [],
  signals: [],
  logs: [],
  wsConnected: false,
  activeTab: "positions",
};

export function formatMoney(val, currency = "USD") {
  const num = Number(val || 0);
  const sign = num < 0 ? "-" : "";
  const abs = Math.abs(num).toLocaleString("en-US", {
    minimumFractionDigits: 2,
    maximumFractionDigits: 2,
  });
  return currency === "USD" ? `${sign}$${abs}` : `${sign}${abs} ${currency}`;
}

export function formatPrice(val, digits = 2) {
  if (val === null || val === undefined || Number.isNaN(Number(val))) return "--";
  return Number(val).toFixed(Math.max(0, Math.min(8, Number(digits))));
}

export function formatTime(unixSec) {
  if (!unixSec) return "--";
  const d = new Date(Number(unixSec) * 1000);
  return d.toLocaleString("th-TH", {
    month: "2-digit",
    day: "2-digit",
    hour: "2-digit",
    minute: "2-digit",
  });
}
