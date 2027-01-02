//+------------------------------------------------------------------+
//|                                   AuraQuant_Signal_Notify_M5.mq5 |
//|  Real-Time M5 Signal & Confidence (%) Mobile Push Notifier v1.00 |
//|                                                                  |
//|  PURE ALERT-ONLY EA (ZERO ORDER EXECUTION - 100% SAFE!):         |
//|   - Evaluates strictly CLOSED bars (shift >= 1, Zero-Lookahead)  |
//|   - Multi-Timeframe Confluence Engine (H4 + H1 + M15 + M5 + AI)  |
//|   - Computes BUY / SELL / WAIT + Confidence % (0% - 99%)         |
//|   - Sends Thai Mobile Push Notification every N minutes (def: 5) |
//|   - Includes MT5 USD Calendar + Python Bridge News Guard         |
//|   - High-DPI Dark Thai HUD (Top-Right, never overlaps Main EA)   |
//+------------------------------------------------------------------+
#property copyright "AuraQuant MT5"
#property version   "1.00"
#property strict

#define NOTIFY_HUD_PREFIX "AQ_SIGNOTIFY_HUD_"

//--- Inputs: Notification Schedule & Confidence Threshold
input group "=== Mobile Push Schedule (Every 5 Minutes) ==="
input int    InpIntervalMinutes       = 5;      // Notify interval in minutes (default: 5 min)
input bool   InpNotifyOnlyActionable  = false;  // false = Push every 5m (BUY/SELL/WAIT) | true = Push only BUY/SELL
input int    InpMinActionConfPct      = 65;     // Min Confidence % to call BUY or SELL (below -> WAIT)
input bool   InpSendTestPushOnInit    = true;   // Send 1 immediate live analysis Push right on attach
input bool   InpSkipWhenMarketClosed  = true;   // Skip 5m alerts when symbol market is closed (e.g. XAU weekend)
input bool   InpPushNotifyMobile      = true;   // Enable MT5 Mobile Push (Tools -> Options -> Notifications)
input bool   InpPopupAlertDesktop     = false;  // Optional MT5 Desktop Alert popup

//--- Inputs: Reference SL/TP & News/Spread Filters
input group "=== Reference SL/TP & News / Spread Guard ==="
input double InpSlH1AtrMult           = 1.20;   // Reference Structural SL distance (x H1 ATR14)
input double InpRefRR                 = 2.00;   // Reference Take-Profit R:R ratio (e.g. 2.0R)
input double InpMaxSpreadAtrRatio     = 0.15;   // Warn & cap confidence if Spread / M15 ATR14 > 0.15
input bool   InpEnableUsdCalendar     = true;   // Check MT5 native USD Calendar (+-30m High / +-15m Med)
input int    InpHighNewsWindowMin     = 30;     // USD High-Impact Blackout (+-30 min)
input int    InpMedNewsWindowMin      = 15;     // USD Medium-Impact Blackout (+-15 min)
input string InpAiBridgeFolder        = "aq_smc_ai"; // Optional Python AI Bridge folder in Common\Files
input int    InpMaxSignalAgeSec       = 180;    // Max Python AI Bridge age (seconds)

//--- Inputs: HUD Display
input group "=== Compact Dark Thai HUD (Top-Right Corner) ==="
input bool   InpShowHud               = true;   // Show compact Dark Thai HUD panel

//--- Indicator Handles
int g_hM5Ema20   = INVALID_HANDLE;
int g_hM5Ema50   = INVALID_HANDLE;
int g_hM5Atr14   = INVALID_HANDLE;
int g_hM5Rsi14   = INVALID_HANDLE;
int g_hM15Ema20  = INVALID_HANDLE;
int g_hM15Ema50  = INVALID_HANDLE;
int g_hM15Atr14  = INVALID_HANDLE;
int g_hH1Ema20   = INVALID_HANDLE;
int g_hH1Ema50   = INVALID_HANDLE;
int g_hH1Atr14   = INVALID_HANDLE;
int g_hH1Adx14   = INVALID_HANDLE;
int g_hH4Ema20   = INVALID_HANDLE;
int g_hH4Ema50   = INVALID_HANDLE;
int g_hH4Ema100  = INVALID_HANDLE;

//--- Runtime State
bool     g_isTester         = false;
bool     g_hudCollapsed     = false;
long     g_lastNotifySlot   = -1;
datetime g_lastTickTimeSeen = 0;

struct BridgeSnapshot
{
   bool   fresh;
   string action;
   double prob_buy;
   double prob_sell;
   bool   news_blackout;
   string news_reason;
   string engine;
};
BridgeSnapshot g_bridge;

struct SignalAnalysis
{
   string   verdict;       // "BUY" / "SELL" / "WAIT"
   string   leanSide;      // "ซื้อ" / "ขาย" / "กลาง"
   int      confidencePct; // 0..99
   int      buyScore;      // 0..100
   int      sellScore;     // 0..100
   double   spotPrice;
   double   refSl;
   double   refTp;
   double   spreadRatio;
   double   h1Adx;
   string   mtfSummary;    // "H4:UP H1:UP M15:UP M5:UP"
   bool     newsBlocked;
   string   newsText;
   string   reasonTh;
   datetime evalTime;
};
SignalAnalysis g_sig;

