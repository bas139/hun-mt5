//+------------------------------------------------------------------+
//|                                AuraQuant_GoldDobby_Scalper.mq5   |
//|  Dual-Mode Gold (XAUUSD / XAUUSDm) EA for MT5 Demo Testing       |
//|  v1.10: Supports BOTH M15 & High-Frequency M5 (ATR-Adaptive +    |
//|         Macro EMA600 H1 Guard + Pure Chandelier Trail Burst)     |
//|  Mode 1: Relick/Dobby RSI Martingale Grid + 2-Level Exit         |
//|          ("L1 Runner + Trail / L2+ Quick Recovery Close")        |
//|  Mode 2: IG-Reel Style Multi-Order Scalp Burst (N x micro-lots)  |
//|          Donchian Breakout + Chandelier Trail + Hard Basket SL   |
//|  Guardrails: Demo-First Lock, 1-2 SL/Day Breaker, No-Monday,     |
//|              MT5 Native USD High-Impact News Pause, Spread Cap,  |
//|              Duplicate-Instance Lock, Retry Close-All            |
//+------------------------------------------------------------------+
#property copyright "AuraQuant MT5"
#property version   "1.10"
#property strict

#include <Trade\Trade.mqh>

#define AQ_DOBBY_VERSION "GoldDobby_1.10"

enum ENUM_BOT_MODE
{
   MODE_RELICK_RSI_GRID = 0, // Mode 1: Relick RSI Martingale Grid (M15 / M5 Adaptive)
   MODE_IG_SCALP_BURST  = 1  // Mode 2: IG-Reel Multi-Order Scalp Burst (Stacked Orders)
};

//--- 1. Mode, Safety & Core Identity
input group "=== 1. Mode & Demo-First Safety ==="
input ENUM_BOT_MODE InpBotMode          = MODE_RELICK_RSI_GRID; // Strategy Mode
input bool          InpAllowLiveAccount = false;  // SAFETY: false = BLOCKS Live account (Demo & Tester OK)
input long          InpMagicNumber      = 202699; // Magic Number (unique per chart)
input int           InpMaxSpreadPoints  = 400;    // Max Spread in points (400 pts = $0.40 on 3-digit XAUUSDm)
input int           InpSlippagePoints   = 50;     // Max execution slippage in points

//--- 2. Mode 1: Relick/Dobby RSI Martingale Grid
input group "=== 2. Mode 1: Relick RSI Martingale Grid ==="
input int           InpRsiPeriod        = 14;     // RSI Period (M15=14 | M5 High-Freq=10)
input double        InpRsiBuyLevel      = 38.0;   // RSI Oversold BUY trigger (38 w/ EMA | 30 pure Relick)
input double        InpRsiSellLevel     = 62.0;   // RSI Overbought SELL trigger (62 w/ EMA | 70 pure Relick)
input bool          InpUseRsiHook       = true;   // Wait for RSI crossback hook (avoids falling knives)
input int           InpTrendEmaPeriod   = 200;    // Trend EMA Filter (200 = validated | 0 = off)
input int           InpMacroEmaPeriod   = 0;      // Macro HTF EMA Guard (M5=600 ~H1 EMA50 | M15=0 off)
input double        InpMaxAtrPrice      = 11.0;   // Fixed Max ATR($) cap (used when InpMaxAtrPercent=0)
input double        InpMaxAtrPercent    = 0.0;    // Regime-invariant Max ATR (% of price, e.g. 0.22 for M5; 0=off)
input double        InpBaseLot          = 0.01;   // Level-1 Base Lot (0.01 for $200-$500 Demo)
input double        InpMartingaleMult   = 2.0;    // Recovery Lot Multiplier (2.0 -> 0.01, 0.02, 0.04, 0.08)
input int           InpMaxGridLevels    = 4;      // Max Recovery Levels in Basket (Relick = 4)
input bool          InpAddOnNewBarOnly  = true;   // Add at most 1 recovery leg per new closed bar (anti-crash)
input bool          InpUseAtrAdaptive   = false;  // true = scale Step/TP/Trail/SL by ATR(14) (recommended on M5)
// Fixed-currency Mode 1 targets (used when InpUseAtrAdaptive = false)
input double        InpGridStepPrice    = 5.0;    // [Fixed] Grid Step distance in Gold price ($5.00)
input double        InpL1TakeProfitAcc  = 18.0;   // [Fixed] Level-1 Runner TP (Account Currency)
input double        InpL1TrailStartAcc  = 8.0;    // [Fixed] Level-1 Trail Activation (Account Currency, 0=off)
input double        InpL1TrailDistAcc   = 3.5;    // [Fixed] Level-1 Trail Lock Distance (Account Currency)
input double        InpRecoveryTpAcc    = 2.0;    // [Fixed] Level-2+ Recovery Quick Exit TP (Account Currency)
input double        InpHardBasketSlAcc  = 55.0;   // [Fixed] Hard Basket Stop-Loss (Account Currency, Relick=$55)
// ATR-adaptive Mode 1 multipliers (used when InpUseAtrAdaptive = true)
input double        InpGridStepAtrMult  = 1.0;    // [ATR] Grid Step (x ATR14 price)
input double        InpL1TpAtrMult      = 4.0;    // [ATR] Level-1 Runner TP (x ATR14 x BaseLot value)
input double        InpL1TrailStartAtr  = 1.8;    // [ATR] Level-1 Trail Start (x ATR14 x BaseLot value)
input double        InpL1TrailDistAtr   = 1.0;    // [ATR] Level-1 Trail Distance (x ATR14 x BaseLot value)
input double        InpRecTpAtrMult     = 0.45;   // [ATR] Recovery Quick Exit TP (x ATR14 x BaseLot value)
input double        InpHardSlAtrMult    = 12.0;   // [ATR] Hard Basket SL (x ATR14 x BaseLot value, ~12x$5=$60)
input int           InpGridSessionStart = 0;      // Mode 1 Session Start Hour (Server/UTC: 0=All, 7=London)
input int           InpGridSessionEnd   = 23;     // Mode 1 Session End Hour (Server/UTC: 23=All, 19=NY)

