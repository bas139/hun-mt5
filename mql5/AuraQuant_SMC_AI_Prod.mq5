//+------------------------------------------------------------------+
//|                                      AuraQuant_SMC_AI_Prod.mq5   |
//|  Autonomous SMC + Calibrated ML (TreeSHAP) + Live News EA        |
//|  Supports BOTH XAUUSDm (Gold Spot) & BTCUSDm (separate presets)  |
//|                                                                  |
//|  5 Pillars Hard-Locked in Production Code:                       |
//|   1. Non-Repainting MT5 Spot M5/M15/H1/D1 SMC (BOS/OB/Retest/FVG)|
//|   2. Autonomous Flat (BUY/SELL/SKIP, 0.25/0.50/1.00% risk) &     |
//|      Open-Position Management (HOLD / CLOSE before SL/TP)        |
//|   3. Auto Breakeven (+1.0R) + ATR Trailing (+1.2R, 1.2x M15 ATR) |
//|   4. Hard News Blackout (USD High +-30m / Med +-15m / Break 45m) |
//|      + Spread/ATR>0.15 + 5-Layer Breakers + Hard Demo Lock 100%  |
//|   5. Dark Thai HUD + Chart OB/FVG/BOS Zones + MT5 Mobile Push    |
//+------------------------------------------------------------------+
#property copyright "AuraQuant MT5"
#property version   "1.00"
#property strict

#include <Trade\Trade.mqh>

#define AQ_SMC_VERSION "SMC_AI_Prod_1.00"
#define HUD_PREFIX     "AQ_SMCAI_HUD_"
#define ZONE_PREFIX    "AQ_SMCAI_ZONE_"

//--- Inputs: Hard Demo Lock & 5-Layer Breakers
input group "=== 5-Layer Portfolio Armor & Hard Demo Lock ==="
input bool   InpHardDemoLock          = true;   // HARD DEMO LOCK: 100% block Live/Real accounts!
input long   InpMagicNumber           = 202651; // Magic Number (202651=XAUUSDm | 202652=BTCUSDm)
input double InpRiskProbePct          = 0.25;   // Tier 1 (Probe / ลองเชิง) Risk %
input double InpRiskNormalPct         = 0.50;   // Tier 2 (Normal / ปกติ) Risk %
input double InpRiskHighPct           = 1.00;   // Tier 3 (High Conviction / มั่นใจสูง) Risk %
input double InpMaxRiskCapPct         = 1.50;   // Hard Risk Cap per trade (% Equity, NEVER exceeded)
input double InpMinRR                 = 1.50;   // Mandatory Minimum R:R (Hard SL + Hard TP)
input double InpDefaultRR             = 1.80;   // Default Target R:R when native SMC computes TP
input double InpDailyLossLimitPct     = 3.00;   // Daily Loss Breaker (-3.0% -> halt until next UTC day)
input int    InpConsecLossLimit       = 3;      // Consecutive Losses Breaker (3 losses -> cooldown)
input int    InpCooldownMinutes       = 60;     // Cooldown duration after 3 consec losses (minutes)
input double InpMaxLotSize            = 2.00;   // Max Lot cap
input double InpMaxRiskOvershootMult  = 1.25;   // Hard-reject if MinLot pushes risk > N x target

//--- Inputs: Hard News Blackout & Spread Guard
input group "=== Hard News Blackout & Spread Filter ==="
input bool   InpEnableUsdCalendar     = true;   // Hard MT5 USD Calendar Blackout
input int    InpHighNewsWindowMin     = 30;     // USD High-Impact Blackout (+-30 min)
input int    InpMedNewsWindowMin      = 15;     // USD Medium-Impact Blackout (+-15 min)
input double InpMaxSpreadAtrRatio     = 0.15;   // Block entry if Spread / M15 ATR14 > 0.15

//--- Inputs: Breakeven & ATR Trailing Stop
input group "=== Breakeven (+1.0R) & ATR Trailing (+1.2R) ==="
input double InpBreakevenTriggerR     = 1.00;   // Lock Breakeven at +1.0R
input double InpBreakevenBufferR      = 0.05;   // Breakeven fee buffer (+0.05R)
input double InpTrailTriggerR         = 1.20;   // Activate ATR Trailing Stop at +1.2R
input double InpTrailM15AtrMult       = 1.20;   // Trailing distance = 1.2x M15 ATR14

//--- Inputs: SMC & Hybrid AI Brain Bridge
input group "=== SMC Non-Repainting & Python AI Brain Bridge ==="
input int    InpSwingLen              = 3;      // Confirmed Fractal Swing Length (left=3, right=3)
input double InpMinFvgAtr             = 0.25;   // Min Live FVG gap size (x M15 ATR14)
input int    InpObMaxAgeBars          = 48;     // Max OB lifetime in M15 bars
input int    InpFvgMaxAgeBars         = 36;     // Max FVG lifetime in M15 bars
input string InpAiBridgeFolder        = "aq_smc_ai"; // Common\Files\aq_smc_ai\signal_{SYMBOL}.txt
input int    InpMaxSignalAgeSec       = 180;    // Max bridge signal age (seconds)
input bool   InpAllowNativeSmcFallback = true;  // If Python Brain offline, allow pure closed-bar SMC

//--- Inputs: HUD, Zones & Mobile Push
input group "=== Dark Thai HUD, OB/FVG/BOS Zones & Mobile Push ==="
input bool   InpShowDarkHud           = true;   // Show Dark Thai HUD panel
input bool   InpDrawSmcZones          = true;   // Draw OB / FVG / BOS zones on chart
input bool   InpPushNotifyMobile      = true;   // Instant MT5 Mobile Push notifications
input bool   InpLogEvents             = true;   // Structured Journal logging

//--- Indicator Handles
CTrade   g_trade;
int      g_hM5Ema20   = INVALID_HANDLE;
int      g_hM5Ema50   = INVALID_HANDLE;
int      g_hM15Ema20  = INVALID_HANDLE;
int      g_hM15Ema50  = INVALID_HANDLE;
int      g_hM15Atr14  = INVALID_HANDLE;
int      g_hH1Ema20   = INVALID_HANDLE;
int      g_hH1Ema50   = INVALID_HANDLE;
int      g_hD1Ema10   = INVALID_HANDLE;
int      g_hD1Ema20   = INVALID_HANDLE;

//--- Runtime & SMC State
bool     g_isTester           = false;
bool     g_isVisual           = false;
datetime g_lastM15BarTime     = 0;
datetime g_lastExitBarTime    = 0;

// Position tracking
ulong    g_posTicket          = 0;
double   g_posInitSlDist      = 0.0;
double   g_posPeakFav         = 0.0;
bool     g_posBeLocked        = false;
double   g_posRiskPct         = 0.50;
string   g_posTierLabel       = "NORMAL_050";

// 5-Layer Breaker state
long     g_dayKey             = -1;
double   g_dayStartEquity     = 0.0;
bool     g_dailyHalted        = false;
bool     g_dailyAlertSent     = false;
int      g_consecLosses       = 0;
datetime g_cooldownUntil      = 0;
bool     g_cooldownAlertSent  = false;
bool     g_newsAlertSent      = false;

// Live SMC Snapshot (closed M15 bars)
int      g_bosDir             = 0;
double   g_bosLevel           = 0.0;
datetime g_bosTime            = 0;
int      g_obDir              = 0;
double   g_obLow              = 0.0;
double   g_obHigh             = 0.0;
datetime g_obTime             = 0;
bool     g_obRetest           = false;
bool     g_obConfirm          = false;
int      g_fvgDir             = 0;
double   g_fvgLow             = 0.0;
double   g_fvgHigh            = 0.0;
datetime g_fvgTime            = 0;
bool     g_fvgInZone          = false;