//+------------------------------------------------------------------+
//| Helper Utilities                                                 |
//+------------------------------------------------------------------+
string SanitizeId(const string raw)
{
   string out = raw;
   StringReplace(out, "/", "_");
   StringReplace(out, "\\", "_");
   StringReplace(out, ":", "_");
   StringReplace(out, " ", "_");
   return out;
}

bool ReadBuf(int handle, int shift, double &val)
{
   double b[1];
   if(CopyBuffer(handle, 0, shift, 1, b) != 1) return false;
   if(!MathIsValidNumber(b[0]) || b[0] == EMPTY_VALUE) return false;
   val = b[0];
   return true;
}

void PushMobileSafe(const string rawMsg)
{
   if(g_isTester) return;
   string clean = rawMsg;
   StringReplace(clean, "\r", " ");
   StringReplace(clean, "\n", " ");
   StringReplace(clean, "\t", " ");
   string clipped = StringSubstr(clean, 0, 240); // MT5 Push hard limit <= 245 chars
   if(InpPushNotifyMobile)
      SendNotification(clipped);
   if(InpPopupAlertDesktop)
      Alert(clipped);
   Print("AQ_NOTIFY: ", clipped);
}

bool IsMarketLikelyOpen()
{
   if(!InpSkipWhenMarketClosed) return true;
   MqlTick tk;
   if(!SymbolInfoTick(_Symbol, tk) || tk.time <= 0) return false;
   long ageSec = (long)TimeCurrent() - (long)tk.time;
   // If no fresh tick in > 20 minutes, market is closed (e.g. Gold/Forex weekend)
   return (ageSec <= 1200);
}

//+------------------------------------------------------------------+
//| Optional Python AI Bridge Reader (Read-Only)                     |
//+------------------------------------------------------------------+
void ReadOptionalAiBridge()
{
   g_bridge.fresh = false;
   g_bridge.action = "SKIP";
   g_bridge.prob_buy = 0.0;
   g_bridge.prob_sell = 0.0;
   g_bridge.news_blackout = false;
   g_bridge.news_reason = "";
   g_bridge.engine = "";
   if(g_isTester) return;

   string fn = InpAiBridgeFolder + "\\signal_" + SanitizeId(_Symbol) + ".txt";
   int fh = FileOpen(fn, FILE_READ | FILE_TXT | FILE_ANSI | FILE_COMMON, '\t', CP_UTF8);
   if(fh == INVALID_HANDLE) return;

   long tsUtc = 0;
   while(!FileIsEnding(fh))
   {
      string line = FileReadString(fh);
      int eq = StringFind(line, "=");
      if(eq <= 0) continue;
      string k = StringSubstr(line, 0, eq);
      string v = StringSubstr(line, eq + 1);
      if(k == "ts_utc")             tsUtc                  = (long)StringToInteger(v);
      else if(k == "action")        g_bridge.action        = v;
      else if(k == "prob_buy")      g_bridge.prob_buy      = StringToDouble(v);
      else if(k == "prob_sell")     g_bridge.prob_sell     = StringToDouble(v);
      else if(k == "news_blackout") g_bridge.news_blackout = (StringToInteger(v) != 0);
      else if(k == "news_reason")   g_bridge.news_reason   = v;
      else if(k == "engine")        g_bridge.engine        = v;
   }
   FileClose(fh);

   long age = (long)TimeGMT() - tsUtc;
   if(tsUtc > 0 && age >= -30 && age <= InpMaxSignalAgeSec)
      g_bridge.fresh = true;
}

//+------------------------------------------------------------------+
//| Hard News Guard (MT5 USD Calendar + Python Bridge News Guard)    |
//+------------------------------------------------------------------+
bool CheckNewsStatus(string &outReason)
{
   outReason = "ปกติ";
   if(g_bridge.fresh && g_bridge.news_blackout)
   {
      outReason = "ข่าวด่วน: " + StringSubstr(g_bridge.news_reason, 0, 28);
      return true;
   }
   if(!InpEnableUsdCalendar || g_isTester) return false;

   datetime nowSrv = TimeCurrent();
   int maxWin = MathMax(InpHighNewsWindowMin, InpMedNewsWindowMin) * 60;
   MqlCalendarValue vals[];
   ResetLastError();
   int cnt = CalendarValueHistory(vals, nowSrv - maxWin, nowSrv + maxWin, NULL, "USD");
   if(cnt <= 0) return false;

   for(int i = 0; i < cnt; i++)
   {
      MqlCalendarEvent ev;
      if(!CalendarEventById(vals[i].event_id, ev)) continue;
      long diff = MathAbs((long)vals[i].time - (long)nowSrv);
      if(ev.importance == CALENDAR_IMPORTANCE_HIGH && diff <= InpHighNewsWindowMin * 60)
      {
         outReason = "ข่าวแดง USD: " + StringSubstr(ev.name, 0, 24);
         return true;
      }
      if(ev.importance == CALENDAR_IMPORTANCE_MODERATE && diff <= InpMedNewsWindowMin * 60)
      {
         outReason = "ข่าวส้ม USD: " + StringSubstr(ev.name, 0, 24);
         return true;
      }
   }
   return false;
}

