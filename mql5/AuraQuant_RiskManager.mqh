//+------------------------------------------------------------------+
//|                                       AuraQuant_RiskManager.mqh  |
//|  Hard-Reject Lot Sizing, Cost-Adjusted BE + Freeze/Stops Guard,  |
//|  Portfolio Open-Risk & Currency Correlation Caps, Real Daily P/L |
//+------------------------------------------------------------------+
#ifndef __AURAQUANT_RISK_MANAGER_MQH__
#define __AURAQUANT_RISK_MANAGER_MQH__

#include <Trade\Trade.mqh>

//+------------------------------------------------------------------+
//| 1. Exact Risk Money & Hard-Reject Min-Lot Guard                  |
//+------------------------------------------------------------------+
double AQ_CalcPositionRiskAmount(const string sym, const double lots, const double stopDist)
{
   if(lots <= 0.0 || stopDist <= 0.0)
      return 0.0;

   double tickSize  = SymbolInfoDouble(sym, SYMBOL_TRADE_TICK_SIZE);
   double tickValue = SymbolInfoDouble(sym, SYMBOL_TRADE_TICK_VALUE);
   if(tickSize <= 0.0 || tickValue <= 0.0)
      return 0.0;

   double ticks = stopDist / tickSize;
   return ticks * tickValue * lots;
}

double AQ_ComputeSafeLot(const string sym,
                         const double targetRiskPct,
                         const double maxRiskOvershootMult,
                         const double maxLotSize,
                         const double entryPrice,
                         const double slPrice,
                         double &outActualRiskPct)
{
   outActualRiskPct = 0.0;
   double stopDist  = MathAbs(entryPrice - slPrice);
   double tickSize  = SymbolInfoDouble(sym, SYMBOL_TRADE_TICK_SIZE);
   double tickValue = SymbolInfoDouble(sym, SYMBOL_TRADE_TICK_VALUE);
   double equity    = AccountInfoDouble(ACCOUNT_EQUITY);

   double step   = MathMax(SymbolInfoDouble(sym, SYMBOL_VOLUME_STEP), 0.01);
   double minLot = SymbolInfoDouble(sym, SYMBOL_VOLUME_MIN);
   double maxLot = MathMin(SymbolInfoDouble(sym, SYMBOL_VOLUME_MAX), maxLotSize);

   if(stopDist <= 0.0 || tickSize <= 0.0 || tickValue <= 0.0 || equity <= 0.0 || targetRiskPct <= 0.0)
      return 0.0;

   double riskAmount = equity * (targetRiskPct / 100.0);
   double ticks      = stopDist / tickSize;
   double lossPerLot = MathMax(ticks * tickValue, 1e-9);
   double rawLot     = riskAmount / lossPerLot;

   double q = MathFloor((rawLot / step) + 1e-9) * step;
   q = MathMax(minLot, MathMin(maxLot, q));
   q = NormalizeDouble(q, 2);

   outActualRiskPct = ((q * lossPerLot) / equity) * 100.0;

   // Hard-Reject: never silently risk 2x-10x on a small account due to minLot (0.01) clamping
   if(maxRiskOvershootMult > 0.0 && outActualRiskPct > (targetRiskPct * maxRiskOvershootMult))
      return 0.0;

   return q;
}

//+------------------------------------------------------------------+
//| 2. Cross-Chart Portfolio Open Risk & Currency Correlation Caps   |
//+------------------------------------------------------------------+
bool AQ_IsPositionAtOrAboveBE(const long posType, const double openPx, const double curSl)
{
   if(curSl <= 0.0)
      return false;
   return (posType == POSITION_TYPE_BUY) ? (curSl >= openPx) : (curSl <= openPx);
}