// Live AI Brain Bridge payload
struct AiBridgeSignal
{
   bool     fresh;
   long     ts_utc;
   long     bar_time;
   string   action;       // BUY / SELL / SKIP / HOLD / CLOSE
   double   risk_pct;
   string   risk_tier;
   double   sl;
   double   tp;
   double   rr;
   double   prob_buy;
   double   prob_sell;
   double   prob_hold;
   string   top_shap;
   bool     news_blackout;
   string   news_reason;
   string   engine;
   string   reason_th;
};
AiBridgeSignal g_aiSig;

// News & HUD telemetry
bool     g_newsBlockedNow     = false;
string   g_newsReasonNow      = "ปกติ (ไม่มีข่าวแรง)";
string   g_hudBiasText        = "D1:- H1:- M15:- M5:-";
string   g_hudAiAction        = "WAIT";
string   g_hudAiReason        = "กำลังวิเคราะห์โครงสร้างตลาด...";
double   g_lastM15Atr         = 0.0;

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

void NotifyMobile(const string msg)
{
   if(g_isTester || !InpPushNotifyMobile) return;
   SendNotification(StringSubstr(msg, 0, 250));
}

bool IsDemoAccountEnforced()
{
   if(g_isTester) return true;
   if(!InpHardDemoLock) return true;
   return (AccountInfoInteger(ACCOUNT_TRADE_MODE) == ACCOUNT_TRADE_MODE_DEMO);
}

bool ReadBuf(int handle, int shift, double &val)
{
   double b[1];
   if(CopyBuffer(handle, 0, shift, 1, b) != 1) return false;
   if(!MathIsValidNumber(b[0]) || b[0] == EMPTY_VALUE) return false;
   val = b[0];
   return true;
}

double GetMinStopDist()
{
   double pt = SymbolInfoDouble(_Symbol, SYMBOL_POINT);
   long req  = MathMax(SymbolInfoInteger(_Symbol, SYMBOL_TRADE_STOPS_LEVEL),
                       SymbolInfoInteger(_Symbol, SYMBOL_TRADE_FREEZE_LEVEL));
   return (double)req * pt;
}

bool HasOurPosition(ulong &outTicket)
{
   outTicket = 0;
   for(int i = PositionsTotal() - 1; i >= 0; i--)
   {
      ulong tk = PositionGetTicket(i);
      if(tk == 0) continue;
      if(PositionGetString(POSITION_SYMBOL) == _Symbol &&
         PositionGetInteger(POSITION_MAGIC) == InpMagicNumber)
      {
         outTicket = tk;
         return true;
      }
   }
   return false;
}

//+------------------------------------------------------------------+
//| 1. Hard News Blackout (MT5 Native USD Calendar + Breaking News)  |
//+------------------------------------------------------------------+
bool CheckHardNewsBlackout(string &outReason)
{
   outReason = "ปกติ (ไม่มีข่าวแรง)";

   // A. Breaking News 45-min blackout from Python Live News Guard
   if(g_aiSig.fresh && g_aiSig.news_blackout)
   {
      outReason = "ข่าวด่วน 45น.: " + StringSubstr(g_aiSig.news_reason, 0, 42);
      return true;
   }

   // B. Native MT5 Economic Calendar USD (High +-30m / Medium +-15m)
   if(!InpEnableUsdCalendar || g_isTester) return false;

   datetime nowSrv = TimeCurrent();
   int maxWinSec = MathMax(InpHighNewsWindowMin, InpMedNewsWindowMin) * 60;
   MqlCalendarValue vals[];
   ResetLastError();
   int cnt = CalendarValueHistory(vals, nowSrv - maxWinSec, nowSrv + maxWinSec, NULL, "USD");
   if(cnt <= 0) return false;

   for(int i = 0; i < cnt; i++)
   {
      MqlCalendarEvent ev;
      if(!CalendarEventById(vals[i].event_id, ev)) continue;
      long diffSec = MathAbs((long)vals[i].time - (long)nowSrv);

      if(ev.importance == CALENDAR_IMPORTANCE_HIGH && diffSec <= InpHighNewsWindowMin * 60)
      {
         outReason = StringFormat("ข่าว USD HIGH (+-%dm): %s", InpHighNewsWindowMin, StringSubstr(ev.name, 0, 32));
         return true;
      }
      if(ev.importance == CALENDAR_IMPORTANCE_MODERATE && diffSec <= InpMedNewsWindowMin * 60)
      {
         outReason = StringFormat("ข่าว USD MED (+-%dm): %s", InpMedNewsWindowMin, StringSubstr(ev.name, 0, 32));
         return true;
      }
   }
   return false;
}

//+------------------------------------------------------------------+
//| 2. 5-Layer Portfolio Breakers (Daily -3% + 3 Losses -> 60m)      |
//+------------------------------------------------------------------+
void UpdateBreakersState()
{
   datetime nowGmt = TimeGMT();
   long todayKey = (long)(nowGmt / 86400);
   double equity = AccountInfoDouble(ACCOUNT_EQUITY);

   if(g_dayKey != todayKey || g_dayStartEquity <= 0.0)
   {
      g_dayKey         = todayKey;
      g_dayStartEquity = equity;
      g_dailyHalted    = false;
      g_dailyAlertSent = false;
   }

   double dailyDropPct = (g_dayStartEquity > 0.0) ? ((g_dayStartEquity - equity) / g_dayStartEquity * 100.0) : 0.0;
   if(dailyDropPct >= InpDailyLossLimitPct)
   {
      g_dailyHalted = true;
      if(!g_dailyAlertSent)
      {
         g_dailyAlertSent = true;
         string msg = StringFormat("BREAKER [%s]: ขาดทุนรายวันถึง -%.2f%% (ลิมิต -%.1f%%) หยุดเทรดถึงวันใหม่!",
                                   _Symbol, dailyDropPct, InpDailyLossLimitPct);
         Print(msg);
         NotifyMobile(msg);
      }
   }

   // Sync consecutive losses from broker deal history
   datetime nowSrv = TimeCurrent();
   datetime fromT = nowSrv - 86400 * 14;
   if(fromT < 0) fromT = 0;
   if(!HistorySelect(fromT, nowSrv + 60)) return;

   int total = HistoryDealsTotal();
   int streak = 0;
   datetime lastLossTime = 0;
   for(int i = total - 1; i >= 0; i--)
   {
      ulong dl = HistoryDealGetTicket(i);
      if(dl == 0) continue;
      if(HistoryDealGetInteger(dl, DEAL_MAGIC) != InpMagicNumber) continue;
      if(HistoryDealGetString(dl, DEAL_SYMBOL) != _Symbol) continue;
      long entry = HistoryDealGetInteger(dl, DEAL_ENTRY);
      if(entry != DEAL_ENTRY_OUT && entry != DEAL_ENTRY_OUT_BY) continue;

      double net = HistoryDealGetDouble(dl, DEAL_PROFIT)
                 + HistoryDealGetDouble(dl, DEAL_COMMISSION)
                 + HistoryDealGetDouble(dl, DEAL_SWAP);
      if(net <= 0.0)
      {
         if(streak == 0) lastLossTime = (datetime)HistoryDealGetInteger(dl, DEAL_TIME);
         streak++;
      }
      else
      {
         break;
      }
   }
   g_consecLosses = streak;

   if(InpConsecLossLimit > 0 && g_consecLosses >= InpConsecLossLimit && lastLossTime > 0)
   {
      datetime untilT = lastLossTime + InpCooldownMinutes * 60;
      if(untilT > g_cooldownUntil)
      {
         g_cooldownUntil = untilT;
         g_cooldownAlertSent = false;
      }
      if(nowSrv < g_cooldownUntil && !g_cooldownAlertSent)
      {
         g_cooldownAlertSent = true;
         string msg = StringFormat("BREAKER [%s]: แพ้ติดกัน %d ไม้ พักเครื่อง %d นาที!",
                                   _Symbol, g_consecLosses, InpCooldownMinutes);
         Print(msg);
         NotifyMobile(msg);
      }
   }
}