//+------------------------------------------------------------------+
//| Strictly Closed-Bar (shift >= 1) Real-Time Signal & Confidence % |
//+------------------------------------------------------------------+
bool EvaluateClosedBarSignal()
{
   ReadOptionalAiBridge();

   double bid = SymbolInfoDouble(_Symbol, SYMBOL_BID);
   double ask = SymbolInfoDouble(_Symbol, SYMBOL_ASK);
   if(!MathIsValidNumber(bid) || !MathIsValidNumber(ask) || bid <= 0.0 || ask <= 0.0)
      return false;

   double m5e20=0, m5e50=0, m5Atr=0, m5Rsi1=50, m5Rsi2=50;
   double m15e20=0, m15e50=0, m15Atr=0;
   double h1e20=0, h1e50=0, h1Atr=0, h1Adx=0;
   double h4e20=0, h4e50=0, h4e100=0;

   if(!ReadBuf(g_hM5Ema20,  1, m5e20)  || !ReadBuf(g_hM5Ema50,  1, m5e50))  return false;
   if(!ReadBuf(g_hM5Atr14,  1, m5Atr)  || !ReadBuf(g_hM5Rsi14,  1, m5Rsi1)) return false;
   ReadBuf(g_hM5Rsi14, 2, m5Rsi2);
   if(!ReadBuf(g_hM15Ema20, 1, m15e20) || !ReadBuf(g_hM15Ema50, 1, m15e50)) return false;
   if(!ReadBuf(g_hM15Atr14, 1, m15Atr) || m15Atr <= 0.0)                    return false;
   if(!ReadBuf(g_hH1Ema20,  1, h1e20)  || !ReadBuf(g_hH1Ema50,  1, h1e50))  return false;
   if(!ReadBuf(g_hH1Atr14,  1, h1Atr)  || !ReadBuf(g_hH1Adx14,  1, h1Adx))  return false;
   if(!ReadBuf(g_hH4Ema20,  1, h4e20)  || !ReadBuf(g_hH4Ema50,  1, h4e50))  return false;
   ReadBuf(g_hH4Ema100, 1, h4e100);

   MqlRates m5r[];
   ArraySetAsSeries(m5r, true);
   if(CopyRates(_Symbol, PERIOD_M5, 1, 10, m5r) < 10) return false; // strictly closed bars!
   MqlRates b1 = m5r[0]; // shift 1 (latest closed M5 bar)
   MqlRates b2 = m5r[1]; // shift 2

   MqlRates m15r[];
   ArraySetAsSeries(m15r, true);
   if(CopyRates(_Symbol, PERIOD_M15, 1, 12, m15r) < 12) return false;

   double spread = MathMax(0.0, ask - bid);
   double spRatio = spread / m15Atr;

   // --- 100-Point Multi-Timeframe Confluence Scoring (Zero-Lookahead) ---
   int buyPts = 0, sellPts = 0;

   // 1. H4 Trend Structure (max 20 pts)
   int bH4 = 0;
   if(h4e20 > h4e50 && h4e50 > h4e100)      { buyPts  += 20; bH4 =  1; }
   else if(h4e20 < h4e50 && h4e50 < h4e100) { sellPts += 20; bH4 = -1; }
   else if(h4e20 > h4e50)                   { buyPts  += 12; bH4 =  1; }
   else if(h4e20 < h4e50)                   { sellPts += 12; bH4 = -1; }

   // 2. H1 Trend + ADX Trend Strength (max 25 pts)
   int bH1 = (h1e20 > h1e50) ? 1 : -1;
   int adxBonus = (h1Adx >= 25.0) ? 10 : ((h1Adx >= 18.0) ? 6 : 0);
   if(bH1 > 0) buyPts  += 15 + adxBonus;
   else        sellPts += 15 + adxBonus;

   // 3. M15 Trend + Short-Term Structure Break (max 25 pts)
   int bM15 = (m15e20 > m15e50) ? 1 : -1;
   if(bM15 > 0) buyPts  += 12;
   else         sellPts += 12;

   double m15Hi5 = m15r[1].high, m15Lo5 = m15r[1].low;
   for(int k = 1; k <= 5; k++)
   {
      if(m15r[k].high > m15Hi5) m15Hi5 = m15r[k].high;
      if(m15r[k].low  < m15Lo5) m15Lo5 = m15r[k].low;
   }
   if(m15r[0].close > m15Hi5)                 buyPts  += 13;
   else if(m15r[0].close > m15r[0].open)      buyPts  += 6;
   if(m15r[0].close < m15Lo5)                 sellPts += 13;
   else if(m15r[0].close < m15r[0].open)      sellPts += 6;

   // 4. M5 Real-Time Trigger: EMA + Pullback/Momentum Candle (max 20 pts)
   int bM5 = (m5e20 > m5e50) ? 1 : -1;
   if(bM5 > 0) buyPts  += 8;
   else        sellPts += 8;

   double rng1 = MathMax(b1.high - b1.low, 1e-6);
   double closePosUp = (b1.close - b1.low) / rng1;
   double closePosDn = (b1.high - b1.close) / rng1;
   bool bullPull = (MathMin(b1.low, b2.low) <= m5e20 && b1.close > b1.open && b1.close > m5e20 && b1.close > b2.high && m5Rsi2 <= 60.0);
   bool bearPull = (MathMax(b1.high, b2.high) >= m5e20 && b1.close < b1.open && b1.close < m5e20 && b1.close < b2.low && m5Rsi2 >= 40.0);

   if(bullPull)                                      buyPts  += 12;
   else if(b1.close > b1.open && closePosUp >= 0.65) buyPts  += 7;
   if(bearPull)                                      sellPts += 12;
   else if(b1.close < b1.open && closePosDn >= 0.65) sellPts += 7;

   // 5. Optional Python AI Bridge Confluence Bonus (max 10 pts)
   if(g_bridge.fresh)
   {
      if(g_bridge.action == "BUY" || g_bridge.prob_buy > g_bridge.prob_sell + 0.08)
         buyPts += (g_bridge.action == "BUY") ? 10 : 5;
      else if(g_bridge.action == "SELL" || g_bridge.prob_sell > g_bridge.prob_buy + 0.08)
         sellPts += (g_bridge.action == "SELL") ? 10 : 5;
   }
   else
   {
      // Pure MQL5 mode: re-normalize max 90 -> 100 cleanly
      buyPts  = (int)MathRound((double)buyPts  * 100.0 / 90.0);
      sellPts = (int)MathRound((double)sellPts * 100.0 / 90.0);
   }

   buyPts  = MathMin(99, MathMax(0, buyPts));
   sellPts = MathMin(99, MathMax(0, sellPts));

   // --- Safety Penalties (Sideways Chop / Wide Spread / News) ---
   string newsTxt = "ปกติ";
   bool newsBlk = CheckNewsStatus(newsTxt);

   int domScore = MathMax(buyPts, sellPts);
   int oppScore = MathMin(buyPts, sellPts);
   int domDir   = (buyPts > sellPts) ? 1 : ((sellPts > buyPts) ? -1 : 0);

   // Penalize if both sides conflict closely or H1 ADX indicates dead sideways chop
   int conf = domScore;
   if(h1Adx < 15.0) conf = MathMin(conf, 55);
   if((domScore - oppScore) < 20) conf = MathMin(conf, 58);
   if(spRatio > InpMaxSpreadAtrRatio) conf = MathMin(conf, 50);

   string verdict = "WAIT";
   string reasonTh = "โครงสร้างยังไม่ชัด รอแท่งยืนยัน";
   if(newsBlk)
   {
      verdict  = "WAIT";
      conf     = MathMin(conf, 40);
      reasonTh = "ติดช่วงข่าวแรง หยุดรอก่อน";
   }
   else if(spRatio > InpMaxSpreadAtrRatio)
   {
      verdict  = "WAIT";
      reasonTh = StringFormat("สเปรดถ่าง (%.2fx ATR) รอก่อน", spRatio);
   }
   else if(conf >= InpMinActionConfPct && domDir != 0)
   {
      verdict = (domDir > 0) ? "BUY" : "SELL";
      if(domDir > 0)
         reasonTh = bullPull ? "เทรนด์ขึ้นชัด + ย่อ M5 EMA20 เด้งยืนยัน" : "เทรนด์หลาย TF เรียงขึ้นพร้อมโมเมนตัม";
      else
         reasonTh = bearPull ? "เทรนด์ลงชัด + เด้ง M5 EMA20 ทุบยืนยัน" : "เทรนด์หลาย TF เรียงลงพร้อมโมเมนตัม";
   }
   else if(h1Adx < 15.0)
   {
      reasonTh = StringFormat("ตลาดซึม/ไซด์เวย์ (ADX=%.0f) รอก่อน", h1Adx);
   }

   int digits = (int)SymbolInfoInteger(_Symbol, SYMBOL_DIGITS);
   double slDist = MathMax(m15Atr * 1.5, h1Atr * InpSlH1AtrMult);
   double refEntry = (domDir >= 0) ? ask : bid;
   double refSl = (domDir >= 0) ? NormalizeDouble(refEntry - slDist, digits)
                                : NormalizeDouble(refEntry + slDist, digits);
   double refTp = (domDir >= 0) ? NormalizeDouble(refEntry + slDist * InpRefRR, digits)
                                : NormalizeDouble(refEntry - slDist * InpRefRR, digits);

   g_sig.verdict       = verdict;
   g_sig.leanSide      = (domDir > 0) ? "ซื้อ" : ((domDir < 0) ? "ขาย" : "กลาง");
   g_sig.confidencePct = conf;
   g_sig.buyScore      = buyPts;
   g_sig.sellScore     = sellPts;
   g_sig.spotPrice     = bid;
   g_sig.refSl         = refSl;
   g_sig.refTp         = refTp;
   g_sig.spreadRatio   = spRatio;
   g_sig.h1Adx         = h1Adx;
   g_sig.mtfSummary    = StringFormat("H4:%s H1:%s M15:%s M5:%s",
                                      (bH4 > 0 ? "UP" : (bH4 < 0 ? "DN" : "MIX")),
                                      (bH1 > 0 ? "UP" : "DN"),
                                      (bM15 > 0 ? "UP" : "DN"),
                                      (bM5 > 0 ? "UP" : "DN"));
   g_sig.newsBlocked   = newsBlk;
   g_sig.newsText      = newsTxt;
   g_sig.reasonTh      = reasonTh;
   g_sig.evalTime      = TimeCurrent();
   return true;
}