double AQ_CalcPortfolioOpenRiskPct(const long magic)
{
   double equity = AccountInfoDouble(ACCOUNT_EQUITY);
   if(equity <= 0.0)
      return 0.0;

   double totalRiskMoney = 0.0;
   int total = PositionsTotal();
   for(int i = 0; i < total; i++)
   {
      ulong ticket = PositionGetTicket(i);
      if(ticket == 0) continue;
      if(PositionGetInteger(POSITION_MAGIC) != magic) continue;

      long   pType  = PositionGetInteger(POSITION_TYPE);
      double openPx = PositionGetDouble(POSITION_PRICE_OPEN);
      double curSl  = PositionGetDouble(POSITION_SL);
      if(AQ_IsPositionAtOrAboveBE(pType, openPx, curSl))
         continue;

      string sym = PositionGetString(POSITION_SYMBOL);
      double vol = PositionGetDouble(POSITION_VOLUME);
      double pt  = SymbolInfoDouble(sym, SYMBOL_POINT);
      double remDist = (curSl > 0.0)
                       ? MathAbs(openPx - curSl)
                       : MathMax(openPx * 0.01, pt * 200.0);

      totalRiskMoney += AQ_CalcPositionRiskAmount(sym, vol, remDist);
   }

   return (totalRiskMoney / equity) * 100.0;
}

void AQ_ExtractSymbolCurrencies(const string sym, string &outBase, string &outQuote)
{
   outBase  = SymbolInfoString(sym, SYMBOL_CURRENCY_BASE);
   outQuote = SymbolInfoString(sym, SYMBOL_CURRENCY_PROFIT);
   StringToUpper(outBase);
   StringToUpper(outQuote);

   if(StringLen(outBase) < 3 && StringLen(sym) >= 6)
   {
      outBase = StringSubstr(sym, 0, 3);
      StringToUpper(outBase);
   }
   if(StringLen(outQuote) < 3 && StringLen(sym) >= 6)
   {
      outQuote = StringSubstr(sym, 3, 3);
      StringToUpper(outQuote);
   }
   if(outBase == "GOLD") outBase = "XAU";
   if(outBase == "SILVER") outBase = "XAG";
}

bool AQ_IsTrackedCurrency(const string cur)
{
   return (cur == "USD" || cur == "EUR" || cur == "GBP" || cur == "JPY" ||
           cur == "AUD" || cur == "CAD" || cur == "CHF" || cur == "NZD" ||
           cur == "XAU" || cur == "XAG" || cur == "BTC");
}

int AQ_CountCorrelatedCurrencyExposure(const long magic,
                                       const string candSym,
                                       const int candDir,
                                       string &outBlockingCur)
{
   outBlockingCur = "";
   if(candDir == 0)
      return 0;

   string cBase = "", cQuote = "";
   AQ_ExtractSymbolCurrencies(candSym, cBase, cQuote);

   int baseCount  = 0;
   int quoteCount = 0;

   int total = PositionsTotal();
   for(int i = 0; i < total; i++)
   {
      ulong ticket = PositionGetTicket(i);
      if(ticket == 0) continue;
      if(PositionGetInteger(POSITION_MAGIC) != magic) continue;

      long   pType  = PositionGetInteger(POSITION_TYPE);
      double openPx = PositionGetDouble(POSITION_PRICE_OPEN);
      double curSl  = PositionGetDouble(POSITION_SL);
      if(AQ_IsPositionAtOrAboveBE(pType, openPx, curSl))
         continue;

      string pSym = PositionGetString(POSITION_SYMBOL);
      int    pDir = (pType == POSITION_TYPE_BUY) ? 1 : -1;
      string pBase = "", pQuote = "";
      AQ_ExtractSymbolCurrencies(pSym, pBase, pQuote);

      // Candidate exposure: base gets +candDir, quote gets -candDir
      // Open pos exposure:  pBase gets +pDir,   pQuote gets -pDir
      if(AQ_IsTrackedCurrency(cBase))
      {
         int matchExp = (pBase == cBase) ? pDir : ((pQuote == cBase) ? -pDir : 0);
         if(matchExp == candDir)
            baseCount++;
      }
      if(AQ_IsTrackedCurrency(cQuote) && cQuote != cBase)
      {
         int matchExp = (pBase == cQuote) ? pDir : ((pQuote == cQuote) ? -pDir : 0);
         if(matchExp == -candDir)
            quoteCount++;
      }
   }

   if(quoteCount >= baseCount && quoteCount > 0)
   {
      outBlockingCur = cQuote;
      return quoteCount;
   }
   if(baseCount > 0)
   {
      outBlockingCur = cBase;
      return baseCount;
   }
   return 0;
}