//+------------------------------------------------------------------+
//| 3. Zero-Lookahead Closed-Bar SMC Detector (BOS / OB / FVG)       |
//+------------------------------------------------------------------+
void ComputeClosedBarSmcM15()
{
   MqlRates r[];
   ArraySetAsSeries(r, false); // chronological: 0..copied-1, ALL strictly closed bars (startPos=1)
   int copied = CopyRates(_Symbol, PERIOD_M15, 1, 140, r);
   if(copied < 40) return;

   double atrBuf[];
   ArraySetAsSeries(atrBuf, false);
   if(CopyBuffer(g_hM15Atr14, 0, 1, copied, atrBuf) < copied) return;

   double lastSh = 0.0, lastSl = 0.0;
   int lastShIdx = -1, lastSlIdx = -1;
   bool shBroken = false, slBroken = false;

   int bosD = 0; double bosLvl = 0.0; datetime bosT = 0;
   int obD = 0; double obLo = 0.0, obHi = 0.0; datetime obT = 0; int obIdx = -1; bool obTouched = false;
   bool obRet = false, obConf = false;
   int fvgD = 0; double fvgLo = 0.0, fvgHi = 0.0; datetime fvgT = 0; int fvgIdx = -1; bool fvgIn = false;

   int k = MathMax(2, InpSwingLen);
   for(int t = 0; t < copied; t++)
   {
      double a = MathMax(atrBuf[t], SymbolInfoDouble(_Symbol, SYMBOL_POINT) * 10.0);
      double o = r[t].open, h = r[t].high, l = r[t].low, c = r[t].close;

      // Strictly confirmed fractal pivot at p = t - k
      int p = t - k;
      if(p >= k)
      {
         bool isMax = (r[p].high > r[p - 1].high);
         bool isMin = (r[p].low  < r[p - 1].low);
         for(int j = p - k; j <= t; j++)
         {
            if(r[j].high > r[p].high) isMax = false;
            if(r[j].low  < r[p].low)  isMin = false;
         }
         if(isMax) { lastSh = r[p].high; lastShIdx = p; shBroken = false; }
         if(isMin) { lastSl = r[p].low;  lastSlIdx = p; slBroken = false; }
      }

      // BOS + OB creation
      if(!shBroken && lastSh > 0.0 && c > lastSh)
      {
         shBroken = true;
         bosD = 1; bosLvl = lastSh; bosT = r[t].time;
         int sLo = MathMax(1, MathMax(lastShIdx, t - 15));
         int obF = MathMax(0, t - 1);
         for(int j = t - 1; j >= sLo; j--)
            if(r[j].close < r[j].open) { obF = j; break; }
         obD = 1;
         obLo = r[obF].low;
         obHi = MathMax(r[obF].open, r[obF].close);
         if(obHi <= obLo) obHi = r[obF].high;
         obT = r[obF].time; obIdx = obF; obTouched = false;
      }
      else if(!slBroken && lastSl > 0.0 && c < lastSl)
      {
         slBroken = true;
         bosD = -1; bosLvl = lastSl; bosT = r[t].time;
         int sLo = MathMax(1, MathMax(lastSlIdx, t - 15));
         int obF = MathMax(0, t - 1);
         for(int j = t - 1; j >= sLo; j--)
            if(r[j].close > r[j].open) { obF = j; break; }
         obD = -1;
         obLo = MathMin(r[obF].open, r[obF].close);
         obHi = r[obF].high;
         if(obHi <= obLo) obLo = r[obF].low;
         obT = r[obF].time; obIdx = obF; obTouched = false;
      }

      // OB Retest / Confirm / Invalidation
      obRet = false; obConf = false;
      if(obD != 0)
      {
         if((t - obIdx) > InpObMaxAgeBars) { obD = 0; obLo = obHi = 0.0; }
         else if(obD == 1)
         {
            if(c < obLo - 0.15 * a) { obD = 0; obLo = obHi = 0.0; }
            else if(t > obIdx + 1)
            {
               if(l <= obHi && c >= obLo) { obRet = true; obTouched = true; }
               if(obTouched && c > o && c > obHi && t >= 1 && c > r[t - 1].high) obConf = true;
            }
         }
         else if(obD == -1)
         {
            if(c > obHi + 0.15 * a) { obD = 0; obLo = obHi = 0.0; }
            else if(t > obIdx + 1)
            {
               if(h >= obLo && c <= obHi) { obRet = true; obTouched = true; }
               if(obTouched && c < o && c < obLo && t >= 1 && c < r[t - 1].low) obConf = true;
            }
         }
      }

      // Live 3-bar closed FVG
      if(t >= 2)
      {
         double gapUp = l - r[t - 2].high;
         double gapDn = r[t - 2].low - h;
         if(gapUp >= InpMinFvgAtr * a)
         {
            fvgD = 1; fvgLo = r[t - 2].high; fvgHi = l; fvgT = r[t - 1].time; fvgIdx = t;
         }
         else if(gapDn >= InpMinFvgAtr * a)
         {
            fvgD = -1; fvgLo = h; fvgHi = r[t - 2].low; fvgT = r[t - 1].time; fvgIdx = t;
         }
      }
      fvgIn = false;
      if(fvgD != 0 && t > fvgIdx)
      {
         if((t - fvgIdx) > InpFvgMaxAgeBars) { fvgD = 0; fvgLo = fvgHi = 0.0; }
         else if(fvgD == 1)
         {
            if(c < fvgLo) { fvgD = 0; fvgLo = fvgHi = 0.0; }
            else if(l <= fvgHi && h >= fvgLo) fvgIn = true;
         }
         else if(fvgD == -1)
         {
            if(c > fvgHi) { fvgD = 0; fvgLo = fvgHi = 0.0; }
            else if(h >= fvgLo && l <= fvgHi) fvgIn = true;
         }
      }
   }

   g_bosDir = bosD; g_bosLevel = bosLvl; g_bosTime = bosT;
   g_obDir = obD; g_obLow = obLo; g_obHigh = obHi; g_obTime = obT; g_obRetest = obRet; g_obConfirm = obConf;
   g_fvgDir = fvgD; g_fvgLow = fvgLo; g_fvgHigh = fvgHi; g_fvgTime = fvgT; g_fvgInZone = fvgIn;
   g_lastM15Atr = atrBuf[copied - 1];
}

