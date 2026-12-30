/** Candlestick, EMA, Pattern Geometry & Trade Level chart renderer (Lightweight Charts + Canvas fallback). */

const PREFS_KEY = "aq_chart_prefs";
const DEFAULT_OPTIONS = {
  zoomBars: 75, // number or "all"
  showEma: true,
  showSr: false,
  showPatterns: true,
  showVolume: false,
};

function loadChartPrefs() {
  try {
    const raw = localStorage.getItem(PREFS_KEY);
    if (!raw) return { ...DEFAULT_OPTIONS };
    const parsed = JSON.parse(raw);
    return { ...DEFAULT_OPTIONS, ...parsed };
  } catch {
    return { ...DEFAULT_OPTIONS };
  }
}

function saveChartPrefs(opts) {
  try {
    localStorage.setItem(PREFS_KEY, JSON.stringify(opts));
  } catch {
    // ignore storage errors
  }
}

export class MarketChart {
  constructor(container, { onOhlcHover } = {}) {
    this.container = container;
    this.onOhlcHover = typeof onOhlcHover === "function" ? onOhlcHover : null;
    this.options = loadChartPrefs();
    this.chart = null;
    this.candleSeries = null;
    this.volumeSeries = null;
    this.ema20Series = null;
    this.ema50Series = null;
    this.overlaySeries = [];
    this.priceLines = [];
    this.lastPayload = null;
    this.lastSymbolKey = "";
    this.candleByTime = new Map();
    this._init();
  }

  getOptions() {
    return { ...this.options };
  }

  _init() {
    if (window.LightweightCharts && typeof window.LightweightCharts.createChart === "function") {
      this._initLightweight();
    } else {
      this._initFallbackCanvas();
    }
  }

  _initLightweight() {
    const LWC = window.LightweightCharts;
    this.chart = LWC.createChart(this.container, {
      layout: {
        background: { color: "#0b0c0e" },
        textColor: "#cbd5e1",
        fontFamily: "'JetBrains Mono', monospace",
      },
      grid: {
        vertLines: { visible: false },
        horzLines: { color: "rgba(255, 255, 255, 0.05)" },
      },
      crosshair: { mode: LWC.CrosshairMode.Normal },
      rightPriceScale: {
        borderColor: "rgba(255, 255, 255, 0.08)",
        scaleMargins: { top: 0.12, bottom: 0.14 },
      },
      timeScale: {
        borderColor: "rgba(255, 255, 255, 0.08)",
        rightOffset: 8,
        barSpacing: 11,
        minBarSpacing: 4,
        timeVisible: true,
        secondsVisible: false,
      },
      autoSize: true,
    });

    this.candleSeries = this.chart.addCandlestickSeries({
      upColor: "#22c55e",
      downColor: "#f43f5e",
      borderUpColor: "#22c55e",
      borderDownColor: "#f43f5e",
      wickUpColor: "#22c55e",
      wickDownColor: "#f43f5e",
    });

    this.volumeSeries = this.chart.addHistogramSeries({
      priceFormat: { type: "volume" },
      priceScaleId: "",
      color: "rgba(56, 189, 248, 0.22)",
      visible: this.options.showVolume,
    });
    this.volumeSeries.priceScale().applyOptions({
      scaleMargins: { top: 0.85, bottom: 0 },
    });

    this.ema20Series = this.chart.addLineSeries({
      color: "#fbbf24",
      lineWidth: 1,
      priceLineVisible: false,
      lastValueVisible: false,
      visible: this.options.showEma,
    });

    this.ema50Series = this.chart.addLineSeries({
      color: "#a855f7",
      lineWidth: 1,
      priceLineVisible: false,
      lastValueVisible: false,
      visible: this.options.showEma,
    });

    if (this.onOhlcHover) {
      this.chart.subscribeCrosshairMove((param) => {
        if (!this.lastPayload || !this.lastPayload.candles?.length) return;
        const digits = this.lastPayload.spec?.digits ?? 2;
        if (!param || !param.time) {
          const latest = this.lastPayload.candles[this.lastPayload.candles.length - 1];
          this.onOhlcHover(latest, digits);
          return;
        }
        const hovered = this.candleByTime.get(Number(param.time));
        if (hovered) {
          this.onOhlcHover(hovered, digits);
        }
      });
    }
  }