//--- 3. Mode 2: IG-Reel Style Multi-Order Scalp Burst
input group "=== 3. Mode 2: IG-Reel Multi-Order Scalp Burst ==="
input int           InpBurstOrderCount  = 5;      // Simultaneous Stacked Micro-Orders (M5=3, M15=5)
input double        InpBurstLotPerOrder = 0.01;   // Lot Size per Stacked Order
input int           InpBurstFastEma     = 9;      // Fast EMA (M15=9 | M5=15)
input int           InpBurstSlowEma     = 21;     // Slow EMA (M15=21 | M5=60)
input int           InpBurstTrendEma    = 50;     // Mid Trend EMA (M15=50 | M5=0 when using MacroEma)
input int           InpBurstMacroEma    = 0;      // Macro HTF EMA Guard (M5=600 ~H1 EMA50 | M15=0 off)
input int           InpBurstLookback    = 16;     // Breakout Lookback Bars (M15=16 | M5=24)
input double        InpBurstTpAtrMult   = 2.8;    // Basket TP (x ATR14; 0 = Pure Chandelier Trail, no cap!)
input double        InpBurstSlAtrMult   = 1.2;    // Hard Basket SL (x ATR14; M5=2.0)
input double        InpBurstTrailStart  = 1.1;    // Basket Trail Activation (x ATR14; M5=1.5)
input double        InpBurstTrailDist   = 0.7;    // Basket Trail Lock Distance (x ATR14; M5=1.1)
input int           InpBurstSessionStart= 7;      // Active Session Start Hour (Server/UTC, 0=All, 7=London)
input int           InpBurstSessionEnd  = 19;     // Active Session End Hour (Server/UTC, 23=All, 19=NY)
input int           InpBurstCooldownBars= 6;      // Cooldown Bars after Burst Close (M15=6 | M5=3)

//--- 4. Relick Survival Filters (Circuit Breaker, Schedule & News)
input group "=== 4. Survival Filters & Schedule ==="
input int           InpMaxSlPerDay      = 1;      // Max Basket SL Hits per Day (Relick=1 | M5 Burst=2 | 0=off)
input bool          InpSkipMonday       = true;   // Skip Mondays (Relick final upgrade)
input bool          InpUseUsdNewsFilter = true;   // Auto-pause new entries near High-Impact USD News (CPI/NFP/FOMC)
input int           InpNewsBeforeMin    = 60;     // Pause minutes BEFORE High-Impact USD news
input int           InpNewsAfterMin     = 60;     // Pause minutes AFTER High-Impact USD news
input bool          InpManualPause      = false;  // Manual Pause Switch (still manages open basket)

//--- 5. HUD & Logging
input group "=== 5. Chart HUD & Notifications ==="
input bool          InpShowHud          = true;   // Show Thai/EN Status HUD on Chart
input bool          InpPushNotify       = false;  // Send MT5 Mobile Push on Entry / Close / SL Breaker

//--- Runtime State
CTrade   g_trade;
int      g_hRsi        = INVALID_HANDLE;
int      g_hAtr        = INVALID_HANDLE;
int      g_hEmaTrend   = INVALID_HANDLE;
int      g_hEmaMacro   = INVALID_HANDLE;
int      g_hBurstF     = INVALID_HANDLE;
int      g_hBurstS     = INVALID_HANDLE;
int      g_hBurstT     = INVALID_HANDLE;
int      g_hBurstMacro = INVALID_HANDLE;

bool     g_isTester       = false;
bool     g_isVisual       = false;
bool     g_liveBlocked    = false;
bool     g_dupBlocked     = false;

datetime g_lastBarTime    = 0;
int      g_barCounter     = 0;
int      g_lastCloseBar   = -999;

long     g_curDayId       = -1;
int      g_basketsToday   = 0;
int      g_slToday        = 0;

// Active Basket Tracking
int      g_basketDir      = 0;       // +1 BUY, -1 SELL, 0 flat
double   g_lastEntryPrice = 0.0;
double   g_basketPeakAcc  = 0.0;
double   g_basketTrailAcc = -1e9;

// Dynamic / Locked Targets for Active Basket
double   g_actGridStepPx  = 5.0;
double   g_actL1TpAcc     = 18.0;
double   g_actL1TrStart   = 8.0;
double   g_actL1TrDist    = 3.5;
double   g_actRecTpAcc    = 2.0;
double   g_actHardSlAcc   = 55.0;

double   g_burstTpAcc     = 0.0;     // 0.0 = pure Chandelier Trail (no cap)
double   g_burstSlAcc     = 0.0;
double   g_burstTrStart   = 0.0;
double   g_burstTrDist    = 0.0;

// News Cache
datetime g_lastNewsCheck  = 0;
bool     g_newsPausedNow  = false;
string   g_newsEventName  = "";

// Instance Lock Key
string   g_lockKey        = "";
string   g_accCurrency    = "USD";
string   g_lastActionMsg  = "พร้อมทำงาน (รอสัญญาณ)";

//+------------------------------------------------------------------+
//| Utility Helpers                                                  |
//+------------------------------------------------------------------+
void NotifyMobile(const string msg)
{
   if(g_isTester || !InpPushNotify) return;
   SendNotification(StringSubstr(msg, 0, 250));
}

ENUM_ORDER_TYPE_FILLING ResolveFillingMode()
{
   long filling = SymbolInfoInteger(_Symbol, SYMBOL_FILLING_MODE);
   if((filling & SYMBOL_FILLING_FOK) == SYMBOL_FILLING_FOK) return ORDER_FILLING_FOK;
   if((filling & SYMBOL_FILLING_IOC) == SYMBOL_FILLING_IOC) return ORDER_FILLING_IOC;
   return ORDER_FILLING_RETURN;
}

double NormalizeLots(double rawLots)
{
   double minLot  = SymbolInfoDouble(_Symbol, SYMBOL_VOLUME_MIN);
   double maxLot  = SymbolInfoDouble(_Symbol, SYMBOL_VOLUME_MAX);
   double lotStep = SymbolInfoDouble(_Symbol, SYMBOL_VOLUME_STEP);
   if(lotStep <= 0.0) lotStep = 0.01;
   double clamped = MathMax(minLot, MathMin(maxLot, rawLots));
   double steps   = MathFloor((clamped + 1e-9) / lotStep);
   double out     = NormalizeDouble(steps * lotStep, 2);
   return MathMax(minLot, out);
}

double GetAccountCurrencyPerPriceUnit(double lots)
{
   double tickSize  = SymbolInfoDouble(_Symbol, SYMBOL_TRADE_TICK_SIZE);
   double tickValue = SymbolInfoDouble(_Symbol, SYMBOL_TRADE_TICK_VALUE);
   if(tickSize <= 0.0 || tickValue <= 0.0) return lots * 100.0;
   return (tickValue / tickSize) * lots;
}

long GetCurrentDayId()
{
   return (long)(TimeCurrent() / 86400);
}

bool IsMondayNow()
{
   MqlDateTime dt;
   TimeToStruct(TimeCurrent(), dt);
   return (dt.day_of_week == 1);
}

int GetCurrentHour()
{
   MqlDateTime dt;
   TimeToStruct(TimeCurrent(), dt);
   return dt.hour;
}

bool IsHourInSession(int hr, int startHr, int endHr)
{
   if(startHr <= endHr) return (hr >= startHr && hr <= endHr);
   return (hr >= startHr || hr <= endHr);
}

