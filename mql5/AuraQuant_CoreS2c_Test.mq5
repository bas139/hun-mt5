//+------------------------------------------------------------------+
//|                                     AuraQuant_CoreS2c_Test.mq5   |
//|  Pure Rule-Based Core Strategy S2c (NO ML, NO Gemini, NO PA Lib) |
//|  Asian Compression Box ORB (00:00-06:45) + EOD Flat (20:45)      |
//|  Switchable: S2c1 (EOD Only) vs S2c2 (OnNewBar Trail 2.5ATR+EOD) |
//|  100% 1:1 Parity with src/backtest/core_strategies.py            |
//+------------------------------------------------------------------+
#property copyright "AuraQuant MT5"
#property version   "1.00"
#property strict

#include <Trade\Trade.mqh>

//--- Inputs (Locked textbook defaults matching Python Train-Only S2c1 / S2c2)
input group "=== Core S2c Risk & Mode Switch ==="
input double InpRiskPercent          = 0.50;   // Risk per trade (% Equity)
input double InpMaxLotSize           = 10.00;  // Max Lot cap (10.00 for 10k USC test)
input double InpMaxRiskOvershootMult = 1.25;   // Hard-reject if MinLot pushes risk > N x target (0=off)
input bool   InpUseChandelierTrail   = false;  // false = S2c1 (EOD Only) | true = S2c2 (Trail 2.5ATR + EOD)
input long   InpMagicNumber          = 202623; // Magic Number (S2c Test)

input group "=== Core S2c Box, Session & Exit Rules (Exact Python Parity) ==="
input int    InpAsianEndHourExcl     = 7;      // Asian Box covers hours 0 .. (N-1), i.e. 00:00-06:45
input int    InpMinAsianBars         = 16;     // Minimum closed M15 bars in Asian Box (4h)
input int    InpEntryStartHour       = 7;      // Entry window start hour (inclusive)
input int    InpEntryEndHour         = 15;     // Entry window end hour (inclusive)
input double InpMinBoxH1Atr          = 0.60;   // Min Box Width (x H1 ATR14)
input double InpMaxBoxH1Atr          = 2.50;   // Max Box Width (x H1 ATR14)
input double InpMinSlAtr             = 1.50;   // Minimum SL (x M15 ATR14)
input double InpMaxSlAtr             = 2.50;   // Maximum SL (x M15 ATR14)
input double InpTrailStartR          = 1.00;   // S2c2: Activate Chandelier Trail after +R peak
input double InpTrailAtrMult         = 2.50;   // S2c2: Chandelier Trail distance (x M15 ATR14)
input int    InpEodFlatHour          = 20;     // Close all positions at EOD hour (bar1 time >= HH:MM)
input int    InpEodFlatMinute        = 45;     // Close all positions at EOD minute
input int    InpMaxHoldBars          = 64;     // Safety time stop in M15 bars
input bool   InpLogParityEvents      = true;   // Print exact entry/exit lines for Parity check

//--- Globals
CTrade   g_trade;
int      g_hAtr14   = INVALID_HANDLE;
int      g_hH1Ema20 = INVALID_HANDLE;
int      g_hH1Ema50 = INVALID_HANDLE;
int      g_hH1Atr14 = INVALID_HANDLE;

datetime g_lastBarTime     = 0;
datetime g_lastExitBarTime = 0;
long     g_lastTradedDay   = -1;

ulong    g_posTicket       = 0;
double   g_posInitSlDist   = 0.0;
double   g_posPeakFav      = 0.0;
int      g_posHeldBars     = 0;