  _initFallbackCanvas() {
    this.canvas = document.createElement("canvas");
    this.canvas.style.width = "100%";
    this.canvas.style.height = "100%";
    this.container.innerHTML = "";
    this.container.appendChild(this.canvas);
    window.addEventListener("resize", () => {
      if (this.lastPayload) this._renderFallback(this.lastPayload);
    });
  }

  _clearOverlays() {
    if (!this.chart) return;
    for (const s of this.overlaySeries) {
      try {
        this.chart.removeSeries(s);
      } catch {
        // ignore
      }
    }
    this.overlaySeries = [];

    if (this.candleSeries) {
      for (const pl of this.priceLines) {
        try {
          this.candleSeries.removePriceLine(pl);
        } catch {
          // ignore
        }
      }
    }
    this.priceLines = [];
  }

  _applyZoom() {
    if (!this.lastPayload?.candles?.length) return;
    if (!this.chart) {
      this._renderFallback(this.lastPayload);
      return;
    }
    const n = this.lastPayload.candles.length;
    if (this.options.zoomBars === "all") {
      this.chart.timeScale().fitContent();
    } else {
      const span = Math.max(20, Number(this.options.zoomBars) || 75);
      this.chart.timeScale().setVisibleLogicalRange({
        from: Math.max(0, n - span),
        to: n + 5,
      });
    }
  }

  setZoom(barsOrAll) {
    this.options.zoomBars = barsOrAll === "all" ? "all" : Number(barsOrAll) || 75;
    saveChartPrefs(this.options);
    this._applyZoom();
  }

  setLayerOptions(partial) {
    this.options = { ...this.options, ...partial };
    saveChartPrefs(this.options);
    if (this.ema20Series) this.ema20Series.applyOptions({ visible: this.options.showEma });
    if (this.ema50Series) this.ema50Series.applyOptions({ visible: this.options.showEma });
    if (this.volumeSeries) this.volumeSeries.applyOptions({ visible: this.options.showVolume });
    if (this.lastPayload) {
      this._renderOverlays(this.lastPayload);
    }
  }

  _renderOverlays(payload) {
    if (!this.chart) {
      this._renderFallback(payload);
      return;
    }
    this._clearOverlays();
    const LWC = window.LightweightCharts;

    // 1. Optional S/R zones (max 2 nearest zones so chart stays uncluttered)
    if (this.options.showSr) {
      for (const z of (payload.sr_zones || []).slice(0, 2)) {
        const pl = this.candleSeries.createPriceLine({
          price: z.level,
          color: z.kind === "support" ? "rgba(34, 197, 94, 0.42)" : "rgba(244, 63, 94, 0.42)",
          lineWidth: 1,
          lineStyle: LWC.LineStyle.Dotted,
          axisLabelVisible: true,
          title: z.kind === "support" ? `SUP (${z.touches})` : `RES (${z.touches})`,
        });
        this.priceLines.push(pl);
      }
    }

    // 2. Signal SL / TP lines
    const sig = payload.signal;
    if (sig && sig.action !== "HOLD" && sig.stop_loss > 0 && sig.take_profit > 0) {
      this.priceLines.push(
        this.candleSeries.createPriceLine({
          price: sig.stop_loss,
          color: "#f43f5e",
          lineWidth: 1,
          lineStyle: LWC.LineStyle.Dashed,
          axisLabelVisible: true,
          title: "SL",
        }),
        this.candleSeries.createPriceLine({
          price: sig.take_profit,
          color: "#22c55e",
          lineWidth: 1,
          lineStyle: LWC.LineStyle.Dashed,
          axisLabelVisible: true,
          title: "TP",
        })
      );
    }

    // 3. Optional geometric pattern trendlines & markers
    const markers = [];
    if (this.options.showPatterns) {
      for (const pat of (payload.patterns || []).slice(0, 2)) {
        markers.push({
          time: pat.detected_time,
          position: pat.direction === "BUY" ? "belowBar" : "aboveBar",
          color: pat.direction === "BUY" ? "#22c55e" : "#f43f5e",
          shape: pat.direction === "BUY" ? "arrowUp" : "arrowDown",
          text: `${pat.name} (${Math.round(pat.confidence * 100)}%)`,
        });

        for (const line of pat.lines || []) {
          const dedup = new Map();
          for (const pt of line.points || []) {
            const t = Number(pt[0]);
            const val = Number(pt[1]);
            if (Number.isFinite(t) && Number.isFinite(val)) {
              dedup.set(t, val);
            }
          }
          const seriesData = Array.from(dedup.entries())
            .sort((a, b) => a[0] - b[0])
            .map(([time, value]) => ({ time, value }));
          if (seriesData.length >= 2) {
            const ls = this.chart.addLineSeries({
              color: line.color || "#38bdf8",
              lineWidth: 2,
              lineStyle: line.style === "dashed" ? LWC.LineStyle.Dashed : LWC.LineStyle.Solid,
              priceLineVisible: false,
              lastValueVisible: false,
              crosshairMarkerVisible: false,
            });
            ls.setData(seriesData);
            this.overlaySeries.push(ls);
          }
        }
      }
      markers.sort((a, b) => a.time - b.time);
    }
    this.candleSeries.setMarkers(markers);
  }