string BuildMobilePushMessage()
{
   int digits = (int)SymbolInfoInteger(_Symbol, SYMBOL_DIGITS);
   if(g_sig.verdict == "BUY" || g_sig.verdict == "SELL")
   {
      string actTh = (g_sig.verdict == "BUY") ? "BUY ซื้อ" : "SELL ขาย";
      return StringFormat("[%s M5] %s (มั่นใจ %d%%) | ราคา:%s | SL:%s TP:%s | %s ADX:%.0f | ข่าว:%s",
                          _Symbol, actTh, g_sig.confidencePct,
                          DoubleToString(g_sig.spotPrice, digits),
                          DoubleToString(g_sig.refSl, digits),
                          DoubleToString(g_sig.refTp, digits),
                          g_sig.mtfSummary, g_sig.h1Adx, g_sig.newsText);
   }
   return StringFormat("[%s M5] WAIT รอก่อน (เอียง%s %d%%) | ราคา:%s | %s ADX:%.0f | %s",
                       _Symbol, g_sig.leanSide, g_sig.confidencePct,
                       DoubleToString(g_sig.spotPrice, digits),
                       g_sig.mtfSummary, g_sig.h1Adx, g_sig.reasonTh);
}

//+------------------------------------------------------------------+
//| Compact High-DPI Dark Thai HUD (Top-Right — Zero Overlap!)       |
//+------------------------------------------------------------------+
void SetNotifyHudRow(int idx, int rightX, int yPos, const string text, color col, int fontSize = 9)
{
   string name = NOTIFY_HUD_PREFIX + "L" + IntegerToString(idx);
   if(ObjectFind(0, name) < 0)
   {
      ObjectCreate(0, name, OBJ_LABEL, 0, 0, 0);
      ObjectSetInteger(0, name, OBJPROP_CORNER, CORNER_RIGHT_UPPER);
      ObjectSetInteger(0, name, OBJPROP_ANCHOR, ANCHOR_LEFT_UPPER);
      ObjectSetInteger(0, name, OBJPROP_BACK, false);
      ObjectSetInteger(0, name, OBJPROP_SELECTABLE, false);
      ObjectSetInteger(0, name, OBJPROP_HIDDEN, true);
      ObjectSetInteger(0, name, OBJPROP_ZORDER, 3);
   }
   ObjectSetInteger(0, name, OBJPROP_XDISTANCE, rightX);
   ObjectSetInteger(0, name, OBJPROP_YDISTANCE, yPos);
   ObjectSetString(0, name, OBJPROP_FONT, "Tahoma");
   ObjectSetInteger(0, name, OBJPROP_FONTSIZE, fontSize);
   ObjectSetInteger(0, name, OBJPROP_COLOR, col);
   ObjectSetString(0, name, OBJPROP_TEXT, StringSubstr(text, 0, 60)); // MT5 OBJ_LABEL <= 63 chars
}

