//+------------------------------------------------------------------+
//|                                       AuraQuant_Scalp_Test.mq5   |
//|  Pure-Rule M5 Scalp A/B Test EA (XAUUSDc_REAL, Real Ticks)       |
//|  Mode A: Pure Micro-Breakout (Donchian + Fixed SL/TP + TimeStop) |
//|  Mode B: Pure Mean-Reversion (Bollinger -> Midline + Fixed SL)   |
//|  STRICT: No Martingale, No Grid, No ML/LLM, 1 Position Max       |
//+------------------------------------------------------------------+
#property copyright "AuraQuant MT5"
#property version   "1.00"
#property strict

#include <Trade\Trade.mqh>

#define AQ_SCALP_VERSION "Scalp_AB_Pure_1.00"

enum ENUM_SCALP_MODE
{
   SCALP_MODE_A_BREAKOUT = 0, // Mode A: Pure Micro-Breakout (Donchian)
   SCALP_MODE_B_MEAN_REV = 1  // Mode B: Pure Mean-Reversion (Bollinger -> Midline)
};

//--- Inputs: Identity, Mode & Risk
input group "=== Mode, Identity & Risk (Non-Martingale, 1 Position Max) ==="
input ENUM_SCALP_MODE InpScalpMode        = SCALP_MODE_A_BREAKOUT; // Strategy Mode (A=Breakout | B=MeanRev)
input long            InpMagicNumber      = 202651;  // Magic Number (202651=ModeA | 202652=ModeB, separate from S2c2 202628)
input double          InpRiskPercent      = 0.50;    // Risk per trade (% Equity)
input double          InpMaxLotSize       = 10.00;   // Max Lot cap (10.00 for 10k parity test | 0.01 for 1,031 USC)
input double          InpMaxRiskOvershoot = 1.25;    // Hard-reject if MinLot pushes risk > N x target (0=off)

//--- Inputs: Shared Cost & Exit Guardrails
input group "=== Shared Spread, SL/TP Floor & Time-Stop Guardrails ==="
input double          InpMaxSpreadUsd     = 0.50;    // Max absolute entry spread (USD)
input double          InpMaxSpreadSlRatio = 0.10;    // Max entry spread / SL distance ratio (0.10 = 10% of risk)
input int             InpAtrPeriod        = 14;      // M5 ATR period for Fixed SL sizing
input double          InpSlAtrMult        = 1.50;    // Hard Fixed SL = N x M5 ATR14
input double          InpMinSlUsd         = 5.00;    // Min SL floor (USD) -> keeps normal spread <= 10% of SL
input double          InpMaxSlUsd         = 15.00;   // Max SL cap (USD) -> compatible with 0.01 lot on 1,031 USC
input double          InpMinTpUsd         = 5.00;    // Min TP floor (USD) -> keeps normal spread <= 10% of TP
input int             InpTimeStopBars     = 9;       // Time-Stop in closed M5 bars (9 = 45 min, 0=off)
input int             InpCooldownBars     = 1;       // Min clean closed M5 bars after exit before next entry

//--- Inputs: Session Window (UTC / Server Time)
input group "=== Session Window (UTC Server Time) ==="
input int             InpSessionStartHour = 7;       // Entry start hour inclusive (Mode A=7 | Mode B=1)
input int             InpSessionEndHour   = 16;      // Entry end hour exclusive (Mode A=16 | Mode B=20)
input int             InpFlatHour         = 16;      // Force session flat hour (Mode A=16:55 | Mode B=20:45)
input int             InpFlatMinute       = 55;      // Force session flat minute

//--- Inputs: Mode A (Pure Micro-Breakout)
input group "=== Mode A: Pure Micro-Breakout ==="
input int             InpBreakoutLookback = 12;      // Prior closed M5 bars for High/Low box (12 = 60 min)
input double          InpModeARrRatio     = 1.75;    // Fixed TP = RR x SL (1.50 - 2.00)

//--- Inputs: Mode B (Pure Mean-Reversion)
input group "=== Mode B: Pure Bollinger Mean-Reversion ==="
input int             InpBbPeriod         = 20;      // Bollinger Bands period (SMA midline)
input double          InpBbDeviation      = 2.00;    // Bollinger Bands deviation
input bool            InpModeBDynamicMid  = true;    // Also close on bar close if price crosses live Midline