//+------------------------------------------------------------------+
//| 4. Read Python Calibrated ML + TreeSHAP + Gemini Bridge File     |
//+------------------------------------------------------------------+
void ReadAiBridgeSignal()
{
   g_aiSig.fresh = false;
   if(g_isTester) return;

   string fn = InpAiBridgeFolder + "\\signal_" + SanitizeId(_Symbol) + ".txt";
   int fh = FileOpen(fn, FILE_READ | FILE_TXT | FILE_ANSI | FILE_COMMON);
   if(fh == INVALID_HANDLE) return;

   AiBridgeSignal s;
   s.fresh = false; s.ts_utc = 0; s.bar_time = 0; s.action = "SKIP"; s.risk_pct = 0.0;
   s.risk_tier = "NONE"; s.sl = 0.0; s.tp = 0.0; s.rr = 0.0;
   s.prob_buy = 0.0; s.prob_sell = 0.0; s.prob_hold = 1.0;
   s.top_shap = ""; s.news_blackout = false; s.news_reason = ""; s.engine = "BRIDGE"; s.reason_th = "";

   while(!FileIsEnding(fh))
   {
      string line = FileReadString(fh);
      int eq = StringFind(line, "=");
      if(eq <= 0) continue;
      string k = StringSubstr(line, 0, eq);
      string v = StringSubstr(line, eq + 1);
      if(k == "ts_utc")             s.ts_utc        = (long)StringToInteger(v);
      else if(k == "bar_time")      s.bar_time      = (long)StringToInteger(v);
      else if(k == "action")        s.action        = v;
      else if(k == "risk_pct")      s.risk_pct      = StringToDouble(v);
      else if(k == "risk_tier")     s.risk_tier     = v;
      else if(k == "sl")            s.sl            = StringToDouble(v);
      else if(k == "tp")            s.tp            = StringToDouble(v);
      else if(k == "rr")            s.rr            = StringToDouble(v);
      else if(k == "prob_buy")      s.prob_buy      = StringToDouble(v);
      else if(k == "prob_sell")     s.prob_sell     = StringToDouble(v);
      else if(k == "prob_hold")     s.prob_hold     = StringToDouble(v);
      else if(k == "top_shap")      s.top_shap      = v;
      else if(k == "news_blackout") s.news_blackout = (StringToInteger(v) != 0);
      else if(k == "news_reason")   s.news_reason   = v;
      else if(k == "engine")        s.engine        = v;
      else if(k == "reason_th")     s.reason_th     = v;
   }
   FileClose(fh);

   long age = (long)TimeGMT() - s.ts_utc;
   if(s.ts_utc > 0 && age >= -30 && age <= InpMaxSignalAgeSec)
   {
      s.fresh = true;
      g_aiSig = s;
   }
}

//+------------------------------------------------------------------+
//| 5. Lot Sizing, Order Execution, BE (+1.0R) & ATR Trail (+1.2R)   |
//+------------------------------------------------------------------+
double ComputeCappedLot(double slDist, double reqRiskPct, double &outActualRiskPct, bool &outRejected)
{
   outActualRiskPct = 0.0;
   outRejected      = false;
   double safeRisk  = MathMin(reqRiskPct, InpMaxRiskCapPct);
   if(slDist <= 0.0 || safeRisk <= 0.0) { outRejected = true; return 0.0; }

   double equity   = AccountInfoDouble(ACCOUNT_EQUITY);
   double tickSize = SymbolInfoDouble(_Symbol, SYMBOL_TRADE_TICK_SIZE);
   double tickVal  = SymbolInfoDouble(_Symbol, SYMBOL_TRADE_TICK_VALUE);
   double minLot   = SymbolInfoDouble(_Symbol, SYMBOL_VOLUME_MIN);
   double maxLot   = MathMin(SymbolInfoDouble(_Symbol, SYMBOL_VOLUME_MAX), InpMaxLotSize);
   double lotStep  = SymbolInfoDouble(_Symbol, SYMBOL_VOLUME_STEP);
   if(equity <= 0.0 || tickSize <= 0.0 || tickVal <= 0.0 || lotStep <= 0.0) { outRejected = true; return 0.0; }

   double riskMoney  = equity * (safeRisk / 100.0);
   double lossPerLot = (slDist / tickSize) * tickVal;
   if(lossPerLot <= 0.0) { outRejected = true; return 0.0; }

   double lot = MathFloor((riskMoney / lossPerLot) / lotStep) * lotStep;
   if(lot < minLot) lot = minLot;
   if(lot > maxLot) lot = maxLot;
   lot = NormalizeDouble(lot, 2);

   outActualRiskPct = (lot * lossPerLot / equity) * 100.0;
   if(outActualRiskPct > InpMaxRiskCapPct * 1.05 ||
      (InpMaxRiskOvershootMult > 0.0 && outActualRiskPct > safeRisk * InpMaxRiskOvershootMult))
   {
      outRejected = true;
      return 0.0;
   }
   return lot;
}

bool CloseOurPosition(ulong tk, const string reason)
{
   if(!PositionSelectByTicket(tk)) return true;
   double pnl = PositionGetDouble(POSITION_PROFIT);
   double openPx = PositionGetDouble(POSITION_PRICE_OPEN);
   double curPx  = PositionGetDouble(POSITION_PRICE_CURRENT);
   int dir = (PositionGetInteger(POSITION_TYPE) == POSITION_TYPE_BUY) ? 1 : -1;
   double rVal = (g_posInitSlDist > 0.0) ? (((dir > 0) ? (curPx - openPx) : (openPx - curPx)) / g_posInitSlDist) : 0.0;

   for(int attempt = 1; attempt <= 2; attempt++)
   {
      if(!PositionSelectByTicket(tk)) return true;
      if(g_trade.PositionClose(tk))
      {
         g_lastExitBarTime = iTime(_Symbol, PERIOD_M15, 0);
         g_posTicket = 0; g_posInitSlDist = 0.0; g_posPeakFav = 0.0; g_posBeLocked = false;
         string msg = StringFormat("ปิดไม้ [%s #%I64u] %s | PnL: %+.2f (%+.2fR)", _Symbol, tk, reason, pnl, rVal);
         if(InpLogEvents) Print(msg);
         NotifyMobile(msg);
         UpdateBreakersState();
         return true;
      }
      if(!g_isTester) Sleep(150);
   }
   return false;
}

void ManageBreakevenAndTrailing(ulong tk)
{
   if(!PositionSelectByTicket(tk)) return;
   int dir       = (PositionGetInteger(POSITION_TYPE) == POSITION_TYPE_BUY) ? 1 : -1;
   double openPx = PositionGetDouble(POSITION_PRICE_OPEN);
   double curSl  = PositionGetDouble(POSITION_SL);
   double curTp  = PositionGetDouble(POSITION_TP);
   double bid    = SymbolInfoDouble(_Symbol, SYMBOL_BID);
   double ask    = SymbolInfoDouble(_Symbol, SYMBOL_ASK);
   int digits    = (int)SymbolInfoInteger(_Symbol, SYMBOL_DIGITS);
   double pt     = SymbolInfoDouble(_Symbol, SYMBOL_POINT);
   double minStp = GetMinStopDist();

   if(g_posTicket != tk || g_posInitSlDist <= 0.0)
   {
      g_posTicket = tk;
      g_posInitSlDist = (curSl > 0.0) ? MathAbs(openPx - curSl) : MathMax(g_lastM15Atr * 1.5, pt * 100.0);
      g_posPeakFav = 0.0;
      g_posBeLocked = false;
   }

   double fav = (dir > 0) ? (bid - openPx) : (openPx - ask);
   if(fav > g_posPeakFav) g_posPeakFav = fav;
   double rPeak = (g_posInitSlDist > 0.0) ? (g_posPeakFav / g_posInitSlDist) : 0.0;

   double targetSl = curSl;
   bool triggerBeMsg = false;

   // Layer 3A: Breakeven Lock at +1.0R
   if(!g_posBeLocked && rPeak >= InpBreakevenTriggerR)
   {
      double bePx = (dir > 0) ? (openPx + InpBreakevenBufferR * g_posInitSlDist)
                              : (openPx - InpBreakevenBufferR * g_posInitSlDist);
      if((dir > 0 && bePx > targetSl && bePx < bid - minStp) ||
         (dir < 0 && (targetSl <= 0.0 || bePx < targetSl) && bePx > ask + minStp))
      {
         targetSl = bePx;
         triggerBeMsg = true;
      }
   }

   // Layer 3B: ATR Trailing Stop at +1.2R (1.2x M15 ATR14)
   double m15Atr = g_lastM15Atr;
   if(m15Atr <= 0.0) ReadBuf(g_hM15Atr14, 1, m15Atr);
   if(rPeak >= InpTrailTriggerR && m15Atr > 0.0)
   {
      double trPx = (dir > 0) ? (bid - InpTrailM15AtrMult * m15Atr)
                              : (ask + InpTrailM15AtrMult * m15Atr);
      if((dir > 0 && trPx > targetSl && trPx < bid - minStp) ||
         (dir < 0 && (targetSl <= 0.0 || trPx < targetSl) && trPx > ask + minStp))
      {
         targetSl = trPx;
      }
   }

   double normSl = NormalizeDouble(targetSl, digits);
   bool improved = (dir > 0) ? (normSl > curSl + pt) : (curSl <= 0.0 || normSl < curSl - pt);
   if(improved && g_trade.PositionModify(tk, normSl, curTp))
   {
      if(triggerBeMsg)
      {
         g_posBeLocked = true;
         string msg = StringFormat("ล็อกกันทุน +1.0R [%s #%I64u] SL -> %.2f", _Symbol, tk, normSl);
         if(InpLogEvents) Print(msg);
         NotifyMobile(msg);
      }
   }
}