bool IsAtrAllowed(double atr1, double close1)
{
   if(atr1 <= 0.0 || close1 <= 0.0) return false;
   if(InpMaxAtrPercent > 0.0)
   {
      double pct = (atr1 / close1) * 100.0;
      if(pct > InpMaxAtrPercent)
      {
         g_lastActionMsg = StringFormat("พักเข้าออเดอร์: ATR %.2f%% > %.2f%%", pct, InpMaxAtrPercent);
         return false;
      }
      return true;
   }
   if(InpMaxAtrPrice > 0.0 && atr1 > InpMaxAtrPrice)
   {
      g_lastActionMsg = StringFormat("พักเข้าออเดอร์: กราฟผันผวนสูง (ATR %.2f > %.2f)", atr1, InpMaxAtrPrice);
      return false;
   }
   return true;
}

bool AcquireInstanceLock()
{
   if(g_isTester) return true;
   g_lockKey = "AQ_DOBBY_LOCK_" + _Symbol + "_" + IntegerToString((int)InpMagicNumber);
   double nowSec = (double)TimeLocal();
   if(GlobalVariableCheck(g_lockKey))
   {
      double prev = GlobalVariableGet(g_lockKey);
      if((nowSec - prev) < 20.0 && (nowSec - prev) >= -5.0)
         return false;
   }
   GlobalVariableSet(g_lockKey, nowSec);
   return true;
}

void RefreshInstanceLock()
{
   if(g_isTester || g_dupBlocked || g_lockKey == "") return;
   GlobalVariableSet(g_lockKey, (double)TimeLocal());
}

void ReleaseInstanceLock()
{
   if(g_isTester || g_dupBlocked || g_lockKey == "") return;
   if(GlobalVariableCheck(g_lockKey))
      GlobalVariableDel(g_lockKey);
}

//+------------------------------------------------------------------+
//| Native MT5 Economic Calendar High-Impact USD News Filter         |
//+------------------------------------------------------------------+
void UpdateUsdNewsStatus()
{
   if(!InpUseUsdNewsFilter || g_isTester)
   {
      g_newsPausedNow = false;
      g_newsEventName = "";
      return;
   }

   datetime now = TimeCurrent();
   if(now - g_lastNewsCheck < 60) return;
   g_lastNewsCheck = now;

   g_newsPausedNow = false;
   g_newsEventName = "";

   datetime fromTime = now - InpNewsAfterMin * 60;
   datetime toTime   = now + InpNewsBeforeMin * 60;

   MqlCalendarValue values[];
   ResetLastError();
   int count = CalendarValueHistory(values, fromTime, toTime, NULL, "USD");
   if(count <= 0) return;

   for(int i = 0; i < count; i++)
   {
      MqlCalendarEvent ev;
      if(!CalendarEventById(values[i].event_id, ev)) continue;
      if(ev.importance == CALENDAR_IMPORTANCE_HIGH)
      {
         g_newsPausedNow = true;
         g_newsEventName = ev.name;
         return;
      }
   }
}

//+------------------------------------------------------------------+
//| Basket Inspection & Execution Helpers                            |
//+------------------------------------------------------------------+
struct BasketSnapshot
{
   int      count;
   int      direction;       // +1 BUY, -1 SELL, 0 none
   double   totalLots;
   double   floatingAcc;     // profit + swap
   double   lastOpenPrice;
   datetime lastOpenTime;
};

void InspectBasket(BasketSnapshot &snap)
{
   snap.count         = 0;
   snap.direction     = 0;
   snap.totalLots     = 0.0;
   snap.floatingAcc   = 0.0;
   snap.lastOpenPrice = 0.0;
   snap.lastOpenTime  = 0;

   int total = PositionsTotal();
   for(int i = 0; i < total; i++)
   {
      ulong ticket = PositionGetTicket(i);
      if(ticket == 0) continue;
      if(!PositionSelectByTicket(ticket)) continue;
      if(PositionGetString(POSITION_SYMBOL) != _Symbol) continue;
      if(PositionGetInteger(POSITION_MAGIC) != InpMagicNumber) continue;

      long ptype     = PositionGetInteger(POSITION_TYPE);
      int dir        = (ptype == POSITION_TYPE_BUY) ? 1 : -1;
      double vol     = PositionGetDouble(POSITION_VOLUME);
      double pnl     = PositionGetDouble(POSITION_PROFIT) + PositionGetDouble(POSITION_SWAP);
      datetime otime = (datetime)PositionGetInteger(POSITION_TIME);
      double oprice  = PositionGetDouble(POSITION_PRICE_OPEN);

      snap.count++;
      snap.direction   = dir;
      snap.totalLots  += vol;
      snap.floatingAcc+= pnl;

      if(otime >= snap.lastOpenTime)
      {
         snap.lastOpenTime  = otime;
         snap.lastOpenPrice = oprice;
      }
   }
}

bool OpenSingleOrder(int dir, double lots, const string comment)
{
   double normLot = NormalizeLots(lots);
   g_trade.SetExpertMagicNumber(InpMagicNumber);
   g_trade.SetDeviationInPoints(InpSlippagePoints);
   g_trade.SetTypeFilling(ResolveFillingMode());

   bool ok = false;
   for(int attempt = 0; attempt < 3; attempt++)
   {
      if(dir > 0)
         ok = g_trade.Buy(normLot, _Symbol, 0.0, 0.0, 0.0, comment);
      else
         ok = g_trade.Sell(normLot, _Symbol, 0.0, 0.0, 0.0, comment);

      if(ok) return true;
      uint rc = g_trade.ResultRetcode();
      PrintFormat("[%s] Order attempt %d failed: rc=%u (%s)", AQ_DOBBY_VERSION, attempt + 1, rc, g_trade.ResultRetcodeDescription());
      if(rc == TRADE_RETCODE_MARKET_CLOSED || rc == TRADE_RETCODE_TRADE_DISABLED || rc == TRADE_RETCODE_NO_MONEY)
         break;
      if(!g_isTester) Sleep(150);
   }
   return false;
}

bool CloseEntireBasket(const string reason)
{
   bool allClosed = true;
   for(int pass = 0; pass < 4; pass++)
   {
      int remaining = 0;
      for(int i = PositionsTotal() - 1; i >= 0; i--)
      {
         ulong ticket = PositionGetTicket(i);
         if(ticket == 0) continue;
         if(!PositionSelectByTicket(ticket)) continue;
         if(PositionGetString(POSITION_SYMBOL) != _Symbol) continue;
         if(PositionGetInteger(POSITION_MAGIC) != InpMagicNumber) continue;

         remaining++;
         g_trade.SetExpertMagicNumber(InpMagicNumber);
         g_trade.SetDeviationInPoints(InpSlippagePoints);
         g_trade.SetTypeFilling(ResolveFillingMode());
         if(!g_trade.PositionClose(ticket))
         {
            allClosed = false;
            PrintFormat("[%s] Close ticket=%I64u failed (%s): rc=%u", AQ_DOBBY_VERSION, ticket, reason, g_trade.ResultRetcode());
         }
      }
      if(remaining == 0)
      {
         allClosed = true;
         break;
      }
      if(!g_isTester) Sleep(150);
   }
   return allClosed;
}