//--- Inputs: Safety & Telemetry
input group "=== Safety & Telemetry ==="
input bool            InpAllowLiveAccount = false;   // Safety gate: blocks Real account unless explicitly true
input bool            InpWriteTradeCsv    = true;    // Write per-trade CSV to Common\Files\
input string          InpRunTag           = "ModeA_10k"; // Filename tag for CSV output
input bool            InpLogEvents        = false;   // Print entry/exit lines (false = faster Strategy Tester)

//--- Runtime Globals
CTrade   g_trade;
int      g_hAtr      = INVALID_HANDLE;
int      g_hBands    = INVALID_HANDLE;
bool     g_isTester  = false;
int      g_csvHandle = INVALID_HANDLE;

datetime g_lastBarTime       = 0;
datetime g_lastExitBarTime   = 0;

// Active position telemetry
ulong    g_posTicket         = 0;
long     g_posId             = 0;
int      g_posDir            = 0;
datetime g_posEntryTime      = 0;
double   g_posEntryPx        = 0.0;
double   g_posEntrySpread    = 0.0;
double   g_posSlDist         = 0.0;
double   g_posTpDist         = 0.0;
double   g_posLot            = 0.0;
int      g_posHeldBars       = 0;
bool     g_pendingClose      = false;
string   g_pendingExitReason = "";
datetime g_nextCloseRetryTs  = 0;

// Summary counters & equity DD tracking
int      g_executedCount     = 0;
int      g_spreadRejectCount = 0;
int      g_tpFloorRejectCnt  = 0;
int      g_riskRejectCount   = 0;
double   g_peakEquity        = 0.0;
double   g_maxEqDdUsd        = 0.0;
double   g_maxEqDdPct        = 0.0;
double   g_tradePnls[];
double   g_totalHoldSec      = 0.0;
double   g_totalSpreadCost   = 0.0;

//+------------------------------------------------------------------+
//| Helpers                                                          |
//+------------------------------------------------------------------+
string ModeTag()
{
   return (InpScalpMode == SCALP_MODE_A_BREAKOUT) ? "ModeA_Breakout" : "ModeB_MeanRev";
}

string SanitizeTag(const string raw)
{
   string out = raw;
   StringReplace(out, "/", "_");
   StringReplace(out, "\\", "_");
   StringReplace(out, ":", "_");
   StringReplace(out, " ", "_");
   return out;
}

bool IsMarketClosedRetcode(uint rc)
{
   return (rc == TRADE_RETCODE_MARKET_CLOSED || rc == TRADE_RETCODE_TRADE_DISABLED);
}

bool IsTransientRetcode(uint rc)
{
   return (rc == TRADE_RETCODE_REQUOTE ||
           rc == TRADE_RETCODE_PRICE_CHANGED ||
           rc == TRADE_RETCODE_PRICE_OFF ||
           rc == TRADE_RETCODE_CONNECTION ||
           rc == TRADE_RETCODE_TIMEOUT ||
           rc == TRADE_RETCODE_FROZEN ||
           rc == TRADE_RETCODE_TOO_MANY_REQUESTS);
}

bool IsTradeSessionOpenNow()
{
   if((ENUM_SYMBOL_TRADE_MODE)SymbolInfoInteger(_Symbol, SYMBOL_TRADE_MODE) == SYMBOL_TRADE_MODE_DISABLED)
      return false;
   MqlDateTime nowDt;
   TimeToStruct(TimeCurrent(), nowDt);
   int nowSec = nowDt.hour * 3600 + nowDt.min * 60 + nowDt.sec;
   datetime fromT = 0, toT = 0;
   bool anySession = false;
   for(uint idx = 0; idx < 8; idx++)
   {
      if(!SymbolInfoSessionTrade(_Symbol, (ENUM_DAY_OF_WEEK)nowDt.day_of_week, idx, fromT, toT))
         break;
      anySession = true;
      int sFrom = (int)(fromT % 86400);
      int sTo   = (int)(toT   % 86400);
      if(sTo == 0) sTo = 86400;
      if(nowSec >= sFrom && nowSec < sTo)
         return true;
   }
   return !anySession;
}