bool ExecuteHardGuardedOrder(int dir, double slPx, double tpPx, double reqRiskPct, const string tierLbl)
{
   if(!IsDemoAccountEnforced()) return false;
   ulong exist = 0;
   if(HasOurPosition(exist)) return false;

   double bid = SymbolInfoDouble(_Symbol, SYMBOL_BID);
   double ask = SymbolInfoDouble(_Symbol, SYMBOL_ASK);
   double spread = MathMax(0.0, ask - bid);
   double m15Atr = g_lastM15Atr;
   if(m15Atr <= 0.0) ReadBuf(g_hM15Atr14, 1, m15Atr);
   if(m15Atr <= 0.0) return false;

   // Hard Spread / ATR > 0.15 Gate
   if((spread / m15Atr) > InpMaxSpreadAtrRatio)
   {
      g_hudAiAction = "SKIP";
      g_hudAiReason = StringFormat("สเปรดถ่าง (Sp/ATR=%.2f > %.2f)", spread / m15Atr, InpMaxSpreadAtrRatio);
      return false;
   }

   double entryPx = (dir > 0) ? ask : bid;
   double slDist  = (dir > 0) ? (entryPx - slPx) : (slPx - entryPx);
   double tpDist  = (dir > 0) ? (tpPx - entryPx) : (entryPx - tpPx);
   double minStp  = GetMinStopDist();

   if(slDist <= minStp || tpDist <= minStp) return false;
   // Mandatory R:R >= 1.50
   if((tpDist / slDist) < InpMinRR - 0.01)
   {
      tpDist = slDist * MathMax(InpMinRR, InpDefaultRR);
      tpPx   = (dir > 0) ? (entryPx + tpDist) : (entryPx - tpDist);
   }

   double actualRisk = 0.0;
   bool rejected = false;
   double lot = ComputeCappedLot(slDist, reqRiskPct, actualRisk, rejected);
   if(rejected || lot <= 0.0)
   {
      g_hudAiAction = "SKIP";
      g_hudAiReason = StringFormat("Lot เกิน Risk Cap (%.2f%%)", actualRisk);
      return false;
   }

   int digits = (int)SymbolInfoInteger(_Symbol, SYMBOL_DIGITS);
   double nSl = NormalizeDouble(slPx, digits);
   double nTp = NormalizeDouble(tpPx, digits);
   string cmt = StringFormat("AQ_SMCAI_%s_%s", (dir > 0 ? "BUY" : "SELL"), tierLbl);

   for(int attempt = 1; attempt <= 2; attempt++)
   {
      if(HasOurPosition(exist)) return true; // Zero double-entry
      bool ok = (dir > 0) ? g_trade.Buy(lot, _Symbol, 0.0, nSl, nTp, cmt)
                          : g_trade.Sell(lot, _Symbol, 0.0, nSl, nTp, cmt);
      if(ok && HasOurPosition(exist))
      {
         g_posTicket     = exist;
         g_posInitSlDist = slDist;
         g_posPeakFav    = 0.0;
         g_posBeLocked   = false;
         g_posRiskPct    = actualRisk;
         g_posTierLabel  = tierLbl;
         string msg = StringFormat("เปิดไม้ %s [%s #%I64u] %.2f lot @%.2f SL=%.2f TP=%.2f (R:R 1:%.2f | Risk %.2f%% %s)",
                                   (dir > 0 ? "BUY" : "SELL"), _Symbol, exist, lot, entryPx, nSl, nTp,
                                   tpDist / slDist, actualRisk, tierLbl);
         if(InpLogEvents) Print(msg);
         NotifyMobile(msg);
         return true;
      }
      if(!g_isTester) Sleep(150);
   }
   return false;
}

