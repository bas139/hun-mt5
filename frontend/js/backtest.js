/** Backtest form handler, KPI renderer, Equity Curve canvas, and pattern breakdown table. */

import { Api } from "./api.js";
import { formatMoney } from "./state.js";

function drawEquityCurve(canvas, points) {
  const rect = canvas.getBoundingClientRect();
  const dpr = Math.min(window.devicePixelRatio || 1, 2);
  const w = Math.max(320, rect.width || 560);
  const h = 210;
  canvas.width = Math.floor(w * dpr);
  canvas.height = Math.floor(h * dpr);
  const ctx = canvas.getContext("2d");
  ctx.scale(dpr, dpr);

  ctx.fillStyle = "#0b0c0e";
  ctx.fillRect(0, 0, w, h);

  if (!points || points.length < 2) {
    ctx.fillStyle = "#6b7280";
    ctx.font = "12px 'IBM Plex Sans Thai', sans-serif";
    ctx.fillText("ยังไม่มีข้อมูล Equity Curve — กดรัน Backtest เพื่อทดสอบ", 16, 36);
    return;
  }

  const eqs = points.map((p) => Number(p.equity));
  let minE = Math.min(...eqs);
  let maxE = Math.max(...eqs);
  if (Math.abs(maxE - minE) < 1e-6) {
    minE -= 10;
    maxE += 10;
  }
  const pad = (maxE - minE) * 0.1;
  minE -= pad;
  maxE += pad;

  const left = 56;
  const right = w - 14;
  const top = 16;
  const bot = h - 22;
  const spanX = right - left;
  const spanY = bot - top;

  ctx.strokeStyle = "rgba(255,255,255,0.06)";
  ctx.lineWidth = 1;
  for (let i = 0; i <= 3; i += 1) {
    const y = top + (spanY * i) / 3;
    ctx.beginPath();
    ctx.moveTo(left, y);
    ctx.lineTo(right, y);
    ctx.stroke();

    const val = maxE - ((maxE - minE) * i) / 3;
    ctx.fillStyle = "#9ca3af";
    ctx.font = "10px 'JetBrains Mono', monospace";
    ctx.fillText(`$${val.toFixed(0)}`, 6, y + 3);
  }

  const startEq = eqs[0];
  const endEq = eqs[eqs.length - 1];
  const strokeCol = endEq >= startEq ? "#22c55e" : "#f43f5e";

  ctx.strokeStyle = strokeCol;
  ctx.lineWidth = 2;
  ctx.beginPath();
  eqs.forEach((val, idx) => {
    const x = left + (idx / (eqs.length - 1)) * spanX;
    const y = top + ((maxE - val) / (maxE - minE)) * spanY;
    if (idx === 0) ctx.moveTo(x, y);
    else ctx.lineTo(x, y);
  });
  ctx.stroke();
}

export function initBacktestUI({ getSymbols, onNotify }) {
  const form = document.getElementById("backtestForm");
  const btSymbol = document.getElementById("btSymbol");
  const btTimeframe = document.getElementById("btTimeframe");
  const btBars = document.getElementById("btBars");
  const btRiskPct = document.getElementById("btRiskPct");
  const btPatConf = document.getElementById("btPatConf");
  const btMlConf = document.getElementById("btMlConf");
  const btnRun = document.getElementById("btnRunBacktest");
  const metricsGrid = document.getElementById("btMetricsGrid");
  const equityCanvas = document.getElementById("btEquityCanvas");
  const patternTbody = document.getElementById("btPatternTbody");
  const sourceTag = document.getElementById("btSourceTag");

  function syncSymbolOptions(activeSymbol) {
    const syms = getSymbols();
    const prev = btSymbol.value || activeSymbol;
    btSymbol.innerHTML = syms
      .map((s) => `<option value="${s}">${s}</option>`)
      .join("");
    if (syms.includes(prev)) btSymbol.value = prev;
  }

  function renderResult(res) {
    const m = res.metrics;
    sourceTag.textContent = `Data: ${m.data_source} · OOS ${m.out_of_sample_bars} bars`;
    const pnlCls = m.net_profit >= 0 ? "txt-buy" : "txt-sell";

    const cards = [
      ["กำไรสุทธิ (Net Profit)", `<span class="${pnlCls}">${formatMoney(m.net_profit)} (${m.net_profit_pct >= 0 ? "+" : ""}${m.net_profit_pct}%)</span>`],
      ["Win Rate", `${m.win_rate.toFixed(1)}% (${m.winning_trades}/${m.total_trades})`],
      ["Profit Factor", m.profit_factor.toFixed(2)],
      ["Max Drawdown", `<span class="txt-sell">${m.max_drawdown_pct.toFixed(2)}%</span>`],
      ["Expectancy (Avg R)", `${m.expectancy_r >= 0 ? "+" : ""}${m.expectancy_r.toFixed(2)}R`],
      ["Sharpe Ratio", m.sharpe_ratio.toFixed(2)],
    ];
    metricsGrid.innerHTML = cards
      .map(([k, v]) => `<div class="bt-kpi"><span>${k}</span><strong>${v}</strong></div>`)
      .join("");

    drawEquityCurve(equityCanvas, res.equity_curve || []);

    const rows = res.pattern_breakdown || [];
    if (!rows.length) {
      patternTbody.innerHTML = `<tr><td colspan="5" class="muted-xs">ไม่มีออเดอร์ในช่วง Out-of-Sample นี้ ลองเพิ่มจำนวนแท่งหรือลด Threshold</td></tr>`;
    } else {
      patternTbody.innerHTML = rows
        .map((r) => {
          const c = r.total_pnl >= 0 ? "txt-buy" : "txt-sell";
          return `
            <tr>
              <td>${r.pattern_name}</td>
              <td class="mono">${r.trades}</td>
              <td class="mono">${r.win_rate.toFixed(1)}%</td>
              <td class="mono">${r.avg_r >= 0 ? "+" : ""}${r.avg_r.toFixed(2)}R</td>
              <td class="mono ${c}">${formatMoney(r.total_pnl)}</td>
            </tr>
          `;
        })
        .join("");
    }
  }

  form.addEventListener("submit", async (e) => {
    e.preventDefault();
    btnRun.disabled = true;
    btnRun.textContent = "กำลังทดสอบ...";
    try {
      const res = await Api.runBacktest({
        symbol: btSymbol.value,
        timeframe: btTimeframe.value,
        bars: Number(btBars.value || 900),
        initial_balance: 10000,
        risk_per_trade_pct: Number(btRiskPct.value || 1.0),
        min_pattern_confidence: Number(btPatConf.value || 0.55),
        min_ml_confidence: Number(btMlConf.value || 0.5),
      });
      renderResult(res);
      onNotify(`ทดสอบ ${res.symbol} ${res.timeframe} สำเร็จ (${res.metrics.total_trades} ไม้)`, "ok");
    } catch (err) {
      onNotify(`Backtest ผิดพลาด: ${err.message}`, "error");
    } finally {
      btnRun.disabled = false;
      btnRun.textContent = "รัน Out-of-Sample Backtest";
    }
  });

  drawEquityCurve(equityCanvas, []);
  return { syncSymbolOptions };
}