string AQ_EntryLockGvName(const long login, const long magic)
{
   long lTail = (login >= 0) ? (login % 1000000) : 0;
   long mTail = (magic >= 0) ? (magic % 10000) : 0;
   return StringFormat("AQ_ELOCK_%I64d_%I64d", lTail, mTail);
}

bool AQ_TryAcquirePortfolioEntryLock(const long login, const long magic, const int ttlSec = 6)
{
   if(MQLInfoInteger(MQL_TESTER) != 0)
      return true;

   string gv = AQ_EntryLockGvName(login, magic);
   for(int attempt = 0; attempt < 8; attempt++)
   {
      double nowSec = (double)TimeLocal();
      if(!GlobalVariableCheck(gv))
         GlobalVariableSet(gv, 0.0);

      double curExp = GlobalVariableGet(gv);
      if(curExp <= nowSec)
      {
         if(GlobalVariableSetOnCondition(gv, nowSec + (double)ttlSec, curExp))
            return true;
      }
      Sleep(150);
   }
   return false;
}

void AQ_ReleasePortfolioEntryLock(const long login, const long magic)
{
   if(MQLInfoInteger(MQL_TESTER) != 0)
      return;
   string gv = AQ_EntryLockGvName(login, magic);
   if(GlobalVariableCheck(gv))
      GlobalVariableSet(gv, 0.0);
}

//+------------------------------------------------------------------+
//| 3. Cost-Adjusted BE Offset & Freeze/Stops-Safe PositionModify    |
//+------------------------------------------------------------------+
double AQ_ComputePositionCostOffsetPrice(const ulong ticket,
                                         const string sym,
                                         const double vol,
                                         const double swapVal)
{
   double pt = SymbolInfoDouble(sym, SYMBOL_POINT);
   double minBuf = 3.0 * pt;
   if(vol <= 0.0 || pt <= 0.0)
      return minBuf;

   double tickSize  = SymbolInfoDouble(sym, SYMBOL_TRADE_TICK_SIZE);
   double tickValue = SymbolInfoDouble(sym, SYMBOL_TRADE_TICK_VALUE);
   if(tickSize <= 0.0 || tickValue <= 0.0)
      return minBuf;

   double entryComm = 0.0;
   if(PositionSelectByTicket(ticket))
   {
      long posId = PositionGetInteger(POSITION_IDENTIFIER);
      if(posId > 0 && HistorySelectByPosition(posId))
      {
         int dTotal = HistoryDealsTotal();
         for(int i = 0; i < dTotal; i++)
         {
            ulong dTkt = HistoryDealGetTicket(i);
            if(dTkt == 0) continue;
            entryComm += HistoryDealGetDouble(dTkt, DEAL_COMMISSION)
                       + HistoryDealGetDouble(dTkt, DEAL_FEE);
         }
      }
   }

   // Include entry commission/fee (x2 if half-turn charged at open; 0 on spread-only Cent accounts) + negative swap
   double totalNegCost = 0.0;
   if(entryComm < 0.0)
      totalNegCost += MathAbs(entryComm) * 2.0;
   if(swapVal < 0.0)
      totalNegCost += MathAbs(swapVal);

   if(totalNegCost <= 0.0)
      return minBuf;

   double ticksNeeded = totalNegCost / MathMax(vol * tickValue, 1e-9);
   double priceOffset = ticksNeeded * tickSize + 2.0 * pt;
   return MathMax(minBuf, priceOffset);
}