void RenderNotifyHud()
{
   if(!InpShowHud || g_isTester) return;
   double dpi = MathMax(1.0, (double)TerminalInfoInteger(TERMINAL_SCREEN_DPI) / 96.0);
   ChartSetInteger(0, CHART_FOREGROUND, false);

   int padR   = (int)MathRound(14.0 * dpi);
   int boxY   = (int)MathRound(34.0 * dpi);
   int rowGap = (int)MathRound(22.0 * dpi);
   int topOff = (int)MathRound(38.0 * dpi);
   int boxW   = g_hudCollapsed ? (int)MathRound(310.0 * dpi) : (int)MathRound(400.0 * dpi);
   int boxH   = g_hudCollapsed ? (int)MathRound(32.0 * dpi)  : (topOff + rowGap * 5 + (int)MathRound(14.0 * dpi));
   int bgX    = padR + boxW;
   int textX  = bgX - (int)MathRound(12.0 * dpi);

   string bg = NOTIFY_HUD_PREFIX + "BG";
   if(ObjectFind(0, bg) < 0)
   {
      ObjectCreate(0, bg, OBJ_RECTANGLE_LABEL, 0, 0, 0);
      ObjectSetInteger(0, bg, OBJPROP_CORNER, CORNER_RIGHT_UPPER);
      ObjectSetInteger(0, bg, OBJPROP_BACK, false);
      ObjectSetInteger(0, bg, OBJPROP_BORDER_TYPE, BORDER_FLAT);
      ObjectSetInteger(0, bg, OBJPROP_SELECTABLE, false);
      ObjectSetInteger(0, bg, OBJPROP_HIDDEN, true);
      ObjectSetInteger(0, bg, OBJPROP_ZORDER, 1);
   }
   ObjectSetInteger(0, bg, OBJPROP_XDISTANCE, bgX);
   ObjectSetInteger(0, bg, OBJPROP_YDISTANCE, boxY);
   ObjectSetInteger(0, bg, OBJPROP_XSIZE, boxW);
   ObjectSetInteger(0, bg, OBJPROP_YSIZE, boxH);
   ObjectSetInteger(0, bg, OBJPROP_BGCOLOR, C'15,23,42');
   ObjectSetInteger(0, bg, OBJPROP_BORDER_COLOR, C'56,189,248');

   // Toggle Button
   string btn = NOTIFY_HUD_PREFIX + "TOGGLE";
   int btnW = (int)MathRound(58.0 * dpi);
   int btnH = (int)MathRound(20.0 * dpi);
   if(ObjectFind(0, btn) < 0)
   {
      ObjectCreate(0, btn, OBJ_BUTTON, 0, 0, 0);
      ObjectSetInteger(0, btn, OBJPROP_CORNER, CORNER_RIGHT_UPPER);
      ObjectSetInteger(0, btn, OBJPROP_BACK, false);
      ObjectSetInteger(0, btn, OBJPROP_SELECTABLE, false);
      ObjectSetInteger(0, btn, OBJPROP_HIDDEN, true);
      ObjectSetInteger(0, btn, OBJPROP_ZORDER, 5);
   }
   ObjectSetInteger(0, btn, OBJPROP_XDISTANCE, padR + btnW + (int)MathRound(6.0 * dpi));
   ObjectSetInteger(0, btn, OBJPROP_YDISTANCE, boxY + (int)MathRound(6.0 * dpi));
   ObjectSetInteger(0, btn, OBJPROP_XSIZE, btnW);
   ObjectSetInteger(0, btn, OBJPROP_YSIZE, btnH);
   ObjectSetString(0, btn, OBJPROP_FONT, "Tahoma");
   ObjectSetInteger(0, btn, OBJPROP_FONTSIZE, 8);
   ObjectSetString(0, btn, OBJPROP_TEXT, g_hudCollapsed ? "กาง" : "พับ");
   ObjectSetInteger(0, btn, OBJPROP_BGCOLOR, C'30,41,59');
   ObjectSetInteger(0, btn, OBJPROP_COLOR, C'226,232,240');
   ObjectSetInteger(0, btn, OBJPROP_STATE, false);

   color vCol = (g_sig.verdict == "BUY") ? C'74,222,128'
              : ((g_sig.verdict == "SELL") ? C'248,113,113' : C'250,204,21');

   if(g_hudCollapsed)
   {
      for(int r = 1; r <= 5; r++) ObjectDelete(0, NOTIFY_HUD_PREFIX + "L" + IntegerToString(r));
      ObjectDelete(0, NOTIFY_HUD_PREFIX + "TESTBTN");
      string mini = StringFormat("แจ้งเตือน %s: %s (%d%%)", _Symbol, g_sig.verdict, g_sig.confidencePct);
      SetNotifyHudRow(0, textX, boxY + (int)MathRound(8.0 * dpi), mini, vCol, 9);
      ChartRedraw(0);
      return;
   }

   // Instant Test Push Button
   string tbtn = NOTIFY_HUD_PREFIX + "TESTBTN";
   int tbtnW = (int)MathRound(76.0 * dpi);
   if(ObjectFind(0, tbtn) < 0)
   {
      ObjectCreate(0, tbtn, OBJ_BUTTON, 0, 0, 0);
      ObjectSetInteger(0, tbtn, OBJPROP_CORNER, CORNER_RIGHT_UPPER);
      ObjectSetInteger(0, tbtn, OBJPROP_BACK, false);
      ObjectSetInteger(0, tbtn, OBJPROP_SELECTABLE, false);
      ObjectSetInteger(0, tbtn, OBJPROP_HIDDEN, true);
      ObjectSetInteger(0, tbtn, OBJPROP_ZORDER, 5);
   }
   ObjectSetInteger(0, tbtn, OBJPROP_XDISTANCE, padR + btnW + tbtnW + (int)MathRound(12.0 * dpi));
   ObjectSetInteger(0, tbtn, OBJPROP_YDISTANCE, boxY + (int)MathRound(6.0 * dpi));
   ObjectSetInteger(0, tbtn, OBJPROP_XSIZE, tbtnW);
   ObjectSetInteger(0, tbtn, OBJPROP_YSIZE, btnH);
   ObjectSetString(0, tbtn, OBJPROP_FONT, "Tahoma");
   ObjectSetInteger(0, tbtn, OBJPROP_FONTSIZE, 8);
   ObjectSetString(0, tbtn, OBJPROP_TEXT, "ส่ง Push");
   ObjectSetInteger(0, tbtn, OBJPROP_BGCOLOR, C'14,116,144');
   ObjectSetInteger(0, tbtn, OBJPROP_COLOR, C'248,250,252');
   ObjectSetInteger(0, tbtn, OBJPROP_STATE, false);

   int digits = (int)SymbolInfoInteger(_Symbol, SYMBOL_DIGITS);
   string l0 = StringFormat("Notify M5 (ทุก %dน.) | %s", MathMax(1, InpIntervalMinutes), _Symbol);
   string l1 = StringFormat("สัญญาณ: %s | มั่นใจ %d%% (B:%d%% S:%d%%)", g_sig.verdict, g_sig.confidencePct, g_sig.buyScore, g_sig.sellScore);
   string l2 = StringFormat("เทรนด์: %s | ADX:%.0f", g_sig.mtfSummary, g_sig.h1Adx);
   string l3 = StringFormat("อ้างอิง: SL %s | TP %s (R:R %.1f)",
                            DoubleToString(g_sig.refSl, digits), DoubleToString(g_sig.refTp, digits), InpRefRR);
   string l4 = StringFormat("ข่าว: %s | Sp/ATR: %.3f", g_sig.newsText, g_sig.spreadRatio);
   string l5 = "เหตุผล: " + g_sig.reasonTh;

   SetNotifyHudRow(0, textX, boxY + (int)MathRound(8.0 * dpi), l0, C'56,189,248', 9);
   SetNotifyHudRow(1, textX, boxY + topOff + rowGap * 0,       l1, vCol,          9);
   SetNotifyHudRow(2, textX, boxY + topOff + rowGap * 1,       l2, C'186,230,253', 9);
   SetNotifyHudRow(3, textX, boxY + topOff + rowGap * 2,       l3, C'167,243,208', 9);
   SetNotifyHudRow(4, textX, boxY + topOff + rowGap * 3,       l4, (g_sig.newsBlocked ? C'251,146,60' : C'203,213,225'), 9);
   SetNotifyHudRow(5, textX, boxY + topOff + rowGap * 4,       l5, C'226,232,240', 8);
   ChartRedraw(0);
}

