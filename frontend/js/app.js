/** Main dashboard controller for AuraQuant MT5. */

import { Api, connectWebSocket } from "./api.js";
import { initBacktestUI } from "./backtest.js";
import { MarketChart } from "./chart.js";
import { ALL_TIMEFRAMES, formatMoney, formatPrice, formatTime, state } from "./state.js";

function toast(message, kind = "info") {
  const stack = document.getElementById("toastStack");
  const el = document.createElement("div");
  el.className = `toast ${kind === "error" ? "toast-error" : kind === "ok" ? "toast-ok" : ""}`;
  el.textContent = message;
  stack.appendChild(el);
  setTimeout(() => {
    el.remove();
  }, 4200);
}

function escapeHtml(str) {
  return String(str ?? "")
    .replaceAll("&", "&amp;")
    .replaceAll("<", "&lt;")
    .replaceAll(">", "&gt;");
}

document.addEventListener("DOMContentLoaded", async () => {
  const ohlcHud = document.getElementById("ohlcHud");
  function renderOhlcHud(candle, digits = 2) {
    if (!ohlcHud || !candle) return;
    const diff = Number(candle.close) - Number(candle.open);
    const pct = candle.open ? (diff / Number(candle.open)) * 100 : 0;
    const cls = diff >= 0 ? "txt-buy" : "txt-sell";
    const sign = diff >= 0 ? "+" : "";
    ohlcHud.innerHTML =
      `<span>O <strong>${formatPrice(candle.open, digits)}</strong></span>` +
      `<span>H <strong>${formatPrice(candle.high, digits)}</strong></span>` +
      `<span>L <strong>${formatPrice(candle.low, digits)}</strong></span>` +
      `<span>C <strong class="${cls}">${formatPrice(candle.close, digits)}</strong></span>` +
      `<span class="${cls}">${sign}${pct.toFixed(2)}%</span>`;
  }

  const chart = new MarketChart(document.getElementById("chartContainer"), {
    onOhlcHover: renderOhlcHud,
  });
  const backtestUI = initBacktestUI({
    getSymbols: () => state.status?.config?.symbols || ["XAUUSD"],
    onNotify: toast,
  });

  // --- DOM refs ---
  const modeBadge = document.getElementById("modeBadge");
  const wsBadge = document.getElementById("wsBadge");
  const mBalance = document.getElementById("mBalance");
  const mEquity = document.getElementById("mEquity");
  const mFloating = document.getElementById("mFloating");
  const mRisk = document.getElementById("mRisk");
  const btnAutoTrade = document.getElementById("btnAutoTrade");
  const btnKillSwitch = document.getElementById("btnKillSwitch");
  const btnScanNow = document.getElementById("btnScanNow");
  const btnTrainAI = document.getElementById("btnTrainAI");
  const btnManualBuy = document.getElementById("btnManualBuy");
  const btnManualSell = document.getElementById("btnManualSell");
  const symbolTabs = document.getElementById("symbolTabs");
  const timeframeTabs = document.getElementById("timeframeTabs");
  const addSymbolForm = document.getElementById("addSymbolForm");
  const inputNewSymbol = document.getElementById("inputNewSymbol");

  // Modal refs
  const settingsModal = document.getElementById("settingsModal");
  const btnSettings = document.getElementById("btnSettings");
  const btnCloseSettings = document.getElementById("btnCloseSettings");
  const settingsForm = document.getElementById("settingsForm");
  const btnTestMt5 = document.getElementById("btnTestMt5");
  const btnConnectMt5 = document.getElementById("btnConnectMt5");
  const btnResetPaper = document.getElementById("btnResetPaper");
  const mt5StatusMsg = document.getElementById("mt5StatusMsg");
  const algoWarningBanner = document.getElementById("algoWarningBanner");
  const zoomControls = document.getElementById("zoomControls");
  const layerControls = document.getElementById("layerControls");

  function syncChartControlButtons() {
    const opts = chart.getOptions();
    if (zoomControls) {
      zoomControls.querySelectorAll("[data-zoom]").forEach((btn) => {
        const val = btn.getAttribute("data-zoom");
        btn.classList.toggle("active", String(opts.zoomBars) === val);
      });
    }
    if (layerControls) {
      const isClean = !opts.showEma && !opts.showSr && !opts.showVolume && opts.showPatterns;
      layerControls.querySelectorAll("[data-layer]").forEach((btn) => {
        const key = btn.getAttribute("data-layer");
        let active = false;
        if (key === "clean") active = isClean;
        else if (key === "ema") active = opts.showEma;
        else if (key === "sr") active = opts.showSr;
        else if (key === "patterns") active = opts.showPatterns;
        else if (key === "volume") active = opts.showVolume;
        btn.classList.toggle("active", active);
      });
    }
  }
  syncChartControlButtons();

  zoomControls?.addEventListener("click", (e) => {
    const val = e.target.closest("[data-zoom]")?.getAttribute("data-zoom");
    if (!val) return;
    chart.setZoom(val);
    syncChartControlButtons();
  });

  layerControls?.addEventListener("click", (e) => {
    const key = e.target.closest("[data-layer]")?.getAttribute("data-layer");
    if (!key) return;
    const cur = chart.getOptions();
    if (key === "clean") {
      const currentlyClean = !cur.showEma && !cur.showSr && !cur.showVolume;
      if (currentlyClean) {
        chart.setLayerOptions({ showEma: true, showPatterns: true });
      } else {
        chart.setLayerOptions({ showEma: false, showSr: false, showVolume: false, showPatterns: true });
      }
    } else if (key === "ema") {
      chart.setLayerOptions({ showEma: !cur.showEma });
    } else if (key === "sr") {
      chart.setLayerOptions({ showSr: !cur.showSr });
    } else if (key === "patterns") {
      chart.setLayerOptions({ showPatterns: !cur.showPatterns });
    } else if (key === "volume") {
      chart.setLayerOptions({ showVolume: !cur.showVolume });
    }
    syncChartControlButtons();
  });

  function renderTopBar() {
    const st = state.status;
    if (!st) return;
    const acc = st.account || {};
    const cfg = st.config || {};

    modeBadge.textContent = acc.trade_mode_label || "PAPER DEMO";
    modeBadge.className = "status-pill";
    if (acc.mode === "mt5" && !acc.is_demo) modeBadge.classList.add("mode-live");
    else if (acc.mode === "mt5") modeBadge.classList.add("mode-mt5-demo");
    else modeBadge.classList.add("mode-demo");

    if (algoWarningBanner) {
      const needAlgo = st.execution_mode === "mt5" && st.mt5_connected && !st.mt5_trade_allowed;
      algoWarningBanner.classList.toggle("hidden", !needAlgo);
    }

    mBalance.textContent = formatMoney(acc.balance, acc.currency);
    mEquity.textContent = formatMoney(acc.equity, acc.currency);
    const fl = Number(acc.floating_pnl || 0);
    mFloating.textContent = `${fl >= 0 ? "+" : ""}${formatMoney(fl, acc.currency)}`;
    mFloating.className = `metric-value mono ${fl > 0 ? "txt-buy" : fl < 0 ? "txt-sell" : ""}`;
    mRisk.textContent = `${Number(acc.daily_pnl_pct || 0).toFixed(2)}% / ${Number(acc.drawdown_pct || 0).toFixed(2)}%`;

    const autoOn = Boolean(cfg.auto_trade);
    btnAutoTrade.textContent = autoOn ? "AUTO TRADE: ON" : "AUTO TRADE: OFF";
    btnAutoTrade.className = `btn ${autoOn ? "btn-auto-on" : "btn-auto-off"}`;
  }

  function renderWatchlistTabs() {
    const symbols = state.status?.config?.symbols || ["XAUUSD"];
    symbolTabs.innerHTML = symbols
      .map((sym) => {
        const active = sym === state.activeSymbol ? "active" : "";
        const removeBtn =
          symbols.length > 1 ? `<span class="chip-remove" data-remove="${sym}" title="ลบออก">×</span>` : "";
        return `<button class="tab-chip ${active}" type="button" data-symbol="${sym}">${escapeHtml(sym)}${removeBtn}</button>`;
      })
      .join("");

    timeframeTabs.innerHTML = ALL_TIMEFRAMES.map((tf) => {
      const active = tf === state.activeTimeframe ? "active" : "";
      return `<button class="tab-chip ${active}" type="button" data-tf="${tf}">${tf}</button>`;
    }).join("");

    backtestUI.syncSymbolOptions(state.activeSymbol);
  }

  function renderMarketSnapshot() {
    const mkt = state.market;
    if (!mkt) return;
    const digits = mkt.spec?.digits ?? 2;
    const candles = mkt.candles || [];
    const lastClose = candles.length ? candles[candles.length - 1].close : null;

    document.getElementById("chartTitle").textContent = `${mkt.symbol} · ${mkt.timeframe}`;
    document.getElementById("chartPrice").textContent = formatPrice(lastClose, digits);
    document.getElementById("dataSourceBadge").textContent = mkt.data_source || "--";

    chart.render(mkt);

    // Signal inspector
    const sig = mkt.signal || {};
    const action = sig.action || "HOLD";
    const badge = document.getElementById("signalActionBadge");
    badge.textContent = action;
    badge.className = `action-badge ${
      action === "BUY" ? "action-buy" : action === "SELL" ? "action-sell" : "action-hold"
    }`;
    document.getElementById("signalReason").textContent = sig.reason_th || "รอสัญญาณยืนยัน";
    document.getElementById("sigEntry").textContent = formatPrice(sig.entry_price, digits);
    document.getElementById("sigSL").textContent = sig.stop_loss > 0 ? formatPrice(sig.stop_loss, digits) : "--";
    document.getElementById("sigTP").textContent = sig.take_profit > 0 ? formatPrice(sig.take_profit, digits) : "--";
    document.getElementById("sigRR").textContent = sig.risk_reward > 0 ? `1:${sig.risk_reward}` : "--";

    // ML probabilities
    const ml = mkt.ml_prediction || {};
    const pBuy = Math.round((ml.prob_buy || 0) * 100);
    const pHold = Math.round((ml.prob_hold || 0) * 100);
    const pSell = Math.round((ml.prob_sell || 0) * 100);
    document.getElementById("mlModelTag").textContent = ml.model_ready ? ml.model_version : "กำลังเตรียมโมเดล";
    document.getElementById("probBuyBar").style.width = `${pBuy}%`;
    document.getElementById("probHoldBar").style.width = `${pHold}%`;
    document.getElementById("probSellBar").style.width = `${pSell}%`;
    document.getElementById("probBuyVal").textContent = `${pBuy}%`;
    document.getElementById("probHoldVal").textContent = `${pHold}%`;
    document.getElementById("probSellVal").textContent = `${pSell}%`;

    const featsEl = document.getElementById("topFeaturesList");
    featsEl.innerHTML = (ml.top_features || [])
      .map((f) => `<span class="feature-chip">${escapeHtml(f.feature)} ${(f.importance * 100).toFixed(1)}%</span>`)
      .join("");

    // Detected patterns
    const pats = mkt.patterns || [];
    document.getElementById("patternCountTag").textContent = String(pats.length);
    const patList = document.getElementById("detectedPatternsList");
    if (!pats.length) {
      patList.innerHTML = `<div class="empty-note">ยังไม่พบรูปแบบกราฟเด่นในแท่งปิดล่าสุด</div>`;
    } else {
      patList.innerHTML = pats
        .map((p) => {
          const badgeCls = p.direction === "BUY" ? "action-buy" : "action-sell";
          return `
            <div class="pattern-item">
              <div class="pattern-item-top">
                <strong>${escapeHtml(p.thai_name || p.name)}</strong>
                <span class="action-badge ${badgeCls}">${p.direction} · ${Math.round(p.confidence * 100)}%</span>
              </div>
              <p>${escapeHtml(p.reason_th)}</p>
            </div>
          `;
        })
        .join("");
    }
  }

  function renderPositions() {
    const positions = state.status?.positions || [];
    document.getElementById("countPositions").textContent = String(positions.length);
    const tbody = document.getElementById("positionsTbody");
    if (!positions.length) {
      tbody.innerHTML = `<tr><td colspan="11" class="muted-xs">ยังไม่มีออเดอร์เปิดอยู่</td></tr>`;
      return;
    }
    tbody.innerHTML = positions
      .map((p) => {
        const pnlCls = p.profit >= 0 ? "txt-buy" : "txt-sell";
        const sideCls = p.side === "BUY" ? "action-buy" : "action-sell";
        return `
          <tr>
            <td class="mono">#${p.ticket}</td>
            <td class="mono"><strong>${escapeHtml(p.symbol)}</strong></td>
            <td><span class="action-badge ${sideCls}">${p.side}</span></td>
            <td class="mono">${Number(p.volume).toFixed(2)}</td>
            <td class="mono">${p.open_price}</td>
            <td class="mono">${p.current_price}</td>
            <td class="mono txt-sell">${p.sl}</td>
            <td class="mono txt-buy">${p.tp}</td>
            <td>${escapeHtml(p.pattern_name || "-")}</td>
            <td class="mono ${pnlCls}">${p.profit >= 0 ? "+" : ""}${formatMoney(p.profit)}</td>
            <td><button class="btn btn-ghost btn-sm" data-close-ticket="${p.ticket}" type="button">ปิดไม้</button></td>
          </tr>
        `;
      })
      .join("");
  }

  function renderSignals() {
    const tbody = document.getElementById("signalsTbody");
    if (!state.signals.length) {
      tbody.innerHTML = `<tr><td colspan="7" class="muted-xs">ยังไม่มีประวัติสัญญาณ</td></tr>`;
      return;
    }
    tbody.innerHTML = state.signals
      .map((s) => {
        const actCls = s.action === "BUY" ? "action-buy" : s.action === "SELL" ? "action-sell" : "action-hold";
        return `
          <tr>
            <td class="mono">${formatTime(s.timestamp)}</td>
            <td class="mono">${escapeHtml(s.symbol)} · ${escapeHtml(s.timeframe)}</td>
            <td><span class="action-badge ${actCls}">${s.action}</span></td>
            <td class="mono">${Math.round((s.composite_score || 0) * 100)}%</td>
            <td class="mono">${s.entry_price} / ${s.stop_loss || "-"} / ${s.take_profit || "-"}</td>
            <td class="mono">${escapeHtml(s.status)}</td>
            <td>${escapeHtml(s.reason_th)}</td>
          </tr>
        `;
      })
      .join("");
  }

  function renderTrades() {
    const tbody = document.getElementById("tradesTbody");
    if (!state.trades.length) {
      tbody.innerHTML = `<tr><td colspan="9" class="muted-xs">ยังไม่มีประวัติการปิดออเดอร์</td></tr>`;
      return;
    }
    tbody.innerHTML = state.trades
      .map((t) => {
        const c = t.profit >= 0 ? "txt-buy" : "txt-sell";
        return `
          <tr>
            <td class="mono">${formatTime(t.close_time)}</td>
            <td class="mono">${escapeHtml(t.symbol)}</td>
            <td><span class="action-badge ${t.side === "BUY" ? "action-buy" : "action-sell"}">${t.side}</span></td>
            <td class="mono">${Number(t.volume).toFixed(2)}</td>
            <td class="mono">${t.open_price} → ${t.close_price}</td>
            <td>${escapeHtml(t.pattern_name || "-")}</td>
            <td class="mono">${t.r_multiple >= 0 ? "+" : ""}${Number(t.r_multiple).toFixed(2)}R</td>
            <td class="mono ${c}">${t.profit >= 0 ? "+" : ""}${formatMoney(t.profit)}</td>
            <td class="mono">${escapeHtml(t.close_reason)}</td>
          </tr>
        `;
      })
      .join("");
  }

  function renderLogs() {
    const box = document.getElementById("logsContainer");
    if (!state.logs.length) {
      box.innerHTML = `<div class="muted-xs">ยังไม่มีบันทึก</div>`;
      return;
    }
    box.innerHTML = state.logs
      .map(
        (l) =>
          `<div class="log-line"><span class="muted-xs">[${formatTime(l.timestamp)}]</span> <span class="log-lvl-${escapeHtml(l.level)}">[${escapeHtml(l.level)}/${escapeHtml(l.category)}]</span> ${escapeHtml(l.message)}</div>`
      )
      .join("");
  }

  async function loadMarket() {
    try {
      state.market = await Api.getMarketOhlcv(state.activeSymbol, state.activeTimeframe, 280);
      renderMarketSnapshot();
    } catch (err) {
      toast(`โหลดกราฟไม่สำเร็จ: ${err.message}`, "error");
    }
  }

  async function loadAuxiliaryTables() {
    try {
      const [tr, sg, lg] = await Promise.all([Api.getTrades(80), Api.getSignals(60), Api.getLogs(100)]);
      state.trades = tr.trades || [];
      state.signals = sg.signals || [];
      state.logs = lg.logs || [];
      renderTrades();
      renderSignals();
      renderLogs();
    } catch {
      // silent background refresh
    }
  }

  function populateSettingsModal() {
    const cfg = state.status?.config;
    if (!cfg) return;
    document.getElementById("cfgExecutionMode").value = cfg.execution_mode || "paper";
    document.getElementById("cfgAllowLive").checked = Boolean(cfg.allow_live_accounts);
    document.getElementById("cfgMt5Path").value = cfg.mt5_path || "";
    document.getElementById("cfgMt5Login").value = cfg.mt5_login || "";
    document.getElementById("cfgMt5Server").value = cfg.mt5_server || "";
    document.getElementById("cfgMt5Password").value = cfg.mt5_password || "";
    document.getElementById("cfgRiskPct").value = cfg.risk_per_trade_pct;
    document.getElementById("cfgDailyLossPct").value = cfg.max_daily_loss_pct;
    document.getElementById("cfgMaxDdPct").value = cfg.max_total_drawdown_pct;
    document.getElementById("cfgMaxOpen").value = cfg.max_open_positions;
    document.getElementById("cfgMaxLot").value = cfg.max_lot_size;
    document.getElementById("cfgMinRR").value = cfg.min_rr_ratio;
    document.getElementById("cfgMinPatConf").value = cfg.min_pattern_confidence;
    document.getElementById("cfgMinMlConf").value = cfg.min_ml_confidence;
    document.getElementById("cfgBreakevenR").value = cfg.breakeven_r;
    document.getElementById("cfgScanInterval").value = cfg.scan_interval_seconds;
    document.getElementById("cfgTimeframes").value = (cfg.timeframes || []).join(", ");
    document.getElementById("cfgSymbols").value = (cfg.symbols || []).join(", ");
  }

  // --- Events ---
  symbolTabs.addEventListener("click", async (e) => {
    const removeSym = e.target.getAttribute("data-remove");
    if (removeSym) {
      e.stopPropagation();
      const next = (state.status?.config?.symbols || []).filter((s) => s !== removeSym);
      if (next.length) {
        await Api.updateSettings({
          symbols: next,
          active_symbol: state.activeSymbol === removeSym ? next[0] : state.activeSymbol,
        });
        state.activeSymbol = state.activeSymbol === removeSym ? next[0] : state.activeSymbol;
        state.status = await Api.getStatus();
        renderWatchlistTabs();
        loadMarket();
      }
      return;
    }
    const sym = e.target.closest("[data-symbol]")?.getAttribute("data-symbol");
    if (sym && sym !== state.activeSymbol) {
      state.activeSymbol = sym;
      renderWatchlistTabs();
      loadMarket();
      Api.updateSettings({ active_symbol: sym }).catch(() => {});
    }
  });

  timeframeTabs.addEventListener("click", (e) => {
    const tf = e.target.closest("[data-tf]")?.getAttribute("data-tf");
    if (tf && tf !== state.activeTimeframe) {
      state.activeTimeframe = tf;
      renderWatchlistTabs();
      loadMarket();
      Api.updateSettings({ active_timeframe: tf }).catch(() => {});
    }
  });

  addSymbolForm.addEventListener("submit", async (e) => {
    e.preventDefault();
    const sym = inputNewSymbol.value.trim().toUpperCase().replace("/", "");
    if (!sym) return;
    const current = state.status?.config?.symbols || [];
    if (!current.includes(sym)) {
      await Api.updateSettings({ symbols: [...current, sym], active_symbol: sym });
    }
    state.activeSymbol = sym;
    inputNewSymbol.value = "";
    state.status = await Api.getStatus();
    renderWatchlistTabs();
    loadMarket();
    toast(`เพิ่ม ${sym} เข้า Watchlist แล้ว`, "ok");
  });

  btnAutoTrade.addEventListener("click", async () => {
    const next = !Boolean(state.status?.config?.auto_trade);
    try {
      await Api.setAutoTrade(next);
      state.status = await Api.getStatus();
      renderTopBar();
      loadAuxiliaryTables();
      toast(next ? "เปิดระบบเทรดอัตโนมัติ (AUTO TRADE) แล้ว" : "ปิดระบบเทรดอัตโนมัติแล้ว", next ? "ok" : "info");
    } catch (err) {
      toast(err.message, "error");
    }
  });

  let killArmed = false;
  let killArmTimer = null;

  function disarmKillSwitch() {
    killArmed = false;
    if (killArmTimer) {
      clearTimeout(killArmTimer);
      killArmTimer = null;
    }
    btnKillSwitch.classList.remove("btn-danger-armed");
    btnKillSwitch.textContent = "KILL SWITCH";
  }

  btnKillSwitch.addEventListener("click", async () => {
    if (!killArmed) {
      killArmed = true;
      btnKillSwitch.classList.add("btn-danger-armed");
      btnKillSwitch.textContent = "ยืนยันปิดทั้งหมด?";
      toast("กดปุ่ม KILL SWITCH ซ้ำภายใน 4 วินาทีเพื่อปิดออเดอร์ทั้งหมด", "info");
      killArmTimer = setTimeout(disarmKillSwitch, 4000);
      return;
    }

    disarmKillSwitch();
    try {
      const res = await Api.killSwitch(true);
      state.status = await Api.getStatus();
      renderTopBar();
      renderPositions();
      loadAuxiliaryTables();
      toast(`Kill Switch ทำงาน: ปิดออเดอร์ ${res.closed_count} ไม้`, "error");
    } catch (err) {
      toast(err.message, "error");
    }
  });

  btnScanNow.addEventListener("click", async () => {
    btnScanNow.disabled = true;
    try {
      await Api.scanNow();
      await loadMarket();
      await loadAuxiliaryTables();
      toast("สแกนกราฟและสัญญาณล่าสุดเรียบร้อย", "ok");
    } catch (err) {
      toast(err.message, "error");
    } finally {
      btnScanNow.disabled = false;
    }
  });

  btnTrainAI.addEventListener("click", async () => {
    btnTrainAI.disabled = true;
    btnTrainAI.textContent = "กำลังเทรน...";
    try {
      const res = await Api.trainModel(state.activeSymbol, state.activeTimeframe, 800);
      await loadMarket();
      await loadAuxiliaryTables();
      toast(
        `เทรนโมเดล ${state.activeSymbol} ${state.activeTimeframe} สำเร็จ (Dir Acc ${(res.metrics.directional_accuracy * 100).toFixed(1)}%)`,
        "ok"
      );
    } catch (err) {
      toast(`เทรนโมเดลไม่สำเร็จ: ${err.message}`, "error");
    } finally {
      btnTrainAI.disabled = false;
      btnTrainAI.textContent = "เทรน AI ใหม่";
    }
  });

  async function placeManual(side) {
    try {
      const res = await Api.manualOrder(state.activeSymbol, state.activeTimeframe, side);
      state.status = await Api.getStatus();
      renderTopBar();
      renderPositions();
      loadAuxiliaryTables();
      toast(res.message, "ok");
    } catch (err) {
      toast(err.message, "error");
    }
  }

  btnManualBuy.addEventListener("click", () => placeManual("BUY"));
  btnManualSell.addEventListener("click", () => placeManual("SELL"));

  document.getElementById("positionsTbody").addEventListener("click", async (e) => {
    const ticket = e.target.getAttribute("data-close-ticket");
    if (!ticket) return;
    try {
      const res = await Api.closePosition(Number(ticket));
      state.status = await Api.getStatus();
      renderTopBar();
      renderPositions();
      loadAuxiliaryTables();
      toast(res.message, "ok");
    } catch (err) {
      toast(err.message, "error");
    }
  });

  // Bottom tabs
  document.querySelectorAll(".deck-tab").forEach((tab) => {
    tab.addEventListener("click", () => {
      const id = tab.getAttribute("data-tab");
      document.querySelectorAll(".deck-tab").forEach((t) => t.classList.remove("active"));
      document.querySelectorAll(".deck-pane").forEach((p) => p.classList.remove("active"));
      tab.classList.add("active");
      document.getElementById(`pane-${id}`).classList.add("active");
    });
  });

  // Settings modal
  btnSettings.addEventListener("click", () => {
    populateSettingsModal();
    settingsModal.classList.remove("hidden");
  });
  btnCloseSettings.addEventListener("click", () => settingsModal.classList.add("hidden"));
  settingsModal.addEventListener("click", (e) => {
    if (e.target === settingsModal) settingsModal.classList.add("hidden");
  });

  function readMt5Payload() {
    const loginRaw = document.getElementById("cfgMt5Login").value.trim();
    return {
      mt5_path: document.getElementById("cfgMt5Path").value.trim(),
      mt5_login: loginRaw ? Number(loginRaw) : null,
      mt5_password: document.getElementById("cfgMt5Password").value,
      mt5_server: document.getElementById("cfgMt5Server").value.trim(),
    };
  }

  btnTestMt5.addEventListener("click", async () => {
    mt5StatusMsg.textContent = "กำลังทดสอบการเชื่อมต่อ MetaTrader 5...";
    try {
      const res = await Api.testMt5(readMt5Payload());
      mt5StatusMsg.textContent = res.message;
      toast(res.message, res.ok ? "ok" : "error");
    } catch (err) {
      mt5StatusMsg.textContent = err.message;
      toast(err.message, "error");
    }
  });

  btnConnectMt5.addEventListener("click", async () => {
    mt5StatusMsg.textContent = "กำลังเชื่อมต่อและสลับเป็นโหมด MT5...";
    try {
      const res = await Api.connectMt5(readMt5Payload());
      mt5StatusMsg.textContent = res.message;
      state.status = await Api.getStatus();
      renderTopBar();
      loadMarket();
      toast(res.message, res.ok ? "ok" : "error");
    } catch (err) {
      mt5StatusMsg.textContent = err.message;
      toast(err.message, "error");
    }
  });

  btnResetPaper.addEventListener("click", async () => {
    if (!confirm("รีเซ็ตพอร์ต Paper Demo เป็น $10,000 และปิดออเดอร์จำลองทั้งหมด?")) return;
    await Api.resetPaper();
    state.status = await Api.getStatus();
    renderTopBar();
    renderPositions();
    toast("รีเซ็ตพอร์ต Paper Demo เป็น $10,000 แล้ว", "ok");
  });

  settingsForm.addEventListener("submit", async (e) => {
    e.preventDefault();
    const symbols = document
      .getElementById("cfgSymbols")
      .value.split(",")
      .map((s) => s.trim().toUpperCase())
      .filter(Boolean);
    const timeframes = document
      .getElementById("cfgTimeframes")
      .value.split(",")
      .map((s) => s.trim().toUpperCase())
      .filter(Boolean);

    const payload = {
      execution_mode: document.getElementById("cfgExecutionMode").value,
      allow_live_accounts: document.getElementById("cfgAllowLive").checked,
      ...readMt5Payload(),
      risk_per_trade_pct: Number(document.getElementById("cfgRiskPct").value),
      max_daily_loss_pct: Number(document.getElementById("cfgDailyLossPct").value),
      max_total_drawdown_pct: Number(document.getElementById("cfgMaxDdPct").value),
      max_open_positions: Number(document.getElementById("cfgMaxOpen").value),
      max_lot_size: Number(document.getElementById("cfgMaxLot").value),
      min_rr_ratio: Number(document.getElementById("cfgMinRR").value),
      min_pattern_confidence: Number(document.getElementById("cfgMinPatConf").value),
      min_ml_confidence: Number(document.getElementById("cfgMinMlConf").value),
      breakeven_r: Number(document.getElementById("cfgBreakevenR").value),
      scan_interval_seconds: Number(document.getElementById("cfgScanInterval").value),
      symbols,
      timeframes,
    };

    try {
      await Api.updateSettings(payload);
      state.status = await Api.getStatus();
      if (!symbols.includes(state.activeSymbol) && symbols.length) {
        state.activeSymbol = symbols[0];
      }
      renderTopBar();
      renderWatchlistTabs();
      loadMarket();
      settingsModal.classList.add("hidden");
      toast("บันทึกการตั้งค่าทั้งหมดเรียบร้อย", "ok");
    } catch (err) {
      toast(`บันทึกไม่สำเร็จ: ${err.message}`, "error");
    }
  });

  // --- Initial Boot ---
  try {
    state.status = await Api.getStatus();
    state.activeSymbol = state.status.config?.active_symbol || "XAUUSD";
    state.activeTimeframe = state.status.config?.active_timeframe || "M15";
    renderTopBar();
    renderWatchlistTabs();
    renderPositions();
    await Promise.all([loadMarket(), loadAuxiliaryTables()]);
  } catch (err) {
    toast(`เชื่อมต่อเซิร์ฟเวอร์เริ่มต้นไม่สำเร็จ: ${err.message}`, "error");
  }

  connectWebSocket(
    (msg) => {
      if (msg.type === "status" && msg.data) {
        state.status = msg.data;
        renderTopBar();
        renderPositions();
        loadAuxiliaryTables();
      }
    },
    (online) => {
      state.wsConnected = online;
      wsBadge.textContent = online ? "LIVE WS" : "RECONNECTING";
      wsBadge.className = `status-pill ${online ? "ws-online" : "ws-offline"}`;
    }
  );

  // Real-time chart refresh (every 5s)
  setInterval(() => {
    loadMarket();
  }, 5000);
});