void ResetBasketMemory()
{
   g_basketDir      = 0;
   g_lastEntryPrice = 0.0;
   g_basketPeakAcc  = 0.0;
   g_basketTrailAcc = -1e9;
   g_burstTpAcc     = 0.0;
   g_burstSlAcc     = 0.0;
   g_burstTrStart   = 0.0;
   g_burstTrDist    = 0.0;
}

bool CopyBufVal(int handle, int shift, double &val)
{
   if(handle == INVALID_HANDLE) return false;
   double buf[];
   if(CopyBuffer(handle, 0, shift, 1, buf) != 1) return false;
   val = buf[0];
   return MathIsValidNumber(val);
}

void InitRelickBasketTargets(double atr1)
{
   if(InpUseAtrAdaptive && atr1 > 0.0)
   {
      double unitVal  = GetAccountCurrencyPerPriceUnit(NormalizeLots(InpBaseLot)) * atr1;
      g_actGridStepPx = MathMax(2.0, atr1 * InpGridStepAtrMult);
      g_actL1TpAcc    = MathMax(6.0, unitVal * InpL1TpAtrMult);
      g_actL1TrStart  = unitVal * InpL1TrailStartAtr;
      g_actL1TrDist   = unitVal * InpL1TrailDistAtr;
      g_actRecTpAcc   = MathMax(1.0, unitVal * InpRecTpAtrMult);
      g_actHardSlAcc  = MathMax(20.0, unitVal * InpHardSlAtrMult);
   }
   else
   {
      g_actGridStepPx = InpGridStepPrice;
      g_actL1TpAcc    = InpL1TakeProfitAcc;
      g_actL1TrStart  = InpL1TrailStartAcc;
      g_actL1TrDist   = InpL1TrailDistAcc;
      g_actRecTpAcc   = InpRecoveryTpAcc;
      g_actHardSlAcc  = InpHardBasketSlAcc;
   }
}

//+------------------------------------------------------------------+
//| Mode 1: Relick/Dobby RSI Martingale Grid Management              |
//+------------------------------------------------------------------+
void ManageRelickBasket(const BasketSnapshot &snap, bool isNewBar)
{
   if(g_basketDir == 0)
   {
      g_basketDir      = snap.direction;
      g_lastEntryPrice = snap.lastOpenPrice;
      double atr1 = 5.0;
      CopyBufVal(g_hAtr, 1, atr1);
      InitRelickBasketTargets(atr1);
   }

   // 1. Hard Basket Stop-Loss (checked EVERY tick)
   if(snap.floatingAcc <= -g_actHardSlAcc)
   {
      double pnlSnap = snap.floatingAcc;
      if(CloseEntireBasket("HARD_BASKET_SL"))
      {
         g_slToday++;
         g_lastCloseBar = g_barCounter;
         g_lastActionMsg = StringFormat("ตัดขาดทุน Hard SL (%.2f %s) | พักวันนี้ (%d/%d)", pnlSnap, g_accCurrency, g_slToday, InpMaxSlPerDay);
         PrintFormat("[%s] HARD BASKET SL HIT | lvl=%d pnl=%.2f %s | slToday=%d", AQ_DOBBY_VERSION, snap.count, pnlSnap, g_accCurrency, g_slToday);
         NotifyMobile(StringFormat("GoldDobby SL Hit: %.2f %s (Lvl %d) | Breaker %d/%d", pnlSnap, g_accCurrency, snap.count, g_slToday, InpMaxSlPerDay));
         ResetBasketMemory();
      }
      return;
   }

   // 2. Two-Level Exit Logic ("ไม้แรกปล่อยวิ่ง / ไม้แก้รีบออก")
   if(snap.count == 1)
   {
      if(snap.floatingAcc >= g_actL1TpAcc)
      {
         double pnlSnap = snap.floatingAcc;
         if(CloseEntireBasket("L1_RUNNER_TP"))
         {
            g_lastCloseBar = g_barCounter;
            g_lastActionMsg = StringFormat("ปิดกำไรไม้แรก L1 TP (+%.2f %s)", pnlSnap, g_accCurrency);
            PrintFormat("[%s] L1 RUNNER TP | pnl=+%.2f %s", AQ_DOBBY_VERSION, pnlSnap, g_accCurrency);
            NotifyMobile(StringFormat("GoldDobby L1 TP: +%.2f %s", pnlSnap, g_accCurrency));
            ResetBasketMemory();
         }
         return;
      }

      if(g_actL1TrStart > 0.0)
      {
         if(snap.floatingAcc > g_basketPeakAcc)
            g_basketPeakAcc = snap.floatingAcc;
         if(g_basketPeakAcc >= g_actL1TrStart)
            g_basketTrailAcc = MathMax(g_basketTrailAcc, g_basketPeakAcc - g_actL1TrDist);

         if(g_basketTrailAcc > -1e8 && snap.floatingAcc <= g_basketTrailAcc)
         {
            double pnlSnap = snap.floatingAcc;
            if(CloseEntireBasket("L1_TRAIL_LOCK"))
            {
               g_lastCloseBar = g_barCounter;
               g_lastActionMsg = StringFormat("ปิดล็อกกำไร L1 Trail (+%.2f %s)", pnlSnap, g_accCurrency);
               PrintFormat("[%s] L1 TRAIL EXIT | pnl=+%.2f %s (peak=+%.2f)", AQ_DOBBY_VERSION, pnlSnap, g_accCurrency, g_basketPeakAcc);
               NotifyMobile(StringFormat("GoldDobby L1 Trail: +%.2f %s", pnlSnap, g_accCurrency));
               ResetBasketMemory();
            }
            return;
         }
      }
   }
   else
   {
      if(snap.floatingAcc >= g_actRecTpAcc)
      {
         double pnlSnap = snap.floatingAcc;
         if(CloseEntireBasket("RECOVERY_QUICK_EXIT"))
         {
            g_lastCloseBar = g_barCounter;
            g_lastActionMsg = StringFormat("ไม้แก้ L%d หลุดดอยสำเร็จ (+%.2f %s)", snap.count, pnlSnap, g_accCurrency);
            PrintFormat("[%s] RECOVERY EXIT | lvl=%d pnl=+%.2f %s", AQ_DOBBY_VERSION, snap.count, pnlSnap, g_accCurrency);
            NotifyMobile(StringFormat("GoldDobby Recovery L%d Exit: +%.2f %s", snap.count, pnlSnap, g_accCurrency));
            ResetBasketMemory();
         }
         return;
      }
   }

   // 3. Recovery Grid Add (Martingale Leg 2..MaxGridLevels)
   if(snap.count < InpMaxGridLevels)
   {
      if(InpAddOnNewBarOnly && !isNewBar) return;

      double curBid  = SymbolInfoDouble(_Symbol, SYMBOL_BID);
      double curAsk  = SymbolInfoDouble(_Symbol, SYMBOL_ASK);
      double refNow  = (snap.direction > 0) ? curAsk : curBid;
      double adverse = (snap.direction > 0) ? (snap.lastOpenPrice - refNow) : (refNow - snap.lastOpenPrice);

      if(adverse >= g_actGridStepPx)
      {
         if(snap.floatingAcc > -(g_actHardSlAcc * 0.88))
         {
            double nextLot = InpBaseLot * MathPow(InpMartingaleMult, snap.count);
            string cmt = StringFormat("AQ_DOBBY_L%d", snap.count + 1);
            if(OpenSingleOrder(snap.direction, nextLot, cmt))
            {
               g_lastEntryPrice = refNow;
               g_basketTrailAcc = -1e9;
               g_lastActionMsg = StringFormat("เปิดไม้แก้ L%d (%.2f lot) โหมดรีบออก", snap.count + 1, NormalizeLots(nextLot));
               PrintFormat("[%s] RECOVERY ADD L%d | dir=%d lot=%.2f ref=%.3f step=%.2f", AQ_DOBBY_VERSION, snap.count + 1, snap.direction, NormalizeLots(nextLot), refNow, g_actGridStepPx);
            }
         }
      }
   }
}