bool AQ_SafeModifyPositionSL(CTrade &trade,
                             const ulong ticket,
                             const string sym,
                             const long posType,
                             const double desiredSl,
                             const double curSl,
                             const double curTp,
                             const int maxRetries = 2)
{
   int    digits   = (int)SymbolInfoInteger(sym, SYMBOL_DIGITS);
   double pt       = SymbolInfoDouble(sym, SYMBOL_POINT);
   double stopsPts = (double)SymbolInfoInteger(sym, SYMBOL_TRADE_STOPS_LEVEL);
   double frzPts   = (double)SymbolInfoInteger(sym, SYMBOL_TRADE_FREEZE_LEVEL);

   double stopsBuf  = MathMax((stopsPts + 3.0) * pt, 5.0 * pt);
   double freezeBuf = (frzPts > 0.0) ? ((frzPts + 2.0) * pt) : 0.0;
   bool   isBuy     = (posType == POSITION_TYPE_BUY);
   double normSl    = NormalizeDouble(desiredSl, digits);

   for(int attempt = 0; attempt <= maxRetries; attempt++)
   {
      double bid    = SymbolInfoDouble(sym, SYMBOL_BID);
      double ask    = SymbolInfoDouble(sym, SYMBOL_ASK);
      double exitPx = isBuy ? bid : ask;
      if(exitPx <= 0.0)
         return false;

      // Broker Freeze Level guard: do not modify if current SL/TP is frozen near live price
      if(freezeBuf > 0.0)
      {
         if(curSl > 0.0 && MathAbs(exitPx - curSl) <= freezeBuf)
            return false;
         if(curTp > 0.0 && MathAbs(exitPx - curTp) <= freezeBuf)
            return false;
      }

      // Broker Stops Level guard: clamp desired SL safely behind live market price
      double slLimit = NormalizeDouble(isBuy ? (exitPx - stopsBuf) : (exitPx + stopsBuf), digits);
      double adjSl   = isBuy ? MathMin(normSl, slLimit) : MathMax(normSl, slLimit);
      adjSl          = NormalizeDouble(adjSl, digits);

      bool tighter = isBuy ? (curSl <= 0.0 || adjSl > curSl + 2.0 * pt)
                           : (curSl <= 0.0 || adjSl < curSl - 2.0 * pt);
      if(!tighter)
         return false;

      if(trade.PositionModify(ticket, adjSl, curTp))
         return true;

      uint rc = trade.ResultRetcode();
      if(rc == TRADE_RETCODE_NO_CHANGES)
         return true;

      bool retryable = (rc == TRADE_RETCODE_REQUOTE ||
                        rc == TRADE_RETCODE_PRICE_CHANGED ||
                        rc == TRADE_RETCODE_PRICE_OFF ||
                        rc == TRADE_RETCODE_CONNECTION ||
                        rc == TRADE_RETCODE_TIMEOUT);
      if(!retryable || attempt >= maxRetries)
      {
         PrintFormat("AuraQuant v5.17 PositionModify Warning [%s #%I64u]: SL=%.*f failed | rc=%u (%s)",
                     sym, ticket, digits, adjSl, rc, trade.ResultRetcodeDescription());
         return false;
      }
      Sleep(120);
   }
   return false;
}