//+------------------------------------------------------------------+
//| Expert Lifecycle (ZERO ORDER EXECUTION)                          |
//+------------------------------------------------------------------+
int OnInit()
{
   g_isTester = (bool)MQLInfoInteger(MQL_TESTER);

   g_hM5Ema20  = iMA(_Symbol, PERIOD_M5,  20, 0, MODE_EMA, PRICE_CLOSE);
   g_hM5Ema50  = iMA(_Symbol, PERIOD_M5,  50, 0, MODE_EMA, PRICE_CLOSE);
   g_hM5Atr14  = iATR(_Symbol, PERIOD_M5, 14);
   g_hM5Rsi14  = iRSI(_Symbol, PERIOD_M5, 14, PRICE_CLOSE);
   g_hM15Ema20 = iMA(_Symbol, PERIOD_M15, 20, 0, MODE_EMA, PRICE_CLOSE);
   g_hM15Ema50 = iMA(_Symbol, PERIOD_M15, 50, 0, MODE_EMA, PRICE_CLOSE);
   g_hM15Atr14 = iATR(_Symbol, PERIOD_M15, 14);
   g_hH1Ema20  = iMA(_Symbol, PERIOD_H1,  20, 0, MODE_EMA, PRICE_CLOSE);
   g_hH1Ema50  = iMA(_Symbol, PERIOD_H1,  50, 0, MODE_EMA, PRICE_CLOSE);
   g_hH1Atr14  = iATR(_Symbol, PERIOD_H1, 14);
   g_hH1Adx14  = iADX(_Symbol, PERIOD_H1, 14);
   g_hH4Ema20  = iMA(_Symbol, PERIOD_H4,  20, 0, MODE_EMA, PRICE_CLOSE);
   g_hH4Ema50  = iMA(_Symbol, PERIOD_H4,  50, 0, MODE_EMA, PRICE_CLOSE);
   g_hH4Ema100 = iMA(_Symbol, PERIOD_H4, 100, 0, MODE_EMA, PRICE_CLOSE);

   if(g_hM5Ema20 == INVALID_HANDLE || g_hM5Ema50 == INVALID_HANDLE ||
      g_hM5Atr14 == INVALID_HANDLE || g_hM5Rsi14 == INVALID_HANDLE ||
      g_hM15Ema20 == INVALID_HANDLE || g_hM15Ema50 == INVALID_HANDLE ||
      g_hM15Atr14 == INVALID_HANDLE || g_hH1Ema20 == INVALID_HANDLE ||
      g_hH1Ema50 == INVALID_HANDLE || g_hH1Atr14 == INVALID_HANDLE ||
      g_hH1Adx14 == INVALID_HANDLE || g_hH4Ema20 == INVALID_HANDLE ||
      g_hH4Ema50 == INVALID_HANDLE || g_hH4Ema100 == INVALID_HANDLE)
   {
      Print("AuraQuant_Signal_Notify_M5 INIT ERROR: Indicator handle failed.");
      return INIT_FAILED;
   }

   ObjectsDeleteAll(0, NOTIFY_HUD_PREFIX);
   int stepSec = MathMax(60, InpIntervalMinutes * 60);
   g_lastNotifySlot = (long)(TimeGMT() / stepSec);

   if(EvaluateClosedBarSignal())
   {
      RenderNotifyHud();
      if(InpSendTestPushOnInit && !g_isTester)
         PushMobileSafe(BuildMobilePushMessage());
   }
   else
   {
      g_sig.verdict = "WAIT"; g_sig.confidencePct = 0; g_sig.reasonTh = "กำลังโหลดข้อมูลกราฟ...";
      RenderNotifyHud();
   }

   if(!g_isTester) EventSetTimer(5);
   return INIT_SUCCEEDED;
}