void TryEnterRelickGrid()
{
   if(!IsHourInSession(GetCurrentHour(), InpGridSessionStart, InpGridSessionEnd))
      return;

   double r1 = 0.0, r2 = 0.0, atr1 = 0.0;
   double c1 = iClose(_Symbol, PERIOD_CURRENT, 1);
   if(!CopyBufVal(g_hRsi, 1, r1) || !CopyBufVal(g_hRsi, 2, r2) || !CopyBufVal(g_hAtr, 1, atr1))
      return;

   if(!IsAtrAllowed(atr1, c1)) return;

   int sig = 0;
   if(InpUseRsiHook)
   {
      if(r2 <= InpRsiBuyLevel && r1 > InpRsiBuyLevel)        sig = 1;
      else if(r2 >= InpRsiSellLevel && r1 < InpRsiSellLevel) sig = -1;
   }
   else
   {
      if(r1 <= InpRsiBuyLevel)       sig = 1;
      else if(r1 >= InpRsiSellLevel) sig = -1;
   }

   if(sig == 0) return;

   // Macro HTF EMA Guard (e.g. EMA600 on M5 = H1 EMA50) + optional Trend EMA stack
   if(InpMacroEmaPeriod > 0 && g_hEmaMacro != INVALID_HANDLE)
   {
      double macro1 = 0.0;
      if(!CopyBufVal(g_hEmaMacro, 1, macro1)) return;
      if(sig == 1 && c1 < macro1)  return;
      if(sig == -1 && c1 > macro1) return;

      if(InpTrendEmaPeriod > 0 && g_hEmaTrend != INVALID_HANDLE)
      {
         double ema1 = 0.0;
         if(!CopyBufVal(g_hEmaTrend, 1, ema1)) return;
         if(sig == 1 && ema1 < macro1)  return;
         if(sig == -1 && ema1 > macro1) return;
      }
   }
   else if(InpTrendEmaPeriod > 0 && g_hEmaTrend != INVALID_HANDLE)
   {
      double ema1 = 0.0;
      if(!CopyBufVal(g_hEmaTrend, 1, ema1)) return;
      if(sig == 1 && c1 < ema1)  return;
      if(sig == -1 && c1 > ema1) return;
   }

   InitRelickBasketTargets(atr1);

   if(OpenSingleOrder(sig, InpBaseLot, "AQ_DOBBY_L1"))
   {
      g_basketDir      = sig;
      g_lastEntryPrice = (sig > 0) ? SymbolInfoDouble(_Symbol, SYMBOL_ASK) : SymbolInfoDouble(_Symbol, SYMBOL_BID);
      g_basketPeakAcc  = 0.0;
      g_basketTrailAcc = -1e9;
      g_basketsToday++;
      g_lastActionMsg  = StringFormat("เปิดไม้แรก %s %.2f lot (RSI=%.1f | SL -%.1f)", (sig > 0 ? "BUY" : "SELL"), NormalizeLots(InpBaseLot), r1, g_actHardSlAcc);
      PrintFormat("[%s] ENTRY L1 %s | lot=%.2f rsi1=%.2f atr=%.2f step=%.2f tp=%.1f sl=%.1f", AQ_DOBBY_VERSION, (sig > 0 ? "BUY" : "SELL"), NormalizeLots(InpBaseLot), r1, atr1, g_actGridStepPx, g_actL1TpAcc, g_actHardSlAcc);
      NotifyMobile(StringFormat("GoldDobby Entry L1 %s %.2f (RSI %.1f)", (sig > 0 ? "BUY" : "SELL"), NormalizeLots(InpBaseLot), r1));
   }
}

//+------------------------------------------------------------------+
//| Mode 2: IG-Reel Style Multi-Order Scalp Burst                    |
//+------------------------------------------------------------------+
void ManageIgBurstBasket(const BasketSnapshot &snap)
{
   if(g_burstSlAcc <= 0.0)
   {
      double atr1 = 5.0;
      CopyBufVal(g_hAtr, 1, atr1);
      double unitVal  = GetAccountCurrencyPerPriceUnit(snap.totalLots);
      g_burstTpAcc    = (InpBurstTpAtrMult > 0.0 && InpBurstTpAtrMult < 50.0) ? MathMax(5.0, atr1 * InpBurstTpAtrMult * unitVal) : 0.0;
      g_burstSlAcc    = MathMax(7.0, atr1 * InpBurstSlAtrMult * unitVal);
      g_burstTrStart  = atr1 * InpBurstTrailStart * unitVal;
      g_burstTrDist   = atr1 * InpBurstTrailDist * unitVal;
   }

   double activeStop = MathMax(-g_burstSlAcc, g_basketTrailAcc);

   // 1. Stop / Chandelier Trailing Exit
   if(snap.floatingAcc <= activeStop)
   {
      double pnlSnap = snap.floatingAcc;
      bool wasLoss   = (pnlSnap < 0.0);
      if(CloseEntireBasket(wasLoss ? "BURST_HARD_SL" : "BURST_TRAIL_LOCK"))
      {
         if(wasLoss) g_slToday++;
         g_lastCloseBar = g_barCounter;
         g_lastActionMsg = StringFormat("ปิดชุด %d ไม้ (%s %+.2f %s)", snap.count, (wasLoss ? "SL" : "Trail"), pnlSnap, g_accCurrency);
         PrintFormat("[%s] IG BURST EXIT (%s) | orders=%d pnl=%+.2f %s", AQ_DOBBY_VERSION, (wasLoss ? "SL" : "TRAIL"), snap.count, pnlSnap, g_accCurrency);
         NotifyMobile(StringFormat("GoldBurst %s: %+.2f %s (%d orders)", (wasLoss ? "SL" : "Trail"), pnlSnap, g_accCurrency, snap.count));
         ResetBasketMemory();
      }
      return;
   }

   // 2. Optional Basket TP Exit (skipped when g_burstTpAcc == 0 -> Pure Chandelier Trail!)
   if(g_burstTpAcc > 0.0 && snap.floatingAcc >= g_burstTpAcc)
   {
      double pnlSnap = snap.floatingAcc;
      if(CloseEntireBasket("BURST_TP"))
      {
         g_lastCloseBar = g_barCounter;
         g_lastActionMsg = StringFormat("ปิดกำไรชุด %d ไม้ (+%.2f %s)", snap.count, pnlSnap, g_accCurrency);
         PrintFormat("[%s] IG BURST TP | orders=%d pnl=+%.2f %s", AQ_DOBBY_VERSION, snap.count, pnlSnap, g_accCurrency);
         NotifyMobile(StringFormat("GoldBurst TP: +%.2f %s (%d orders)", pnlSnap, g_accCurrency, snap.count));
         ResetBasketMemory();
      }
      return;
   }

   // 3. Update Chandelier Trailing Floor
   if(snap.floatingAcc > g_basketPeakAcc)
      g_basketPeakAcc = snap.floatingAcc;
   if(g_burstTrStart > 0.0 && g_basketPeakAcc >= g_burstTrStart)
      g_basketTrailAcc = MathMax(g_basketTrailAcc, g_basketPeakAcc - g_burstTrDist);
}