//+------------------------------------------------------------------+
//| 6. Visual SMC Zones (OB / FVG / BOS) & Dark Thai HUD Panel       |
//+------------------------------------------------------------------+
void DrawSmcZonesOnChart()
{
   if(!InpDrawSmcZones || (g_isTester && !g_isVisual)) return;
   datetime nowT = iTime(_Symbol, PERIOD_M15, 0) + 900 * 12;

   // Order Block Zone
   string obBox = ZONE_PREFIX + "OB_BOX";
   string obLbl = ZONE_PREFIX + "OB_TXT";
   if(g_obDir != 0 && g_obTime > 0 && g_obHigh > g_obLow)
   {
      color col = (g_obDir > 0) ? C'16,185,129' : C'239,68,68';
      ObjectDelete(0, obBox);
      ObjectCreate(0, obBox, OBJ_RECTANGLE, 0, g_obTime, g_obHigh, nowT, g_obLow);
      ObjectSetInteger(0, obBox, OBJPROP_COLOR, col);
      ObjectSetInteger(0, obBox, OBJPROP_FILL, true);
      ObjectSetInteger(0, obBox, OBJPROP_BACK, true);
      ObjectSetInteger(0, obBox, OBJPROP_WIDTH, 1);

      ObjectDelete(0, obLbl);
      ObjectCreate(0, obLbl, OBJ_TEXT, 0, g_obTime, g_obHigh);
      ObjectSetString(0, obLbl, OBJPROP_TEXT, (g_obDir > 0 ? "BULL OB" : "BEAR OB") + (g_obConfirm ? " [CONFIRM]" : (g_obRetest ? " [RETEST]" : "")));
      ObjectSetInteger(0, obLbl, OBJPROP_COLOR, col);
      ObjectSetInteger(0, obLbl, OBJPROP_FONTSIZE, 8);
   }
   else { ObjectDelete(0, obBox); ObjectDelete(0, obLbl); }

   // Live FVG Zone
   string fvgBox = ZONE_PREFIX + "FVG_BOX";
   string fvgLbl = ZONE_PREFIX + "FVG_TXT";
   if(g_fvgDir != 0 && g_fvgTime > 0 && g_fvgHigh > g_fvgLow)
   {
      color col = (g_fvgDir > 0) ? C'56,189,248' : C'245,158,11';
      ObjectDelete(0, fvgBox);
      ObjectCreate(0, fvgBox, OBJ_RECTANGLE, 0, g_fvgTime, g_fvgHigh, nowT, g_fvgLow);
      ObjectSetInteger(0, fvgBox, OBJPROP_COLOR, col);
      ObjectSetInteger(0, fvgBox, OBJPROP_FILL, true);
      ObjectSetInteger(0, fvgBox, OBJPROP_BACK, true);
      ObjectSetInteger(0, fvgBox, OBJPROP_STYLE, STYLE_DOT);

      ObjectDelete(0, fvgLbl);
      ObjectCreate(0, fvgLbl, OBJ_TEXT, 0, g_fvgTime, g_fvgHigh);
      ObjectSetString(0, fvgLbl, OBJPROP_TEXT, (g_fvgDir > 0 ? "LIVE BULL FVG" : "LIVE BEAR FVG"));
      ObjectSetInteger(0, fvgLbl, OBJPROP_COLOR, col);
      ObjectSetInteger(0, fvgLbl, OBJPROP_FONTSIZE, 8);
   }
   else { ObjectDelete(0, fvgBox); ObjectDelete(0, fvgLbl); }

   // BOS Line
   string bosLine = ZONE_PREFIX + "BOS_LINE";
   string bosLbl  = ZONE_PREFIX + "BOS_TXT";
   if(g_bosDir != 0 && g_bosTime > 0 && g_bosLevel > 0.0)
   {
      color col = (g_bosDir > 0) ? C'34,197,94' : C'248,113,113';
      ObjectDelete(0, bosLine);
      ObjectCreate(0, bosLine, OBJ_TREND, 0, g_bosTime - 900 * 8, g_bosLevel, g_bosTime + 900 * 4, g_bosLevel);
      ObjectSetInteger(0, bosLine, OBJPROP_COLOR, col);
      ObjectSetInteger(0, bosLine, OBJPROP_STYLE, STYLE_DASH);
      ObjectSetInteger(0, bosLine, OBJPROP_RAY_RIGHT, false);

      ObjectDelete(0, bosLbl);
      ObjectCreate(0, bosLbl, OBJ_TEXT, 0, g_bosTime, g_bosLevel);
      ObjectSetString(0, bosLbl, OBJPROP_TEXT, (g_bosDir > 0 ? "BOS UP" : "BOS DN"));
      ObjectSetInteger(0, bosLbl, OBJPROP_COLOR, col);
      ObjectSetInteger(0, bosLbl, OBJPROP_FONTSIZE, 8);
   }
   else { ObjectDelete(0, bosLine); ObjectDelete(0, bosLbl); }
}

void SetHudRow(int idx, const string text, color col, int fontSize = 9, bool bold = false)
{
   string name = HUD_PREFIX + "L" + IntegerToString(idx);
   if(ObjectFind(0, name) < 0)
   {
      ObjectCreate(0, name, OBJ_LABEL, 0, 0, 0);
      ObjectSetInteger(0, name, OBJPROP_CORNER, CORNER_LEFT_UPPER);
      ObjectSetInteger(0, name, OBJPROP_XDISTANCE, 22);
      ObjectSetInteger(0, name, OBJPROP_SELECTABLE, false);
      ObjectSetInteger(0, name, OBJPROP_HIDDEN, true);
   }
   ObjectSetInteger(0, name, OBJPROP_YDISTANCE, 28 + idx * 19);
   ObjectSetString(0, name, OBJPROP_FONT, bold ? "Tahoma Bold" : "Tahoma");
   ObjectSetInteger(0, name, OBJPROP_FONTSIZE, fontSize);
   ObjectSetInteger(0, name, OBJPROP_COLOR, col);
   ObjectSetString(0, name, OBJPROP_TEXT, text);
}

void RenderDarkThaiHud()
{
   if(!InpShowDarkHud || (g_isTester && !g_isVisual)) return;

   string bg = HUD_PREFIX + "BG";
   if(ObjectFind(0, bg) < 0)
   {
      ObjectCreate(0, bg, OBJ_RECTANGLE_LABEL, 0, 0, 0);
      ObjectSetInteger(0, bg, OBJPROP_CORNER, CORNER_LEFT_UPPER);
      ObjectSetInteger(0, bg, OBJPROP_XDISTANCE, 12);
      ObjectSetInteger(0, bg, OBJPROP_YDISTANCE, 18);
      ObjectSetInteger(0, bg, OBJPROP_XSIZE, 470);
      ObjectSetInteger(0, bg, OBJPROP_YSIZE, 206);
      ObjectSetInteger(0, bg, OBJPROP_BGCOLOR, C'15,23,42');
      ObjectSetInteger(0, bg, OBJPROP_BORDER_TYPE, BORDER_FLAT);
      ObjectSetInteger(0, bg, OBJPROP_BORDER_COLOR, C'51,65,85');
      ObjectSetInteger(0, bg, OBJPROP_SELECTABLE, false);
      ObjectSetInteger(0, bg, OBJPROP_HIDDEN, true);
   }

   double bid = SymbolInfoDouble(_Symbol, SYMBOL_BID);
   double ask = SymbolInfoDouble(_Symbol, SYMBOL_ASK);
   double sp  = MathMax(0.0, ask - bid);
   double spRatio = (g_lastM15Atr > 0.0) ? (sp / g_lastM15Atr) : 0.0;
   double eq  = AccountInfoDouble(ACCOUNT_EQUITY);
   double dayPct = (g_dayStartEquity > 0.0) ? ((eq - g_dayStartEquity) / g_dayStartEquity * 100.0) : 0.0;
   bool inCd = (TimeCurrent() < g_cooldownUntil);

   string smcStr = StringFormat("SMC(M15): BOS=%s | OB=%s%s | FVG=%s",
                                (g_bosDir > 0 ? "UP" : (g_bosDir < 0 ? "DN" : "-")),
                                (g_obDir  > 0 ? "BULL" : (g_obDir < 0 ? "BEAR" : "-")),
                                (g_obConfirm ? "(CFM)" : (g_obRetest ? "(RET)" : "")),
                                (g_fvgDir > 0 ? "BULL" : (g_fvgDir < 0 ? "BEAR" : "-")));

   string mlStr = g_aiSig.fresh
                  ? StringFormat("ML(%s): BUY %.0f%% | SELL %.0f%% | %s",
                                 g_aiSig.engine, g_aiSig.prob_buy * 100.0, g_aiSig.prob_sell * 100.0,
                                 StringSubstr(g_aiSig.top_shap, 0, 34))
                  : "ML Brain: ออฟไลน์ (โหมด Native Closed-Bar SMC)";

   string brkStr = StringFormat("เกราะ 5 ชั้น: วันนี้ %+.2f%% (ลิมิต -%.1f%%) | แพ้ติด %d/%d%s",
                                dayPct, InpDailyLossLimitPct, g_consecLosses, InpConsecLossLimit,
                                (g_dailyHalted ? " [HALT]" : (inCd ? " [COOLDOWN]" : " [OK]")));

   ulong tk = 0;
   string posStr = "ออเดอร์: ว่าง (0/1 ไม้) | BE +1.0R / Trail +1.2R (1.2x M15 ATR)";
   color  posCol = C'148,163,184';
   if(HasOurPosition(tk) && PositionSelectByTicket(tk))
   {
      int dir = (PositionGetInteger(POSITION_TYPE) == POSITION_TYPE_BUY) ? 1 : -1;
      double pnl = PositionGetDouble(POSITION_PROFIT);
      double rNow = (g_posInitSlDist > 0.0)
                    ? (((dir > 0) ? (PositionGetDouble(POSITION_PRICE_CURRENT) - PositionGetDouble(POSITION_PRICE_OPEN))
                                  : (PositionGetDouble(POSITION_PRICE_OPEN) - PositionGetDouble(POSITION_PRICE_CURRENT))) / g_posInitSlDist)
                    : 0.0;
      posStr = StringFormat("ถือไม้ %s [%s %.2f%%] %.2f lot | PnL: %+.2f (%+.2fR) %s",
                            (dir > 0 ? "BUY" : "SELL"), g_posTierLabel, g_posRiskPct,
                            PositionGetDouble(POSITION_VOLUME), pnl, rNow,
                            (g_posBeLocked ? "[BE LOCKED]" : ""));
      posCol = (pnl >= 0.0) ? C'74,222,128' : C'248,113,113';
   }

   SetHudRow(0, StringFormat("AuraQuant %s | %s | %s", AQ_SMC_VERSION, _Symbol, (InpHardDemoLock ? "HARD DEMO LOCK" : "UNLOCKED")), C'56,189,248', 9, true);
   SetHudRow(1, StringFormat("Spot: %.2f | Spread/ATR: %.3f (Max %.2f) | %s", bid, spRatio, InpMaxSpreadAtrRatio, g_hudBiasText), C'226,232,240', 8);
   SetHudRow(2, smcStr, C'167,243,208', 8);
   SetHudRow(3, mlStr, C'196,181,253', 8);
   SetHudRow(4, "ข่าว: " + g_newsReasonNow, (g_newsBlockedNow ? C'251,146,60' : C'134,239,172'), 8);
   SetHudRow(5, brkStr, ((g_dailyHalted || inCd) ? C'248,113,113' : C'203,213,225'), 8);
   SetHudRow(6, StringFormat("AI ตัดสินใจ [%s]: %s", g_hudAiAction, StringSubstr(g_hudAiReason, 0, 56)), C'250,204,21', 8, true);
   SetHudRow(7, posStr, posCol, 8);
}