//+------------------------------------------------------------------+
//| 4. Ground-Truth Daily P/L (%) from MT5 History + Live Floating   |
//+------------------------------------------------------------------+
double AQ_ComputeRealDailyPnlPct(const long magic, const double fallbackDayStartEq)
{
   double equity = AccountInfoDouble(ACCOUNT_EQUITY);
   if(equity <= 0.0)
      return 0.0;

   if(MQLInfoInteger(MQL_TESTER) != 0)
   {
      if(fallbackDayStartEq <= 0.0) return 0.0;
      return ((equity - fallbackDayStartEq) / fallbackDayStartEq) * 100.0;
   }

   // Compute start of current broker-server day for consistent HistorySelect window
   MqlDateTime sdt;
   TimeToStruct(TimeCurrent(), sdt);
   sdt.hour = 0; sdt.min = 0; sdt.sec = 0;
   datetime dayStartSrv = StructToTime(sdt);
   datetime dayEndSrv   = TimeCurrent() + 3600;

   double realizedToday = 0.0;
   if(HistorySelect(dayStartSrv - 86400, dayEndSrv))
   {
      // Collect position IDs opened by this EA (handles manual close where out-deal magic == 0)
      long botPosIds[];
      int  botPosCnt = 0;
      int  dTotal    = HistoryDealsTotal();
      for(int i = 0; i < dTotal; i++)
      {
         ulong tkt = HistoryDealGetTicket(i);
         if(tkt == 0) continue;
         if(HistoryDealGetInteger(tkt, DEAL_MAGIC) == magic &&
            HistoryDealGetInteger(tkt, DEAL_ENTRY) == DEAL_ENTRY_IN)
         {
            long pid = HistoryDealGetInteger(tkt, DEAL_POSITION_ID);
            if(pid > 0)
            {
               ArrayResize(botPosIds, botPosCnt + 1);
               botPosIds[botPosCnt++] = pid;
            }
         }
      }

      for(int i = 0; i < dTotal; i++)
      {
         ulong tkt = HistoryDealGetTicket(i);
         if(tkt == 0) continue;
         datetime dTime = (datetime)HistoryDealGetInteger(tkt, DEAL_TIME);
         if(dTime < dayStartSrv) continue;

         long dType = HistoryDealGetInteger(tkt, DEAL_TYPE);
         if(dType != DEAL_TYPE_BUY && dType != DEAL_TYPE_SELL) continue;

         long dEntry = HistoryDealGetInteger(tkt, DEAL_ENTRY);
         if(dEntry != DEAL_ENTRY_OUT && dEntry != DEAL_ENTRY_INOUT) continue;

         bool belongs = (HistoryDealGetInteger(tkt, DEAL_MAGIC) == magic);
         if(!belongs)
         {
            long pid = HistoryDealGetInteger(tkt, DEAL_POSITION_ID);
            for(int k = 0; k < botPosCnt; k++)
            {
               if(botPosIds[k] == pid) { belongs = true; break; }
            }
         }
         if(!belongs) continue;

         realizedToday += HistoryDealGetDouble(tkt, DEAL_PROFIT)
                        + HistoryDealGetDouble(tkt, DEAL_SWAP)
                        + HistoryDealGetDouble(tkt, DEAL_COMMISSION)
                        + HistoryDealGetDouble(tkt, DEAL_FEE);
      }
   }

   double floatingNow = 0.0;
   int pTotal = PositionsTotal();
   for(int i = 0; i < pTotal; i++)
   {
      ulong tkt = PositionGetTicket(i);
      if(tkt == 0) continue;
      if(PositionGetInteger(POSITION_MAGIC) != magic) continue;
      floatingNow += PositionGetDouble(POSITION_PROFIT) + PositionGetDouble(POSITION_SWAP);
   }

   double totalTodayPnl = realizedToday + floatingNow;
   double inferredBase  = equity - totalTodayPnl;
   double denom         = (inferredBase > 0.0) ? inferredBase : fallbackDayStartEq;
   if(denom <= 0.0)
      return 0.0;

   return (totalTodayPnl / denom) * 100.0;
}

//+------------------------------------------------------------------+
//| 5. Friday Weekend Gap Guard (Broker-Agnostic UTC via TimeGMT)    |
//+------------------------------------------------------------------+
datetime AQ_NowUtcSafe()
{
   // In Strategy Tester TimeGMT() mirrors simulated server time; on live/demo TimeGMT() is true UTC
   return (MQLInfoInteger(MQL_TESTER) != 0) ? TimeCurrent() : TimeGMT();
}

bool AQ_IsWeekendEntryBlocked(const bool enabled, const int fridayBlockHourUtc)
{
   if(!enabled)
      return false;
   MqlDateTime udt;
   TimeToStruct(AQ_NowUtcSafe(), udt);
   if(udt.day_of_week == 5 && udt.hour >= fridayBlockHourUtc)
      return true;
   if(udt.day_of_week == 6)
      return true;
   return false;
}

bool AQ_IsWeekendForceCloseTime(const bool enabled, const int fridayCloseHourUtc, const int fridayCloseMinUtc)
{
   if(!enabled)
      return false;
   MqlDateTime udt;
   TimeToStruct(AQ_NowUtcSafe(), udt);
   if(udt.day_of_week == 5)
   {
      if(udt.hour > fridayCloseHourUtc || (udt.hour == fridayCloseHourUtc && udt.min >= fridayCloseMinUtc))
         return true;
   }
   return false;
}

#endif // __AURAQUANT_RISK_MANAGER_MQH__