void TryEnterIgBurst()
{
   if((g_barCounter - g_lastCloseBar) < InpBurstCooldownBars) return;
   if(!IsHourInSession(GetCurrentHour(), InpBurstSessionStart, InpBurstSessionEnd)) return;

   double ef = 0.0, es = 0.0, atr1 = 0.0;
   double c1 = iClose(_Symbol, PERIOD_CURRENT, 1);
   if(!CopyBufVal(g_hBurstF, 1, ef) || !CopyBufVal(g_hBurstS, 1, es) || !CopyBufVal(g_hAtr, 1, atr1))
      return;
   if(!IsAtrAllowed(atr1, c1)) return;

   bool up = (ef > es);
   bool dn = (ef < es);

   if(InpBurstTrendEma > 0 && g_hBurstT != INVALID_HANDLE)
   {
      double et = 0.0;
      if(!CopyBufVal(g_hBurstT, 1, et)) return;
      up = up && (es > et);
      dn = dn && (es < et);
   }

   if(InpBurstMacroEma > 0 && g_hBurstMacro != INVALID_HANDLE)
   {
      double em = 0.0;
      if(!CopyBufVal(g_hBurstMacro, 1, em)) return;
      up = up && (c1 > em);
      dn = dn && (c1 < em);
   }

   double hiPrev = -1e12, loPrev = 1e12;
   for(int k = 2; k <= InpBurstLookback + 1; k++)
   {
      double h = iHigh(_Symbol, PERIOD_CURRENT, k);
      double l = iLow(_Symbol, PERIOD_CURRENT, k);
      if(h > hiPrev) hiPrev = h;
      if(l < loPrev) loPrev = l;
   }

   int sig = 0;
   if(up && c1 > hiPrev)      sig = 1;
   else if(dn && c1 < loPrev) sig = -1;

   if(sig == 0) return;

   int countTarget  = MathMax(1, MathMin(10, InpBurstOrderCount));
   int opened       = 0;
   double totalLots = 0.0;
   for(int n = 0; n < countTarget; n++)
   {
      string cmt = StringFormat("AQ_BURST_%d", n + 1);
      if(OpenSingleOrder(sig, InpBurstLotPerOrder, cmt))
      {
         opened++;
         totalLots += NormalizeLots(InpBurstLotPerOrder);
      }
   }

   if(opened > 0)
   {
      double unitVal   = GetAccountCurrencyPerPriceUnit(totalLots);
      g_basketDir      = sig;
      g_basketPeakAcc  = 0.0;
      g_basketTrailAcc = -1e9;
      g_burstTpAcc     = (InpBurstTpAtrMult > 0.0 && InpBurstTpAtrMult < 50.0) ? MathMax(5.0, atr1 * InpBurstTpAtrMult * unitVal) : 0.0;
      g_burstSlAcc     = MathMax(7.0, atr1 * InpBurstSlAtrMult * unitVal);
      g_burstTrStart   = atr1 * InpBurstTrailStart * unitVal;
      g_burstTrDist    = atr1 * InpBurstTrailDist * unitVal;
      g_basketsToday++;
      string tpTxt = (g_burstTpAcc > 0.0) ? StringFormat("+%.1f", g_burstTpAcc) : "TRAIL";
      g_lastActionMsg  = StringFormat("ยิงชุด %d ไม้ %s (%.2f lot | TP %s / SL -%.1f)", opened, (sig > 0 ? "BUY" : "SELL"), totalLots, tpTxt, g_burstSlAcc);
      PrintFormat("[%s] IG BURST %s | opened=%d/%d lots=%.2f tp=%s sl=%.2f trStart=%.2f", AQ_DOBBY_VERSION, (sig > 0 ? "BUY" : "SELL"), opened, countTarget, totalLots, tpTxt, g_burstSlAcc, g_burstTrStart);
      NotifyMobile(StringFormat("GoldBurst %s %dx%.2f | TP %s SL -%.1f", (sig > 0 ? "BUY" : "SELL"), opened, NormalizeLots(InpBurstLotPerOrder), tpTxt, g_burstSlAcc));
   }
}

//+------------------------------------------------------------------+
//| Clean Thai/English Chart HUD                                     |
//+------------------------------------------------------------------+
void SetHudLabel(const string name, int x, int y, const string text, color clr, int fontSize = 9, bool bold = false)
{
   if(ObjectFind(0, name) < 0)
   {
      ObjectCreate(0, name, OBJ_LABEL, 0, 0, 0);
      ObjectSetInteger(0, name, OBJPROP_CORNER, CORNER_LEFT_UPPER);
      ObjectSetInteger(0, name, OBJPROP_ANCHOR, ANCHOR_LEFT_UPPER);
      ObjectSetInteger(0, name, OBJPROP_SELECTABLE, false);
      ObjectSetInteger(0, name, OBJPROP_HIDDEN, true);
   }
   ObjectSetInteger(0, name, OBJPROP_XDISTANCE, x);
   ObjectSetInteger(0, name, OBJPROP_YDISTANCE, y);
   ObjectSetString(0, name, OBJPROP_FONT, bold ? "Tahoma Bold" : "Tahoma");
   ObjectSetInteger(0, name, OBJPROP_FONTSIZE, fontSize);
   ObjectSetInteger(0, name, OBJPROP_COLOR, clr);
   ObjectSetString(0, name, OBJPROP_TEXT, text);
}