  render(payload) {
    this.lastPayload = payload;
    if (!payload || !Array.isArray(payload.candles) || payload.candles.length === 0) return;

    const candles = payload.candles;
    this.candleByTime.clear();
    for (const c of candles) {
      this.candleByTime.set(Number(c.time), c);
    }

    if (this.onOhlcHover) {
      this.onOhlcHover(candles[candles.length - 1], payload.spec?.digits ?? 2);
    }

    if (!this.chart) {
      this._renderFallback(payload);
      return;
    }

    const digits = payload.spec?.digits ?? 2;
    const minMove = Math.pow(10, -digits);
    this.candleSeries.applyOptions({
      priceFormat: { type: "price", precision: digits, minMove },
    });

    this.candleSeries.setData(
      candles.map((c) => ({
        time: c.time,
        open: c.open,
        high: c.high,
        low: c.low,
        close: c.close,
      }))
    );

    this.volumeSeries.setData(
      candles.map((c) => ({
        time: c.time,
        value: c.volume,
        color: c.close >= c.open ? "rgba(34, 197, 94, 0.22)" : "rgba(244, 63, 94, 0.22)",
      }))
    );

    this.ema20Series.setData(candles.map((c) => ({ time: c.time, value: c.ema20 })));
    this.ema50Series.setData(candles.map((c) => ({ time: c.time, value: c.ema50 })));

    this.ema20Series.applyOptions({ visible: this.options.showEma });
    this.ema50Series.applyOptions({ visible: this.options.showEma });
    this.volumeSeries.applyOptions({ visible: this.options.showVolume });

    this._renderOverlays(payload);

    const symKey = `${payload.symbol}:${payload.timeframe}`;
    if (this.lastSymbolKey !== symKey) {
      this.lastSymbolKey = symKey;
      this._applyZoom();
    }
  }

  _renderFallback(payload) {
    const canvas = this.canvas;
    const rect = this.container.getBoundingClientRect();
    const dpr = Math.min(window.devicePixelRatio || 1, 2);
    canvas.width = Math.max(300, Math.floor(rect.width * dpr));
    canvas.height = Math.max(240, Math.floor(rect.height * dpr));
    const ctx = canvas.getContext("2d");
    ctx.scale(dpr, dpr);
    const w = rect.width;
    const h = rect.height;

    ctx.fillStyle = "#0b0c0e";
    ctx.fillRect(0, 0, w, h);

    const count = this.options.zoomBars === "all" ? payload.candles.length : Number(this.options.zoomBars) || 75;
    const bars = payload.candles.slice(-count);
    if (!bars.length) return;
    let minP = Infinity;
    let maxP = -Infinity;
    for (const b of bars) {
      if (b.low < minP) minP = b.low;
      if (b.high > maxP) maxP = b.high;
    }
    const pad = (maxP - minP) * 0.12 || 1;
    minP -= pad;
    maxP += pad;

    const plotW = w - 68;
    const plotH = h - 36;
    const step = plotW / bars.length;
    const yOf = (p) => 16 + ((maxP - p) / (maxP - minP)) * plotH;

    bars.forEach((b, i) => {
      const x = 10 + i * step + step * 0.5;
      const isUp = b.close >= b.open;
      const col = isUp ? "#22c55e" : "#f43f5e";
      ctx.strokeStyle = col;
      ctx.fillStyle = col;
      ctx.lineWidth = 1.4;
      ctx.beginPath();
      ctx.moveTo(x, yOf(b.high));
      ctx.lineTo(x, yOf(b.low));
      ctx.stroke();

      const top = yOf(Math.max(b.open, b.close));
      const bot = yOf(Math.min(b.open, b.close));
      const bw = Math.max(3, step * 0.72);
      ctx.fillRect(x - bw / 2, top, bw, Math.max(2, bot - top));
    });
  }
}