void ClearVisualObjects()
{
   int total = ObjectsTotal(0, 0, -1);
   for(int i = total - 1; i >= 0; i--)
   {
      string nm = ObjectName(0, i, 0, -1);
      if(StringFind(nm, HUD_PREFIX) == 0 || StringFind(nm, ZONE_PREFIX) == 0)
         ObjectDelete(0, nm);
   }
}

//+------------------------------------------------------------------+
//| Expert Lifecycle                                                 |
//+------------------------------------------------------------------+
int OnInit()
{
   g_isTester = (bool)MQLInfoInteger(MQL_TESTER);
   g_isVisual = (bool)MQLInfoInteger(MQL_VISUAL_MODE);

   // Layer 5: HARD DEMO LOCK (100% separated from Real/Live accounts!)
   if(!IsDemoAccountEnforced())
   {
      string msg = "HARD DEMO LOCK: บล็อกการทำงานบนบัญชีจริง 100%! กรุณาสลับไปใช้บัญชี Demo เท่านั้น";
      Alert(msg);
      NotifyMobile(msg);
      return INIT_PARAMETERS_INCORRECT;
   }

   g_trade.SetExpertMagicNumber(InpMagicNumber);
   g_trade.SetDeviationInPoints(50);

   g_hM5Ema20  = iMA(_Symbol, PERIOD_M5,  20, 0, MODE_EMA, PRICE_CLOSE);
   g_hM5Ema50  = iMA(_Symbol, PERIOD_M5,  50, 0, MODE_EMA, PRICE_CLOSE);
   g_hM15Ema20 = iMA(_Symbol, PERIOD_M15, 20, 0, MODE_EMA, PRICE_CLOSE);
   g_hM15Ema50 = iMA(_Symbol, PERIOD_M15, 50, 0, MODE_EMA, PRICE_CLOSE);
   g_hM15Atr14 = iATR(_Symbol, PERIOD_M15, 14);
   g_hH1Ema20  = iMA(_Symbol, PERIOD_H1,  20, 0, MODE_EMA, PRICE_CLOSE);
   g_hH1Ema50  = iMA(_Symbol, PERIOD_H1,  50, 0, MODE_EMA, PRICE_CLOSE);
   g_hD1Ema10  = iMA(_Symbol, PERIOD_D1,  10, 0, MODE_EMA, PRICE_CLOSE);
   g_hD1Ema20  = iMA(_Symbol, PERIOD_D1,  20, 0, MODE_EMA, PRICE_CLOSE);

   if(g_hM5Ema20 == INVALID_HANDLE || g_hM5Ema50 == INVALID_HANDLE ||
      g_hM15Ema20 == INVALID_HANDLE || g_hM15Ema50 == INVALID_HANDLE ||
      g_hM15Atr14 == INVALID_HANDLE || g_hH1Ema20 == INVALID_HANDLE ||
      g_hH1Ema50 == INVALID_HANDLE || g_hD1Ema10 == INVALID_HANDLE ||
      g_hD1Ema20 == INVALID_HANDLE)
   {
      Print("SMC-AI INIT ERROR: Indicator handle failed.");
      return INIT_FAILED;
   }

   UpdateBreakersState();
   ComputeClosedBarSmcM15();
   ReadAiBridgeSignal();
   DrawSmcZonesOnChart();
   RenderDarkThaiHud();
   g_lastM15BarTime = iTime(_Symbol, PERIOD_M15, 0);

   if(!g_isTester) EventSetTimer(15);
   return INIT_SUCCEEDED;
}

void OnDeinit(const int reason)
{
   if(!g_isTester) EventKillTimer();
   if(g_hM5Ema20  != INVALID_HANDLE) IndicatorRelease(g_hM5Ema20);
   if(g_hM5Ema50  != INVALID_HANDLE) IndicatorRelease(g_hM5Ema50);
   if(g_hM15Ema20 != INVALID_HANDLE) IndicatorRelease(g_hM15Ema20);
   if(g_hM15Ema50 != INVALID_HANDLE) IndicatorRelease(g_hM15Ema50);
   if(g_hM15Atr14 != INVALID_HANDLE) IndicatorRelease(g_hM15Atr14);
   if(g_hH1Ema20  != INVALID_HANDLE) IndicatorRelease(g_hH1Ema20);
   if(g_hH1Ema50  != INVALID_HANDLE) IndicatorRelease(g_hH1Ema50);
   if(g_hD1Ema10  != INVALID_HANDLE) IndicatorRelease(g_hD1Ema10);
   if(g_hD1Ema20  != INVALID_HANDLE) IndicatorRelease(g_hD1Ema20);
   ClearVisualObjects();
}

void OnTimer()
{
   if(g_isTester) return;
   ReadAiBridgeSignal();
   UpdateBreakersState();
   g_newsBlockedNow = CheckHardNewsBlackout(g_newsReasonNow);
   RenderDarkThaiHud();
}