void UpdateHud(const BasketSnapshot &snap)
{
   if(!InpShowHud || (g_isTester && !g_isVisual)) return;

   string bgName = "AQ_DOBBY_HUD_BG";
   if(ObjectFind(0, bgName) < 0)
   {
      ObjectCreate(0, bgName, OBJ_RECTANGLE_LABEL, 0, 0, 0);
      ObjectSetInteger(0, bgName, OBJPROP_CORNER, CORNER_LEFT_UPPER);
      ObjectSetInteger(0, bgName, OBJPROP_XDISTANCE, 12);
      ObjectSetInteger(0, bgName, OBJPROP_YDISTANCE, 24);
      ObjectSetInteger(0, bgName, OBJPROP_XSIZE, 445);
      ObjectSetInteger(0, bgName, OBJPROP_YSIZE, 198);
      ObjectSetInteger(0, bgName, OBJPROP_BGCOLOR, C'18,22,28');
      ObjectSetInteger(0, bgName, OBJPROP_BORDER_TYPE, BORDER_FLAT);
      ObjectSetInteger(0, bgName, OBJPROP_COLOR, C'55,68,85');
      ObjectSetInteger(0, bgName, OBJPROP_SELECTABLE, false);
      ObjectSetInteger(0, bgName, OBJPROP_HIDDEN, true);
   }

   string modeTxt = (InpBotMode == MODE_RELICK_RSI_GRID)
                    ? StringFormat("MODE 1: Relick RSI(%d) Grid %s", InpRsiPeriod, (InpUseAtrAdaptive ? "[ATR-Adaptive]" : "[Fixed]"))
                    : StringFormat("MODE 2: IG-Reel Burst (%dx%.2f) %s", InpBurstOrderCount, InpBurstLotPerOrder, ((InpBurstTpAtrMult <= 0.0 || InpBurstTpAtrMult >= 50.0) ? "[Chandelier Trail]" : "[ATR TP]"));

   string accBadge = g_isTester ? "STRATEGY TESTER"
                     : (g_liveBlocked ? "LOCKED: บัญชีจริง (สลับเป็น DEMO!)"
                     : (g_dupBlocked  ? "LOCKED: เปิดซ้อน 2 กราฟ!"
                     : StringFormat("DEMO READY (%s)", g_accCurrency)));
   color badgeClr  = (g_liveBlocked || g_dupBlocked) ? C'255,105,105' : C'115,235,165';

   double rsi1 = 0.0, atr1 = 0.0;
   CopyBufVal(g_hRsi, 1, rsi1);
   CopyBufVal(g_hAtr, 1, atr1);
   long spreadPts = SymbolInfoInteger(_Symbol, SYMBOL_SPREAD);

   string mktLine = StringFormat("Symbol: %s | Spread: %d/%d pts | RSI: %.1f | ATR(14): $%.2f",
                                 _Symbol, (int)spreadPts, InpMaxSpreadPoints, rsi1, atr1);

   string bsktLine;
   color  bsktClr = C'190,210,225';
   if(snap.count == 0)
   {
      bsktLine = "ตะกร้าปัจจุบัน: ว่าง (0 ไม้) — รอจังหวะเข้า";
   }
   else
   {
      string sideTxt = (snap.direction > 0) ? "BUY" : "SELL";
      if(InpBotMode == MODE_RELICK_RSI_GRID)
      {
         double targetTp = (snap.count == 1) ? g_actL1TpAcc : g_actRecTpAcc;
         bsktLine = StringFormat("ถืออยู่: %s %d ไม้ (%.2f lot) | PnL: %+.2f %s [TP +%.1f / SL -%.1f]",
                                 sideTxt, snap.count, snap.totalLots, snap.floatingAcc, g_accCurrency, targetTp, g_actHardSlAcc);
      }
      else
      {
         string tpStr = (g_burstTpAcc > 0.0) ? StringFormat("+%.1f", g_burstTpAcc) : "TRAIL";
         string slStr = (g_basketTrailAcc > -1e8) ? StringFormat("Trl %+.1f", g_basketTrailAcc) : StringFormat("SL -%.1f", g_burstSlAcc);
         bsktLine = StringFormat("ถืออยู่: %s %d ไม้ (%.2f lot) | PnL: %+.2f %s [TP %s / %s]",
                                 sideTxt, snap.count, snap.totalLots, snap.floatingAcc, g_accCurrency, tpStr, slStr);
      }
      bsktClr = (snap.floatingAcc >= 0.0) ? C'115,235,165' : C'255,145,120';
   }

   string filterTxt = "พร้อมเทรด";
   color  filterClr = C'160,225,180';
   if(InpManualPause)                                            { filterTxt = "พักชั่วคราว (Manual Pause)"; filterClr = C'245,205,110'; }
   else if(InpMaxSlPerDay > 0 && g_slToday >= InpMaxSlPerDay)    { filterTxt = StringFormat("หยุดพักวันนี้: ชนลิมิต SL (%d/%d)", g_slToday, InpMaxSlPerDay); filterClr = C'255,135,120'; }
   else if(InpSkipMonday && IsMondayNow())                       { filterTxt = "งดเทรดวันจันทร์ (No-Monday Filter)"; filterClr = C'245,205,110'; }
   else if(g_newsPausedNow)                                      { filterTxt = "พักข่าวแรง USD: " + StringSubstr(g_newsEventName, 0, 26); filterClr = C'255,180,100'; }
   else if(spreadPts > InpMaxSpreadPoints)                       { filterTxt = StringFormat("พักสเปรดกว้าง (%d > %d)", (int)spreadPts, InpMaxSpreadPoints); filterClr = C'245,205,110'; }

   string statLine = StringFormat("วันนี้: %d ตะกร้า | ชน SL: %d/%d | บาลานซ์: %.2f %s",
                                  g_basketsToday, g_slToday, InpMaxSlPerDay, AccountInfoDouble(ACCOUNT_BALANCE), g_accCurrency);

   int x = 24;
   SetHudLabel("AQ_DOBBY_L1", x, 34,  "AuraQuant Gold Dobby Scalper  v1.10", C'235,242,250', 10, true);
   SetHudLabel("AQ_DOBBY_L2", x, 56,  modeTxt, C'145,200,255', 9, false);
   SetHudLabel("AQ_DOBBY_L3", x, 78,  "สถานะบัญชี: " + accBadge, badgeClr, 9, true);
   SetHudLabel("AQ_DOBBY_L4", x, 100, mktLine, C'205,215,228', 9, false);
   SetHudLabel("AQ_DOBBY_L5", x, 122, bsktLine, bsktClr, 9, false);
   SetHudLabel("AQ_DOBBY_L6", x, 144, statLine, C'205,215,228', 9, false);
   SetHudLabel("AQ_DOBBY_L7", x, 166, "ตัวกรอง: " + filterTxt, filterClr, 9, false);
   SetHudLabel("AQ_DOBBY_L8", x, 188, "ล่าสุด: " + g_lastActionMsg, C'175,188,205', 8, false);
}