//+------------------------------------------------------------------+
//| Safe Lot Sizing (with Hard-Reject Overshoot Guard)               |
//+------------------------------------------------------------------+
double ComputeSafeLot(double slDist)
{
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

   double actualRiskPct = (lot * lossPerLot / equity) * 100.0;
   if(InpMaxRiskOvershootMult > 0.0 && actualRiskPct > InpRiskPercent * InpMaxRiskOvershootMult)
      return 0.0;

   return lot;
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
//| Reconstruct Exact Asian Session Box for Day `targetDay`          |
//+------------------------------------------------------------------+
bool ComputeAsianBoxForDay(long targetDay, double &outHi, double &outLo, int &outCnt)
{
   outHi  = -1e18;
   outLo  =  1e18;
   outCnt = 0;

   // Scan up to 96 closed M15 bars (24h) — stateless & restart-safe
   MqlRates hist[];
   int copied = CopyRates(_Symbol, PERIOD_CURRENT, 1, 96, hist);
   if(copied <= 0) return false;

   for(int i = 0; i < copied; i++)
   {
      long d = (long)(hist[i].time / 86400);
      if(d != targetDay) continue;
      MqlDateTime dt;
      TimeToStruct(hist[i].time, dt);
      if(dt.hour < InpAsianEndHourExcl)
      {
         if(hist[i].high > outHi) outHi = hist[i].high;
         if(hist[i].low  < outLo) outLo = hist[i].low;
         outCnt++;
      }
   }
   return (outCnt >= InpMinAsianBars && outHi > outLo);
}

//+------------------------------------------------------------------+
//| Initialization                                                   |
//+------------------------------------------------------------------+
int OnInit()
{
   if(Period() != PERIOD_M15)
      Print("WARNING: AuraQuant_CoreS2c_Test is designed for M15!");

   g_trade.SetExpertMagicNumber(InpMagicNumber);
   g_trade.SetDeviationInPoints(30);
   g_trade.SetTypeFillingBySymbol(_Symbol);

   g_hAtr14   = iATR(_Symbol, PERIOD_CURRENT, 14);
   g_hH1Ema20 = iMA(_Symbol, PERIOD_H1, 20, 0, MODE_EMA, PRICE_CLOSE);
   g_hH1Ema50 = iMA(_Symbol, PERIOD_H1, 50, 0, MODE_EMA, PRICE_CLOSE);
   g_hH1Atr14 = iATR(_Symbol, PERIOD_H1, 14);

   if(g_hAtr14 == INVALID_HANDLE || g_hH1Ema20 == INVALID_HANDLE ||
      g_hH1Ema50 == INVALID_HANDLE || g_hH1Atr14 == INVALID_HANDLE)
   {
      Print("ERROR: Failed to initialize indicator handles.");
      return INIT_FAILED;
   }

   g_lastBarTime = 0;
   g_lastExitBarTime = 0;
   g_lastTradedDay = -1;
   g_posTicket = 0;
   g_posInitSlDist = 0.0;
   g_posPeakFav = 0.0;
   g_posHeldBars = 0;
   return INIT_SUCCEEDED;
}

void OnDeinit(const int reason)
{
   if(g_hAtr14   != INVALID_HANDLE) IndicatorRelease(g_hAtr14);
   if(g_hH1Ema20 != INVALID_HANDLE) IndicatorRelease(g_hH1Ema20);
   if(g_hH1Ema50 != INVALID_HANDLE) IndicatorRelease(g_hH1Ema50);
   if(g_hH1Atr14 != INVALID_HANDLE) IndicatorRelease(g_hH1Atr14);
}

void OnTradeTransaction(const MqlTradeTransaction &trans, const MqlTradeRequest &request, const MqlTradeResult &result)
{
   if(trans.type == TRADE_TRANSACTION_DEAL_ADD && trans.deal > 0)
   {
      if(HistoryDealSelect(trans.deal))
      {
         long entry = HistoryDealGetInteger(trans.deal, DEAL_ENTRY);
         long magic = HistoryDealGetInteger(trans.deal, DEAL_MAGIC);
         if(entry == DEAL_ENTRY_OUT && magic == InpMagicNumber &&
            HistoryDealGetString(trans.deal, DEAL_SYMBOL) == _Symbol)
         {
            g_lastExitBarTime = iTime(_Symbol, PERIOD_CURRENT, 0);
            if(InpLogParityEvents)
            {
               double px  = HistoryDealGetDouble(trans.deal, DEAL_PRICE);
               double pnl = HistoryDealGetDouble(trans.deal, DEAL_PROFIT)
                          + HistoryDealGetDouble(trans.deal, DEAL_SWAP)
                          + HistoryDealGetDouble(trans.deal, DEAL_COMMISSION);
               string tag = InpUseChandelierTrail ? "S2c2" : "S2c1";
               PrintFormat("PARITY_EXIT|%s|%s|px=%.3f|pnl=%.2f",
                           tag,
                           TimeToString((datetime)HistoryDealGetInteger(trans.deal, DEAL_TIME), TIME_DATE|TIME_MINUTES),
                           px, pnl);
            }
            g_posTicket = 0;
            g_posInitSlDist = 0.0;
            g_posPeakFav = 0.0;
            g_posHeldBars = 0;
         }
      }
   }
}

//+------------------------------------------------------------------+
//| OnNewBar EOD Flat + Optional Chandelier Trail (100% Parity)      |
//+------------------------------------------------------------------+
void ManageOpenPositionOnNewBar(const MqlRates &bar1, double atr1)
{
   ulong tk = 0;
   if(!HasOurPosition(tk))
   {
      g_posTicket = 0;
      return;
   }
   if(!PositionSelectByTicket(tk)) return;

   int dir = (PositionGetInteger(POSITION_TYPE) == POSITION_TYPE_BUY) ? 1 : -1;
   double openPx = PositionGetDouble(POSITION_PRICE_OPEN);
   double curSl  = PositionGetDouble(POSITION_SL);

   if(g_posTicket != tk || g_posInitSlDist <= 0.0)
   {
      g_posTicket     = tk;
      g_posInitSlDist = (curSl > 0.0) ? MathAbs(openPx - curSl) : (InpMinSlAtr * atr1);
      g_posPeakFav    = 0.0;
      g_posHeldBars   = 0;
   }

   g_posHeldBars++;

   // 1. EOD Flat check matching Python: bar j with (hour > 20 || (hour==20 && min>=45)) closes at bar j close (= bar0 open)
   MqlDateTime dt1;
   TimeToStruct(bar1.time, dt1);
   bool isEod = (dt1.hour > InpEodFlatHour || (dt1.hour == InpEodFlatHour && dt1.min >= InpEodFlatMinute));
   bool isMaxHold = (InpMaxHoldBars > 0 && g_posHeldBars >= InpMaxHoldBars);

   if(isEod || isMaxHold)
   {
      if(g_trade.PositionClose(tk))
         g_lastExitBarTime = bar1.time;
      return;
   }

   // 2. Optional Chandelier Trail (S2c2 mode ONLY — strictly OnNewBar using closed bar1!)
   if(!InpUseChandelierTrail)
      return;

   double fav = (dir > 0) ? (bar1.high - openPx) : (openPx - bar1.low);
   if(fav > g_posPeakFav) g_posPeakFav = fav;
   double rPeak = g_posPeakFav / MathMax(g_posInitSlDist, 1e-9);

   if(rPeak >= InpTrailStartR - 1e-9)
   {
      double cand = (dir > 0) ? (bar1.close - InpTrailAtrMult * atr1) : (bar1.close + InpTrailAtrMult * atr1);
      cand = NormalizeDouble(cand, _Digits);

      double minStop = (double)MathMax(SymbolInfoInteger(_Symbol, SYMBOL_TRADE_STOPS_LEVEL),
                                       SymbolInfoInteger(_Symbol, SYMBOL_TRADE_FREEZE_LEVEL)) * _Point;
      double bid = SymbolInfoDouble(_Symbol, SYMBOL_BID);
      double ask = SymbolInfoDouble(_Symbol, SYMBOL_ASK);

      if(dir > 0)
      {
         if(cand > curSl + _Point && cand < bar1.close && (bid - cand) > minStop + _Point)
            g_trade.PositionModify(tk, cand, 0.0);
      }
      else
      {
         if((curSl <= 0.0 || cand < curSl - _Point) && cand > bar1.close && (cand - ask) > minStop + _Point)
            g_trade.PositionModify(tk, cand, 0.0);
      }
   }
}

//+------------------------------------------------------------------+
//| Main Tick Handler — Strictly OnNewBar Logic                      |
//+------------------------------------------------------------------+
void OnTick()
{
   datetime bar0Time = iTime(_Symbol, PERIOD_CURRENT, 0);
   if(bar0Time == 0 || bar0Time == g_lastBarTime)
      return;
   g_lastBarTime = bar0Time;

   MqlRates r1[1];
   if(CopyRates(_Symbol, PERIOD_CURRENT, 1, 1, r1) != 1)
      return;
   MqlRates bar1 = r1[0];

   double bAtr14[1], h1Ema20[1], h1Ema50[1], h1Atr14[1];
   if(CopyBuffer(g_hAtr14,   0, 1, 1, bAtr14)  != 1) return;
   if(CopyBuffer(g_hH1Ema20, 0, 1, 1, h1Ema20) != 1) return;
   if(CopyBuffer(g_hH1Ema50, 0, 1, 1, h1Ema50) != 1) return;
   if(CopyBuffer(g_hH1Atr14, 0, 1, 1, h1Atr14) != 1) return;

   double a14 = bAtr14[0];
   double ha  = h1Atr14[0];
   if(a14 <= 0.0 || ha <= 0.0 || !MathIsValidNumber(a14) || !MathIsValidNumber(ha))
      return;

   // 1. Manage existing position strictly on closed bar1 (EOD Flat + optional Chandelier Trail)
   ManageOpenPositionOnNewBar(bar1, a14);

   // 2. Strict Non-Overlapping: 1 active position max + max 1 trade per UTC day
   ulong activeTk = 0;
   if(HasOurPosition(activeTk))
      return;
   if(g_lastExitBarTime > 0 && bar1.time <= g_lastExitBarTime)
      return;

   MqlDateTime dt;
   TimeToStruct(bar1.time, dt);
   if(dt.hour < InpEntryStartHour || dt.hour > InpEntryEndHour)
      return;

   long curDay = (long)(bar1.time / 86400);
   if(curDay == g_lastTradedDay)
      return;

   // 3. Reconstruct Asian Box (00:00-06:45) and check compression width
   double boxHi = 0.0, boxLo = 0.0;
   int boxCnt = 0;
   if(!ComputeAsianBoxForDay(curDay, boxHi, boxLo, boxCnt))
      return;

   double boxW = boxHi - boxLo;
   if(boxW < InpMinBoxH1Atr * ha || boxW > InpMaxBoxH1Atr * ha)
      return;

   // 4. Exact S2c Breakout Rules aligned with H1 EMA20 vs EMA50
   double c = bar1.close;
   int direction = 0;
   if(c > boxHi && h1Ema20[0] > h1Ema50[0])
      direction = 1;
   else if(c < boxLo && h1Ema20[0] < h1Ema50[0])
      direction = -1;

   if(direction == 0)
      return;

   double slDist = MathMax(InpMinSlAtr * a14, MathMin(InpMaxSlAtr * a14, boxW));
   double lot = ComputeSafeLot(slDist);
   if(lot <= 0.0)
      return;

   double entryPx = (direction > 0) ? SymbolInfoDouble(_Symbol, SYMBOL_ASK) : SymbolInfoDouble(_Symbol, SYMBOL_BID);
   double slPx    = NormalizeDouble((direction > 0) ? (entryPx - slDist) : (entryPx + slDist), _Digits);
   string tag     = InpUseChandelierTrail ? "S2c2" : "S2c1";
   string comment = InpUseChandelierTrail ? "AQ_S2c2_TrailEOD" : "AQ_S2c1_EOD";

   bool ok = (direction > 0)
             ? g_trade.Buy(lot, _Symbol, 0.0, slPx, 0.0, comment)
             : g_trade.Sell(lot, _Symbol, 0.0, slPx, 0.0, comment);

   if(ok)
   {
      g_lastTradedDay = curDay;
      ulong newTk = 0;
      if(HasOurPosition(newTk))
      {
         g_posTicket     = newTk;
         g_posInitSlDist = slDist;
         g_posPeakFav    = 0.0;
         g_posHeldBars   = 0;
      }
      if(InpLogParityEvents)
         PrintFormat("PARITY_ENTRY|%s|%s|%s|lot=%.2f|px=%.3f|sl=%.3f|slDist=%.3f|boxW=%.3f",
                     tag, TimeToString(bar0Time, TIME_DATE|TIME_MINUTES),
                     (direction > 0 ? "BUY" : "SELL"), lot, entryPx, slPx, slDist, boxW);
   }
}
//+------------------------------------------------------------------+