bool IsInEntryWindow(int hour)
{
   if(InpSessionStartHour < InpSessionEndHour)
      return (hour >= InpSessionStartHour && hour < InpSessionEndHour);
   if(InpSessionStartHour > InpSessionEndHour)
      return (hour >= InpSessionStartHour || hour < InpSessionEndHour);
   return true;
}

bool IsPastSessionFlat(const MqlDateTime &dt)
{
   if(InpFlatHour < 0 || InpFlatHour > 23) return false;
   return (dt.hour > InpFlatHour || (dt.hour == InpFlatHour && dt.min >= InpFlatMinute));
}

void UpdateEquityDrawdown()
{
   double eq = AccountInfoDouble(ACCOUNT_EQUITY);
   if(eq <= 0.0) return;
   if(eq > g_peakEquity) g_peakEquity = eq;
   double ddUsd = g_peakEquity - eq;
   if(ddUsd > g_maxEqDdUsd) g_maxEqDdUsd = ddUsd;
   if(g_peakEquity > 0.0)
   {
      double ddPct = (ddUsd / g_peakEquity) * 100.0;
      if(ddPct > g_maxEqDdPct) g_maxEqDdPct = ddPct;
   }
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

double ComputeSafeLot(double slDist, double &outActualRiskPct, bool &outHardRejected)
{
   outActualRiskPct = 0.0;
   outHardRejected  = false;
   if(slDist <= 0.0) return 0.0;

   double equity   = AccountInfoDouble(ACCOUNT_EQUITY);
   double tickSize = SymbolInfoDouble(_Symbol, SYMBOL_TRADE_TICK_SIZE);
   double tickVal  = SymbolInfoDouble(_Symbol, SYMBOL_TRADE_TICK_VALUE);
   double minLot   = SymbolInfoDouble(_Symbol, SYMBOL_VOLUME_MIN);
   double maxLot   = MathMin(SymbolInfoDouble(_Symbol, SYMBOL_VOLUME_MAX), InpMaxLotSize);
   double lotStep  = SymbolInfoDouble(_Symbol, SYMBOL_VOLUME_STEP);
   if(equity <= 0.0 || tickSize <= 0.0 || tickVal <= 0.0 || lotStep <= 0.0) return 0.0;

   double riskMoney  = equity * (InpRiskPercent / 100.0);
   double lossPerLot = (slDist / tickSize) * tickVal;
   if(lossPerLot <= 0.0) return 0.0;

   double rawLot = riskMoney / lossPerLot;
   double lot = MathFloor(rawLot / lotStep) * lotStep;
   if(lot < minLot) lot = minLot;
   if(lot > maxLot) lot = maxLot;
   lot = NormalizeDouble(lot, 2);

   outActualRiskPct = (lot * lossPerLot / equity) * 100.0;
   if(InpMaxRiskOvershoot > 0.0 && outActualRiskPct > InpRiskPercent * InpMaxRiskOvershoot)
   {
      outHardRejected = true;
      return 0.0;
   }
   return lot;
}

double ComputeSpreadCostMoney(double spreadUsd, double lot)
{
   double tickSize = SymbolInfoDouble(_Symbol, SYMBOL_TRADE_TICK_SIZE);
   double tickVal  = SymbolInfoDouble(_Symbol, SYMBOL_TRADE_TICK_VALUE);
   if(tickSize <= 0.0 || tickVal <= 0.0) return 0.0;
   return (spreadUsd / tickSize) * tickVal * lot;
}

void ResetPositionState()
{
   g_posTicket         = 0;
   g_posId             = 0;
   g_posDir            = 0;
   g_posEntryTime      = 0;
   g_posEntryPx        = 0.0;
   g_posEntrySpread    = 0.0;
   g_posSlDist         = 0.0;
   g_posTpDist         = 0.0;
   g_posLot            = 0.0;
   g_posHeldBars       = 0;
   g_pendingClose      = false;
   g_pendingExitReason = "";
   g_nextCloseRetryTs  = 0;
}

bool TryClosePositionSafe(ulong tk, const string reason)
{
   if(!PositionSelectByTicket(tk))
   {
      ResetPositionState();
      return true;
   }

   g_pendingExitReason = reason;
   if(!IsTradeSessionOpenNow())
   {
      g_pendingClose     = true;
      g_nextCloseRetryTs = TimeCurrent() + 60;
      return false;
   }

   for(int attempt = 1; attempt <= 2; attempt++)
   {
      if(g_trade.PositionClose(tk))
      {
         g_pendingClose     = false;
         g_nextCloseRetryTs = 0;
         return true;
      }
      uint rc = g_trade.ResultRetcode();
      if(IsMarketClosedRetcode(rc))
      {
         g_pendingClose     = true;
         g_nextCloseRetryTs = TimeCurrent() + 300;
         return false;
      }
      if(!IsTransientRetcode(rc) || attempt == 2)
      {
         g_pendingClose     = true;
         g_nextCloseRetryTs = TimeCurrent() + 15;
         return false;
      }
      if(!g_isTester) Sleep(100);
   }
   return false;
}

double CalcProfitFactorExcludingTop(const double &pnls[], int dropTopWins)
{
   int n = ArraySize(pnls);
   if(n == 0) return 0.0;

   double wins[];
   double grossLoss = 0.0;
   int wCnt = 0;
   for(int i = 0; i < n; i++)
   {
      if(pnls[i] > 0.0)
      {
         ArrayResize(wins, wCnt + 1);
         wins[wCnt++] = pnls[i];
      }
      else
      {
         grossLoss += MathAbs(pnls[i]);
      }
   }
   if(wCnt == 0) return 0.0;
   ArraySort(wins); // ascending -> largest wins at end
   int keep = MathMax(0, wCnt - dropTopWins);
   double grossWin = 0.0;
   for(int i = 0; i < keep; i++)
      grossWin += wins[i];

   if(grossLoss <= 1e-9) return (grossWin > 0.0) ? 99.99 : 0.0;
   return grossWin / grossLoss;
}

//+------------------------------------------------------------------+
//| Lifecycle                                                        |
//+------------------------------------------------------------------+
int OnInit()
{
   g_isTester = (MQLInfoInteger(MQL_TESTER) != 0);

   if(Period() != PERIOD_M5)
      Print("WARNING: AuraQuant_Scalp_Test is designed for M5 timeframe!");

   g_trade.SetExpertMagicNumber(InpMagicNumber);
   g_trade.SetDeviationInPoints(50);
   g_trade.SetTypeFillingBySymbol(_Symbol);

   g_hAtr   = iATR(_Symbol, PERIOD_CURRENT, InpAtrPeriod);
   g_hBands = iBands(_Symbol, PERIOD_CURRENT, InpBbPeriod, 0, InpBbDeviation, PRICE_CLOSE);
   if(g_hAtr == INVALID_HANDLE || g_hBands == INVALID_HANDLE)
   {
      Print("ERROR: Failed to create indicator handles.");
      return INIT_FAILED;
   }

   g_lastBarTime       = 0;
   g_lastExitBarTime   = 0;
   g_executedCount     = 0;
   g_spreadRejectCount = 0;
   g_tpFloorRejectCnt  = 0;
   g_riskRejectCount   = 0;
   g_peakEquity        = AccountInfoDouble(ACCOUNT_EQUITY);
   g_maxEqDdUsd        = 0.0;
   g_maxEqDdPct        = 0.0;
   g_totalHoldSec      = 0.0;
   g_totalSpreadCost   = 0.0;
   ArrayResize(g_tradePnls, 0);
   ResetPositionState();

   if(InpWriteTradeCsv)
   {
      string fn = StringFormat("aq_scalp_%s_%I64d.csv", SanitizeTag(InpRunTag), InpMagicNumber);
      g_csvHandle = FileOpen(fn, FILE_WRITE | FILE_TXT | FILE_ANSI | FILE_COMMON);
      if(g_csvHandle != INVALID_HANDLE)
      {
         FileWriteString(g_csvHandle,
            "mode,magic,entry_time_utc,exit_time_utc,hold_sec,dir,lot,entry_px,exit_px,entry_spread_usd,sl_dist_usd,tp_dist_usd,spread_cost_money,pnl_money,exit_reason,equity_after\n");
         FileFlush(g_csvHandle);
      }
   }

   return INIT_SUCCEEDED;
}

void OnDeinit(const int reason)
{
   if(g_csvHandle != INVALID_HANDLE)
   {
      FileFlush(g_csvHandle);
      FileClose(g_csvHandle);
      g_csvHandle = INVALID_HANDLE;
   }
   if(g_hAtr   != INVALID_HANDLE) IndicatorRelease(g_hAtr);
   if(g_hBands != INVALID_HANDLE) IndicatorRelease(g_hBands);

   int n = ArraySize(g_tradePnls);
   double pf0 = CalcProfitFactorExcludingTop(g_tradePnls, 0);
   double pf1 = CalcProfitFactorExcludingTop(g_tradePnls, 1);
   double pf2 = CalcProfitFactorExcludingTop(g_tradePnls, 2);
   double avgHoldMin = (n > 0) ? ((g_totalHoldSec / (double)n) / 60.0) : 0.0;

   double netPnl = 0.0, grossWin = 0.0;
   int wins = 0;
   for(int i = 0; i < n; i++)
   {
      netPnl += g_tradePnls[i];
      if(g_tradePnls[i] > 0.0) { wins++; grossWin += g_tradePnls[i]; }
   }
   double wr = (n > 0) ? (100.0 * wins / (double)n) : 0.0;
   double spPctGrossWin = (grossWin > 1e-9) ? (100.0 * g_totalSpreadCost / grossWin) : 0.0;

   PrintFormat("SCALP_SUMMARY|%s|magic=%I64d|trades=%d|wr=%.1f%%|net=%.2f|pf=%.3f|pf_ex1=%.3f|pf_ex2=%.3f|avg_hold=%.1fm|max_eq_dd=%.2f(%.2f%%)|sp_pct_gw=%.1f%%|rej_sp=%d|rej_tp=%d|rej_risk=%d",
               ModeTag(), InpMagicNumber, n, wr, netPnl, pf0, pf1, pf2, avgHoldMin,
               g_maxEqDdUsd, g_maxEqDdPct, spPctGrossWin,
               g_spreadRejectCount, g_tpFloorRejectCnt, g_riskRejectCount);
}

void OnTradeTransaction(const MqlTradeTransaction &trans, const MqlTradeRequest &request, const MqlTradeResult &result)
{
   if(trans.type != TRADE_TRANSACTION_DEAL_ADD || trans.deal == 0)
      return;
   if(!HistoryDealSelect(trans.deal))
      return;

   long magic = HistoryDealGetInteger(trans.deal, DEAL_MAGIC);
   if(magic != InpMagicNumber || HistoryDealGetString(trans.deal, DEAL_SYMBOL) != _Symbol)
      return;

   long entry = HistoryDealGetInteger(trans.deal, DEAL_ENTRY);
   if(entry == DEAL_ENTRY_IN)
   {
      g_posId        = HistoryDealGetInteger(trans.deal, DEAL_POSITION_ID);
      g_posEntryTime = (datetime)HistoryDealGetInteger(trans.deal, DEAL_TIME);
      g_posEntryPx   = HistoryDealGetDouble(trans.deal, DEAL_PRICE);
      g_posLot       = HistoryDealGetDouble(trans.deal, DEAL_VOLUME);
      return;
   }

   if(entry == DEAL_ENTRY_OUT || entry == DEAL_ENTRY_OUT_BY)
   {
      datetime exitTime = (datetime)HistoryDealGetInteger(trans.deal, DEAL_TIME);
      double   exitPx   = HistoryDealGetDouble(trans.deal, DEAL_PRICE);
      double   pnl      = HistoryDealGetDouble(trans.deal, DEAL_PROFIT)
                        + HistoryDealGetDouble(trans.deal, DEAL_SWAP)
                        + HistoryDealGetDouble(trans.deal, DEAL_COMMISSION);
      long     dReason  = HistoryDealGetInteger(trans.deal, DEAL_REASON);

      string exitReason = g_pendingExitReason;
      if(StringLen(exitReason) == 0)
      {
         if(dReason == DEAL_REASON_TP)      exitReason = "TP";
         else if(dReason == DEAL_REASON_SL) exitReason = "SL";
         else if(dReason == DEAL_REASON_SO) exitReason = "STOPOUT";
         else                               exitReason = "OTHER";
      }

      datetime entryTime = (g_posEntryTime > 0) ? g_posEntryTime : exitTime;
      long holdSec = MathMax(0, (long)(exitTime - entryTime));
      double spreadCost = ComputeSpreadCostMoney(g_posEntrySpread, g_posLot);
      double eqAfter = AccountInfoDouble(ACCOUNT_EQUITY);

      int idx = ArraySize(g_tradePnls);
      ArrayResize(g_tradePnls, idx + 1);
      g_tradePnls[idx]   = pnl;
      g_totalHoldSec    += (double)holdSec;
      g_totalSpreadCost += spreadCost;
      UpdateEquityDrawdown();

      if(g_csvHandle != INVALID_HANDLE)
      {
         string line = StringFormat("%s,%I64d,%I64d,%I64d,%I64d,%s,%.2f,%.3f,%.3f,%.4f,%.3f,%.3f,%.4f,%.4f,%s,%.2f\n",
                                    ModeTag(), InpMagicNumber,
                                    (long)entryTime, (long)exitTime, holdSec,
                                    (g_posDir > 0 ? "BUY" : "SELL"),
                                    g_posLot, g_posEntryPx, exitPx,
                                    g_posEntrySpread, g_posSlDist, g_posTpDist,
                                    spreadCost, pnl, exitReason, eqAfter);
         FileWriteString(g_csvHandle, line);
      }

      if(InpLogEvents)
      {
         PrintFormat("SCALP_EXIT|%s|%s|%s|hold=%I64ds|pnl=%+.2f|sp=%.3f|sl=%.2f|tp=%.2f|why=%s",
                     ModeTag(), TimeToString(exitTime, TIME_DATE|TIME_MINUTES),
                     (g_posDir > 0 ? "BUY" : "SELL"), holdSec, pnl,
                     g_posEntrySpread, g_posSlDist, g_posTpDist, exitReason);
      }

      g_lastExitBarTime = iTime(_Symbol, PERIOD_CURRENT, 0);
      ResetPositionState();
   }
}

//+------------------------------------------------------------------+
//| Open Position Management (Strictly Closed bar1 on OnNewBar)      |
//+------------------------------------------------------------------+
void ManageOpenPositionOnNewBar(const MqlRates &bar1, double bbMid1)
{
   ulong tk = 0;
   if(!HasOurPosition(tk))
   {
      if(g_posTicket != 0 || g_pendingClose)
         ResetPositionState();
      return;
   }
   if(!PositionSelectByTicket(tk)) return;

   g_posTicket = tk;
   g_posHeldBars++;

   MqlDateTime dt1;
   TimeToStruct(bar1.time, dt1);

   // 1. Session Flat cutoff
   if(g_pendingClose || IsPastSessionFlat(dt1))
   {
      TryClosePositionSafe(tk, g_pendingClose ? "PENDING_CLOSE" : "SESSION_FLAT");
      return;
   }

   // 2. Time-Stop (fast scalp exit)
   if(InpTimeStopBars > 0 && g_posHeldBars >= InpTimeStopBars)
   {
      TryClosePositionSafe(tk, "TIME_STOP");
      return;
   }

   // 3. Mode B Dynamic Midline Exit on bar close (in addition to broker-side fixed Midline TP)
   if(InpScalpMode == SCALP_MODE_B_MEAN_REV && InpModeBDynamicMid && bbMid1 > 0.0)
   {
      long pType = PositionGetInteger(POSITION_TYPE);
      if((pType == POSITION_TYPE_BUY  && bar1.close >= bbMid1) ||
         (pType == POSITION_TYPE_SELL && bar1.close <= bbMid1))
      {
         TryClosePositionSafe(tk, "MIDLINE_CLOSE");
         return;
      }
   }
}

//+------------------------------------------------------------------+
//| Main Tick Handler                                                |
//+------------------------------------------------------------------+
void OnTick()
{
   if(g_posTicket != 0)
      UpdateEquityDrawdown();

   // Retry any deferred Market-Closed close
   if(g_pendingClose && TimeCurrent() >= g_nextCloseRetryTs)
   {
      ulong pendTk = 0;
      if(HasOurPosition(pendTk))
         TryClosePositionSafe(pendTk, "REOPEN_CLOSE");
      else
         ResetPositionState();
   }

   // Strictly OnNewBar execution for all signal & bar-exit logic
   datetime bar0Time = iTime(_Symbol, PERIOD_CURRENT, 0);
   if(bar0Time == 0 || bar0Time == g_lastBarTime)
      return;
   g_lastBarTime = bar0Time;

   MqlRates r1[1];
   if(CopyRates(_Symbol, PERIOD_CURRENT, 1, 1, r1) != 1)
      return;
   MqlRates bar1 = r1[0];

   double bAtr[1], bMid[1], bUp[1], bLo[1];
   if(CopyBuffer(g_hAtr,   0, 1, 1, bAtr) != 1) return;
   if(CopyBuffer(g_hBands, 0, 1, 1, bMid) != 1) return;
   if(CopyBuffer(g_hBands, 1, 1, 1, bUp)  != 1) return;
   if(CopyBuffer(g_hBands, 2, 1, 1, bLo)  != 1) return;

   double atr1   = bAtr[0];
   double bbMid1 = bMid[0];
   double bbUp1  = bUp[0];
   double bbLo1  = bLo[0];
   if(atr1 <= 0.0 || !MathIsValidNumber(atr1) || !MathIsValidNumber(bbMid1))
      return;

   // 1. Manage existing position first
   ManageOpenPositionOnNewBar(bar1, bbMid1);

   // 2. Demo/Tester-only Live safety gate
   if(!g_isTester && !InpAllowLiveAccount && AccountInfoInteger(ACCOUNT_TRADE_MODE) == ACCOUNT_TRADE_MODE_REAL)
      return;
   if(!g_isTester && (TerminalInfoInteger(TERMINAL_TRADE_ALLOWED) == 0 || MQLInfoInteger(MQL_TRADE_ALLOWED) == 0))
      return;

   // 3. Strict 1 position max + Cooldown check
   ulong activeTk = 0;
   if(HasOurPosition(activeTk))
      return;

   if(g_lastExitBarTime > 0 && InpCooldownBars > 0)
   {
      datetime minNextSignalBar = g_lastExitBarTime + (datetime)(InpCooldownBars * PeriodSeconds(PERIOD_CURRENT));
      if(bar1.time < minNextSignalBar)
         return;
   }

   // 4. Session entry window check (based on closed bar1 UTC hour)
   MqlDateTime dt1;
   TimeToStruct(bar1.time, dt1);
   if(!IsInEntryWindow(dt1.hour))
      return;

   // 5. Pure Mode A or Pure Mode B Signal Evaluation (Zero extra filters)
   int direction = 0;
   if(InpScalpMode == SCALP_MODE_A_BREAKOUT)
   {
      double hiBuf[], loBuf[];
      if(CopyHigh(_Symbol, PERIOD_CURRENT, 2, InpBreakoutLookback, hiBuf) != InpBreakoutLookback) return;
      if(CopyLow(_Symbol,  PERIOD_CURRENT, 2, InpBreakoutLookback, loBuf) != InpBreakoutLookback) return;
      int maxIdx = ArrayMaximum(hiBuf);
      int minIdx = ArrayMinimum(loBuf);
      if(maxIdx < 0 || minIdx < 0) return;
      double boxHi = hiBuf[maxIdx];
      double boxLo = loBuf[minIdx];

      if(bar1.close > boxHi)      direction =  1;
      else if(bar1.close < boxLo) direction = -1;
   }
   else // SCALP_MODE_B_MEAN_REV
   {
      if(bar1.close < bbLo1)      direction =  1;
      else if(bar1.close > bbUp1) direction = -1;
   }

   if(direction == 0)
      return;

   if(!IsTradeSessionOpenNow())
      return;

   // 6. Real-Time Spread & SL/TP Guardrails
   double ask = SymbolInfoDouble(_Symbol, SYMBOL_ASK);
   double bid = SymbolInfoDouble(_Symbol, SYMBOL_BID);
   if(ask <= 0.0 || bid <= 0.0 || ask < bid) return;

   double spreadUsd = ask - bid;
   double slDist    = MathMax(InpMinSlUsd, MathMin(InpMaxSlUsd, InpSlAtrMult * atr1));

   if(spreadUsd > InpMaxSpreadUsd || (InpMaxSpreadSlRatio > 0.0 && spreadUsd > InpMaxSpreadSlRatio * slDist))
   {
      g_spreadRejectCount++;
      return;
   }

   double entryPx = (direction > 0) ? ask : bid;
   double slPx    = NormalizeDouble((direction > 0) ? (entryPx - slDist) : (entryPx + slDist), _Digits);
   double tpPx    = 0.0;
   double tpDist  = 0.0;

   if(InpScalpMode == SCALP_MODE_A_BREAKOUT)
   {
      tpDist = InpModeARrRatio * slDist;
      tpPx   = NormalizeDouble((direction > 0) ? (entryPx + tpDist) : (entryPx - tpDist), _Digits);
   }
   else
   {
      tpPx   = NormalizeDouble(bbMid1, _Digits);
      tpDist = (direction > 0) ? (tpPx - entryPx) : (entryPx - tpPx);
   }

   double minStop = (double)MathMax(SymbolInfoInteger(_Symbol, SYMBOL_TRADE_STOPS_LEVEL),
                                    SymbolInfoInteger(_Symbol, SYMBOL_TRADE_FREEZE_LEVEL)) * _Point;
   if(tpDist < InpMinTpUsd || tpDist <= minStop + _Point || slDist <= minStop + _Point)
   {
      g_tpFloorRejectCnt++;
      return;
   }

   // 7. Non-Martingale Fixed-Fractional Safe Lot Sizing
   double actualRiskPct = 0.0;
   bool   hardRejected  = false;
   double lot = ComputeSafeLot(slDist, actualRiskPct, hardRejected);
   if(lot <= 0.0)
   {
      if(hardRejected) g_riskRejectCount++;
      return;
   }

   // Pre-populate telemetry before order call so synchronous OnTradeTransaction always sees complete metadata
   g_posDir            = direction;
   g_posEntryTime      = TimeCurrent();
   g_posEntryPx        = entryPx;
   g_posEntrySpread    = spreadUsd;
   g_posSlDist         = slDist;
   g_posTpDist         = tpDist;
   g_posLot            = lot;
   g_posHeldBars       = 0;
   g_pendingClose      = false;
   g_pendingExitReason = "";

   string comment = (InpScalpMode == SCALP_MODE_A_BREAKOUT) ? "AQ_ScalpA" : "AQ_ScalpB";
   bool ok = (direction > 0)
             ? g_trade.Buy(lot, _Symbol, 0.0, slPx, tpPx, comment)
             : g_trade.Sell(lot, _Symbol, 0.0, slPx, tpPx, comment);

   if(ok)
   {
      g_executedCount++;
      ulong newTk = 0;
      if(HasOurPosition(newTk))
         g_posTicket = newTk;

      if(InpLogEvents)
      {
         PrintFormat("SCALP_ENTRY|%s|%s|%s|lot=%.2f|px=%.3f|sl=%.3f(%.2f)|tp=%.3f(%.2f)|sp=%.3f|risk=%.2f%%",
                     ModeTag(), TimeToString(bar0Time, TIME_DATE|TIME_MINUTES),
                     (direction > 0 ? "BUY" : "SELL"), lot, g_posEntryPx, slPx, slDist, tpPx, tpDist, spreadUsd, actualRiskPct);
      }
   }
   else
   {
      ResetPositionState();
   }
}
//+------------------------------------------------------------------+