void ClearHud()
{
   ObjectDelete(0, "AQ_DOBBY_HUD_BG");
   for(int i = 1; i <= 8; i++)
      ObjectDelete(0, "AQ_DOBBY_L" + IntegerToString(i));
}

//+------------------------------------------------------------------+
//| Expert Lifecycle                                                 |
//+------------------------------------------------------------------+
int OnInit()
{
   g_isTester    = (bool)MQLInfoInteger(MQL_TESTER);
   g_isVisual    = (bool)MQLInfoInteger(MQL_VISUAL_MODE);
   g_accCurrency = AccountInfoString(ACCOUNT_CURRENCY);

   long tradeMode = AccountInfoInteger(ACCOUNT_TRADE_MODE);
   if(!g_isTester && tradeMode == ACCOUNT_TRADE_MODE_REAL && !InpAllowLiveAccount)
   {
      g_liveBlocked = true;
      g_lastActionMsg = "บล็อกบัญชีจริงอัตโนมัติ (กรุณาทดสอบบน DEMO ก่อน)";
      PrintFormat("[%s] SAFETY BLOCK: Real account detected (%I64d) while InpAllowLiveAccount=false. Switch to DEMO!",
                  AQ_DOBBY_VERSION, AccountInfoInteger(ACCOUNT_LOGIN));
   }

   if(!g_liveBlocked && !AcquireInstanceLock())
   {
      g_dupBlocked = true;
      g_lastActionMsg = "ตรวจพบ EA ซ้อนบนสัญลักษณ์/Magic เดียวกัน — บล็อกอัตโนมัติ";
      PrintFormat("[%s] DUPLICATE INSTANCE BLOCKED for %s Magic=%I64d", AQ_DOBBY_VERSION, _Symbol, InpMagicNumber);
   }

   g_hRsi = iRSI(_Symbol, PERIOD_CURRENT, InpRsiPeriod, PRICE_CLOSE);
   g_hAtr = iATR(_Symbol, PERIOD_CURRENT, 14);
   if(InpTrendEmaPeriod > 0)
      g_hEmaTrend = iMA(_Symbol, PERIOD_CURRENT, InpTrendEmaPeriod, 0, MODE_EMA, PRICE_CLOSE);
   if(InpMacroEmaPeriod > 0)
      g_hEmaMacro = iMA(_Symbol, PERIOD_CURRENT, InpMacroEmaPeriod, 0, MODE_EMA, PRICE_CLOSE);

   g_hBurstF = iMA(_Symbol, PERIOD_CURRENT, InpBurstFastEma, 0, MODE_EMA, PRICE_CLOSE);
   g_hBurstS = iMA(_Symbol, PERIOD_CURRENT, InpBurstSlowEma, 0, MODE_EMA, PRICE_CLOSE);
   if(InpBurstTrendEma > 0)
      g_hBurstT = iMA(_Symbol, PERIOD_CURRENT, InpBurstTrendEma, 0, MODE_EMA, PRICE_CLOSE);
   if(InpBurstMacroEma > 0)
      g_hBurstMacro = iMA(_Symbol, PERIOD_CURRENT, InpBurstMacroEma, 0, MODE_EMA, PRICE_CLOSE);

   if(g_hRsi == INVALID_HANDLE || g_hAtr == INVALID_HANDLE || g_hBurstF == INVALID_HANDLE || g_hBurstS == INVALID_HANDLE)
   {
      PrintFormat("[%s] Failed to initialize indicator handles!", AQ_DOBBY_VERSION);
      return INIT_FAILED;
   }

   g_curDayId    = GetCurrentDayId();
   g_lastBarTime = iTime(_Symbol, PERIOD_CURRENT, 0);

   if(!g_isTester) EventSetTimer(5);

   BasketSnapshot snap;
   InspectBasket(snap);
   UpdateHud(snap);
   return INIT_SUCCEEDED;
}

void OnDeinit(const int reason)
{
   if(!g_isTester) EventKillTimer();
   ReleaseInstanceLock();
   ClearHud();
   if(g_hRsi != INVALID_HANDLE)        IndicatorRelease(g_hRsi);
   if(g_hAtr != INVALID_HANDLE)        IndicatorRelease(g_hAtr);
   if(g_hEmaTrend != INVALID_HANDLE)   IndicatorRelease(g_hEmaTrend);
   if(g_hEmaMacro != INVALID_HANDLE)   IndicatorRelease(g_hEmaMacro);
   if(g_hBurstF != INVALID_HANDLE)     IndicatorRelease(g_hBurstF);
   if(g_hBurstS != INVALID_HANDLE)     IndicatorRelease(g_hBurstS);
   if(g_hBurstT != INVALID_HANDLE)     IndicatorRelease(g_hBurstT);
   if(g_hBurstMacro != INVALID_HANDLE) IndicatorRelease(g_hBurstMacro);
}

void OnTimer()
{
   RefreshInstanceLock();
   UpdateUsdNewsStatus();
   BasketSnapshot snap;
   InspectBasket(snap);
   UpdateHud(snap);
}

void OnTick()
{
   RefreshInstanceLock();

   long today = GetCurrentDayId();
   if(today != g_curDayId)
   {
      g_curDayId     = today;
      g_basketsToday = 0;
      g_slToday      = 0;
   }

   datetime bar0 = iTime(_Symbol, PERIOD_CURRENT, 0);
   bool isNewBar = (bar0 != g_lastBarTime);
   if(isNewBar)
   {
      g_lastBarTime = bar0;
      g_barCounter++;
      UpdateUsdNewsStatus();
   }

   BasketSnapshot snap;
   InspectBasket(snap);

   if(g_liveBlocked || g_dupBlocked)
   {
      UpdateHud(snap);
      return;
   }

   if(snap.count > 0)
   {
      if(InpBotMode == MODE_RELICK_RSI_GRID)
         ManageRelickBasket(snap, isNewBar);
      else
         ManageIgBurstBasket(snap);

      InspectBasket(snap);
      UpdateHud(snap);
      return;
   }
   else if(g_basketDir != 0)
   {
      ResetBasketMemory();
   }

   if(isNewBar)
   {
      bool canEnter = true;
      if(InpManualPause)                                            canEnter = false;
      else if(InpMaxSlPerDay > 0 && g_slToday >= InpMaxSlPerDay)    canEnter = false;
      else if(InpSkipMonday && IsMondayNow())                       canEnter = false;
      else if(g_newsPausedNow)                                      canEnter = false;
      else if(SymbolInfoInteger(_Symbol, SYMBOL_SPREAD) > InpMaxSpreadPoints) canEnter = false;

      if(canEnter)
      {
         if(InpBotMode == MODE_RELICK_RSI_GRID)
            TryEnterRelickGrid();
         else
            TryEnterIgBurst();
      }
   }

   InspectBasket(snap);
   UpdateHud(snap);
}
//+------------------------------------------------------------------+