void OnDeinit(const int reason)
{
   if(!g_isTester) EventKillTimer();
   if(g_hM5Ema20  != INVALID_HANDLE) IndicatorRelease(g_hM5Ema20);
   if(g_hM5Ema50  != INVALID_HANDLE) IndicatorRelease(g_hM5Ema50);
   if(g_hM5Atr14  != INVALID_HANDLE) IndicatorRelease(g_hM5Atr14);
   if(g_hM5Rsi14  != INVALID_HANDLE) IndicatorRelease(g_hM5Rsi14);
   if(g_hM15Ema20 != INVALID_HANDLE) IndicatorRelease(g_hM15Ema20);
   if(g_hM15Ema50 != INVALID_HANDLE) IndicatorRelease(g_hM15Ema50);
   if(g_hM15Atr14 != INVALID_HANDLE) IndicatorRelease(g_hM15Atr14);
   if(g_hH1Ema20  != INVALID_HANDLE) IndicatorRelease(g_hH1Ema20);
   if(g_hH1Ema50  != INVALID_HANDLE) IndicatorRelease(g_hH1Ema50);
   if(g_hH1Atr14  != INVALID_HANDLE) IndicatorRelease(g_hH1Atr14);
   if(g_hH1Adx14  != INVALID_HANDLE) IndicatorRelease(g_hH1Adx14);
   if(g_hH4Ema20  != INVALID_HANDLE) IndicatorRelease(g_hH4Ema20);
   if(g_hH4Ema50  != INVALID_HANDLE) IndicatorRelease(g_hH4Ema50);
   if(g_hH4Ema100 != INVALID_HANDLE) IndicatorRelease(g_hH4Ema100);
   ObjectsDeleteAll(0, NOTIFY_HUD_PREFIX);
   ChartRedraw(0);
}