void OnTick()
{
   if(!IsDemoAccountEnforced()) return;

   ulong tk = 0;
   bool hasPos = HasOurPosition(tk);

   // Detect external SL/TP hit & push notification with realized PnL
   if(!hasPos && g_posTicket != 0)
   {
      ulong closedTk = g_posTicket;
      g_posTicket = 0; g_posInitSlDist = 0.0; g_posPeakFav = 0.0; g_posBeLocked = false;
      g_lastExitBarTime = iTime(_Symbol, PERIOD_M15, 0);
      UpdateBreakersState();
      NotifyMobile(StringFormat("ปิดไม้อัตโนมัติ (SL/TP) [%s #%I64u] | Equity: %.2f | แพ้ติด: %d",
                                _Symbol, closedTk, AccountInfoDouble(ACCOUNT_EQUITY), g_consecLosses));
   }

   // Always manage BE (+1.0R) & ATR Trail (+1.2R) live on every tick
   if(hasPos)
   {
      ManageBreakevenAndTrailing(tk);
      // Check Autonomous AI CLOSE command for open position
      if(g_aiSig.fresh && g_aiSig.action == "CLOSE")
      {
         g_hudAiAction = "CLOSE";
         g_hudAiReason = g_aiSig.reason_th;
         CloseOurPosition(tk, "AI_AUTONOMOUS_CLOSE: " + g_aiSig.reason_th);
         RenderDarkThaiHud();
         return;
      }
   }

   // Closed-bar M15 evaluation gate (100% Non-Repainting!)
   datetime curBarT = iTime(_Symbol, PERIOD_M15, 0);
   if(curBarT == 0 || curBarT == g_lastM15BarTime) return;
   g_lastM15BarTime = curBarT;

   ComputeClosedBarSmcM15();
   ReadAiBridgeSignal();
   UpdateBreakersState();
   g_newsBlockedNow = CheckHardNewsBlackout(g_newsReasonNow);

   // Update MTF Bias (D1 / H1 / M15 / M5) on strictly closed bars (shift=1)
   double m5e20=0, m5e50=0, m15e20=0, m15e50=0, h1e20=0, h1e50=0, d1e10=0, d1e20=0;
   ReadBuf(g_hM5Ema20,  1, m5e20);  ReadBuf(g_hM5Ema50,  1, m5e50);
   ReadBuf(g_hM15Ema20, 1, m15e20); ReadBuf(g_hM15Ema50, 1, m15e50);
   ReadBuf(g_hH1Ema20,  1, h1e20);  ReadBuf(g_hH1Ema50,  1, h1e50);
   ReadBuf(g_hD1Ema10,  1, d1e10);  ReadBuf(g_hD1Ema20,  1, d1e20);

   int bD1  = (d1e10 > d1e20) ? 1 : -1;
   int bH1  = (h1e20 > h1e50) ? 1 : -1;
   int bM15 = (m15e20 > m15e50) ? 1 : -1;
   int bM5  = (m5e20 > m5e50) ? 1 : -1;
   g_hudBiasText = StringFormat("D1:%s H1:%s M15:%s M5:%s",
                                (bD1 > 0 ? "UP" : "DN"), (bH1 > 0 ? "UP" : "DN"),
                                (bM15 > 0 ? "UP" : "DN"), (bM5 > 0 ? "UP" : "DN"));

   DrawSmcZonesOnChart();

   if(hasPos)
   {
      g_hudAiAction = g_aiSig.fresh ? g_aiSig.action : "HOLD";
      g_hudAiReason = g_aiSig.fresh ? g_aiSig.reason_th : "ถือตามแผน BE +1.0R / ATR Trail +1.2R";
      RenderDarkThaiHud();
      return;
   }

   if(g_lastExitBarTime == curBarT) { RenderDarkThaiHud(); return; }

   // Hard News & Breaker Checks (AI CANNOT OVERRIDE!)
   if(g_newsBlockedNow)
   {
      g_hudAiAction = "SKIP";
      g_hudAiReason = "หยุดเทรดช่วงข่าว: " + g_newsReasonNow;
      if(!g_newsAlertSent) { g_newsAlertSent = true; NotifyMobile("NEWS BLACKOUT [" + _Symbol + "]: " + g_newsReasonNow); }
      RenderDarkThaiHud();
      return;
   }
   g_newsAlertSent = false;

   if(g_dailyHalted)
   {
      g_hudAiAction = "HALT";
      g_hudAiReason = StringFormat("ชนเบรกเกอร์รายวัน -%.1f%% พักถึงวันใหม่", InpDailyLossLimitPct);
      RenderDarkThaiHud();
      return;
   }
   if(TimeCurrent() < g_cooldownUntil)
   {
      g_hudAiAction = "COOLDOWN";
      g_hudAiReason = StringFormat("พักเครื่องหลังแพ้ติด %d ไม้ (%d นาที)", g_consecLosses, InpCooldownMinutes);
      RenderDarkThaiHud();
      return;
   }

   // Decision Layer: 1) Fresh Python Calibrated ML + TreeSHAP + Gemini Bridge | 2) Native Closed-Bar SMC Fallback
   if(g_aiSig.fresh)
   {
      g_hudAiAction = g_aiSig.action;
      g_hudAiReason = g_aiSig.reason_th;
      if(g_aiSig.action == "BUY" || g_aiSig.action == "SELL")
      {
         int dir = (g_aiSig.action == "BUY") ? 1 : -1;
         ExecuteHardGuardedOrder(dir, g_aiSig.sl, g_aiSig.tp, g_aiSig.risk_pct, g_aiSig.risk_tier);
      }
   }
   else if(InpAllowNativeSmcFallback)
   {
      int dir = 0;
      double riskPct = InpRiskProbePct;
      string tierLbl = "PROBE_025";

      if(bH1 > 0 && g_bosDir > 0 && ((g_obDir > 0 && g_obConfirm) || (g_fvgDir > 0 && g_fvgInZone && bM5 > 0)))
         dir = 1;
      else if(bH1 < 0 && g_bosDir < 0 && ((g_obDir < 0 && g_obConfirm) || (g_fvgDir < 0 && g_fvgInZone && bM5 < 0)))
         dir = -1;

      if(dir != 0 && g_lastM15Atr > 0.0)
      {
         if(bD1 == dir && g_obConfirm && g_fvgDir == dir) { riskPct = InpRiskHighPct; tierLbl = "HIGH_100"; }
         else if(bD1 == dir || g_obConfirm)               { riskPct = InpRiskNormalPct; tierLbl = "NORMAL_050"; }

         double px = (dir > 0) ? SymbolInfoDouble(_Symbol, SYMBOL_ASK) : SymbolInfoDouble(_Symbol, SYMBOL_BID);
         double rawSl = (dir > 0)
                        ? ((g_obDir == 1 && g_obLow > 0 && g_obLow < px) ? (g_obLow - 0.25 * g_lastM15Atr) : (px - 1.5 * g_lastM15Atr))
                        : ((g_obDir == -1 && g_obHigh > px) ? (g_obHigh + 0.25 * g_lastM15Atr) : (px + 1.5 * g_lastM15Atr));
         double slDist = MathMax(1.2 * g_lastM15Atr, MathMin(MathAbs(px - rawSl), 2.5 * g_lastM15Atr));
         double slPx = (dir > 0) ? (px - slDist) : (px + slDist);
         double tpPx = (dir > 0) ? (px + InpDefaultRR * slDist) : (px - InpDefaultRR * slDist);

         g_hudAiAction = (dir > 0 ? "BUY" : "SELL");
         g_hudAiReason = StringFormat("Native SMC %s (%s) | BOS+OB/FVG ตรงเทรนด์ H1", g_hudAiAction, tierLbl);
         ExecuteHardGuardedOrder(dir, slPx, tpPx, riskPct, tierLbl);
      }
      else
      {
         g_hudAiAction = "SKIP";
         g_hudAiReason = "รอ SMC (BOS + OB Retest/Confirm หรือ Live FVG) ตรงเทรนด์ H1";
      }
   }
   else
   {
      g_hudAiAction = "WAIT";
      g_hudAiReason = "รอสัญญาณสดจาก Python Calibrated ML Brain...";
   }

   RenderDarkThaiHud();
}
//+------------------------------------------------------------------+