void OnTimer()
{
   if(g_isTester) return;
   if(!EvaluateClosedBarSignal()) return;
   RenderNotifyHud();

   int stepSec = MathMax(60, InpIntervalMinutes * 60);
   long curSlot = (long)(TimeGMT() / stepSec);
   if(curSlot != g_lastNotifySlot)
   {
      g_lastNotifySlot = curSlot;
      if(!IsMarketLikelyOpen()) return;
      if(InpNotifyOnlyActionable && g_sig.verdict == "WAIT") return;
      PushMobileSafe(BuildMobilePushMessage());
   }
}

void OnTick()
{
   // Lightweight live price refresh on HUD; 5-minute Push is strictly driven by closed bars via OnTimer()
   MqlTick tk;
   if(SymbolInfoTick(_Symbol, tk))
      g_lastTickTimeSeen = tk.time;
}

void OnChartEvent(const int id, const long &lparam, const double &dparam, const string &sparam)
{
   if(id != CHARTEVENT_OBJECT_CLICK) return;
   if(sparam == NOTIFY_HUD_PREFIX + "TOGGLE")
   {
      g_hudCollapsed = !g_hudCollapsed;
      RenderNotifyHud();
   }
   else if(sparam == NOTIFY_HUD_PREFIX + "TESTBTN")
   {
      if(EvaluateClosedBarSignal())
      {
         RenderNotifyHud();
         PushMobileSafe(BuildMobilePushMessage());
      }
   }
}
//+------------------------------------------------------------------+
