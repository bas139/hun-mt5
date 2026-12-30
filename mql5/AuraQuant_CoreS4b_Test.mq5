//+------------------------------------------------------------------+
//|                                     AuraQuant_CoreS4b_Test.mq5   |
//|  Pure Rule-Based Core Strategy S4b (NO ML, NO Gemini, NO PA Lib) |
//|  Single-HTF (H1) EMA Pullback + OnNewBar Chandelier Trail 2.5ATR |
//|  100% 1:1 Parity with src/backtest/core_strategies.py            |
//+------------------------------------------------------------------+
#property copyright "AuraQuant MT5"
#property version   "1.00"
#property strict

#include <Trade\Trade.mqh>

//--- Inputs (Locked textbook defaults matching Python Train-Only S4b)
input group "=== Core S4b Risk & Execution ==="
input double InpRiskPercent          = 0.50;   // Risk per trade (% Equity)
input double InpMaxLotSize           = 10.00;  // Max Lot cap (10.00 for 10k USC test)
input double InpMaxRiskOvershootMult = 1.25;   // Hard-reject if MinLot pushes risk > N x target (0=off)
input int    InpMaxHoldBars          = 128;    // Safety time stop in M15 bars (32h)
input long   InpMagicNumber          = 202641; // Magic Number (S4b Test)

input group "=== Core S4b Entry & Exit Rules (Exact Python Parity) ==="
input int    InpSessionStartHour     = 7;      // Entry start hour (Server/UTC, inclusive)
input int    InpSessionEndHour       = 19;     // Entry end hour (Server/UTC, inclusive)
input double InpMinH1Adx             = 20.0;   // H1 ADX14 minimum
input double InpMinSlAtr             = 1.50;   // Minimum SL (x M15 ATR14)
input double InpMaxSlAtr             = 2.50;   // Maximum SL (x M15 ATR14)
input double InpTrailStartR          = 1.00;   // Activate Chandelier Trail after +R peak
input double InpTrailAtrMult         = 2.50;   // Chandelier Trail distance (x M15 ATR14)
input bool   InpLogParityEvents      = true;   // Print exact entry/exit lines for Parity check

//--- Globals
CTrade   g_trade;
int      g_hEma20   = INVALID_HANDLE;
int      g_hEma50   = INVALID_HANDLE;
int      g_hAtr14   = INVALID_HANDLE;
int      g_hRsi14   = INVALID_HANDLE;
int      g_hH1Ema20 = INVALID_HANDLE;
int      g_hH1Ema50 = INVALID_HANDLE;
int      g_hH1Adx14 = INVALID_HANDLE;

datetime g_lastBarTime     = 0;
datetime g_lastExitBarTime = 0;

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
//| Initialization                                                   |
//+------------------------------------------------------------------+
int OnInit()
{
   if(Period() != PERIOD_M15)
      Print("WARNING: AuraQuant_CoreS4b_Test is designed for M15!");

   g_trade.SetExpertMagicNumber(InpMagicNumber);
   g_trade.SetDeviationInPoints(30);
   g_trade.SetTypeFillingBySymbol(_Symbol);

   g_hEma20   = iMA(_Symbol, PERIOD_CURRENT, 20, 0, MODE_EMA, PRICE_CLOSE);
   g_hEma50   = iMA(_Symbol, PERIOD_CURRENT, 50, 0, MODE_EMA, PRICE_CLOSE);
   g_hAtr14   = iATR(_Symbol, PERIOD_CURRENT, 14);
   g_hRsi14   = iRSI(_Symbol, PERIOD_CURRENT, 14, PRICE_CLOSE);
   g_hH1Ema20 = iMA(_Symbol, PERIOD_H1, 20, 0, MODE_EMA, PRICE_CLOSE);
   g_hH1Ema50 = iMA(_Symbol, PERIOD_H1, 50, 0, MODE_EMA, PRICE_CLOSE);
   g_hH1Adx14 = iADX(_Symbol, PERIOD_H1, 14);

   if(g_hEma20 == INVALID_HANDLE || g_hEma50 == INVALID_HANDLE ||
      g_hAtr14 == INVALID_HANDLE || g_hRsi14 == INVALID_HANDLE ||
      g_hH1Ema20 == INVALID_HANDLE || g_hH1Ema50 == INVALID_HANDLE ||
      g_hH1Adx14 == INVALID_HANDLE)
   {
      Print("ERROR: Failed to initialize indicator handles.");
      return INIT_FAILED;
   }

   g_lastBarTime = 0;
   g_lastExitBarTime = 0;
   g_posTicket = 0;
   g_posInitSlDist = 0.0;
   g_posPeakFav = 0.0;
   g_posHeldBars = 0;
   return INIT_SUCCEEDED;
}

void OnDeinit(const int reason)
{
   if(g_hEma20   != INVALID_HANDLE) IndicatorRelease(g_hEma20);
   if(g_hEma50   != INVALID_HANDLE) IndicatorRelease(g_hEma50);
   if(g_hAtr14   != INVALID_HANDLE) IndicatorRelease(g_hAtr14);
   if(g_hRsi14   != INVALID_HANDLE) IndicatorRelease(g_hRsi14);
   if(g_hH1Ema20 != INVALID_HANDLE) IndicatorRelease(g_hH1Ema20);
   if(g_hH1Ema50 != INVALID_HANDLE) IndicatorRelease(g_hH1Ema50);
   if(g_hH1Adx14 != INVALID_HANDLE) IndicatorRelease(g_hH1Adx14);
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
            // Record the M15 bar during which this trade exited (matches Python next_free_idx = exit_idx + 1)
            g_lastExitBarTime = iTime(_Symbol, PERIOD_CURRENT, 0);
            if(InpLogParityEvents)
            {
               double px  = HistoryDealGetDouble(trans.deal, DEAL_PRICE);
               double pnl = HistoryDealGetDouble(trans.deal, DEAL_PROFIT)
                          + HistoryDealGetDouble(trans.deal, DEAL_SWAP)
                          + HistoryDealGetDouble(trans.deal, DEAL_COMMISSION);
               PrintFormat("PARITY_EXIT|S4b|%s|px=%.3f|pnl=%.2f",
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
//| OnNewBar Chandelier Trail & MaxHold Exit (100% Python Parity)    |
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

   // Safety time stop matching Python max_hold_bars=128
   if(InpMaxHoldBars > 0 && g_posHeldBars >= InpMaxHoldBars)
   {
      if(g_trade.PositionClose(tk))
         g_lastExitBarTime = bar1.time;
      return;
   }

   // Update peak favorable excursion strictly from closed bar1 (shift=1)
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

   // Fetch last 3 closed M15 bars: rates[0]=shift 2 (t-1), rates[1]=shift 1 (t)
   MqlRates rates[];
   if(CopyRates(_Symbol, PERIOD_CURRENT, 1, 2, rates) != 2)
      return;
   // CopyRates with oldest-first (default non-series): rates[0]=bar t-1 (shift 2), rates[1]=bar t (shift 1)
   MqlRates barPrev = rates[0];
   MqlRates bar1    = rates[1];

   double bEma20[2], bEma50[2], bAtr14[2], bRsi14[2];
   double h1Ema20[1], h1Ema50[1], h1Adx14[1];

   if(CopyBuffer(g_hEma20,   0, 1, 2, bEma20)  != 2) return;
   if(CopyBuffer(g_hEma50,   0, 1, 2, bEma50)  != 2) return;
   if(CopyBuffer(g_hAtr14,   0, 1, 2, bAtr14)  != 2) return;
   if(CopyBuffer(g_hRsi14,   0, 1, 2, bRsi14)  != 2) return;
   // Strictly closed H1 bar (shift=1) matches compute_causal_htf_state 1:1
   if(CopyBuffer(g_hH1Ema20, 0, 1, 1, h1Ema20) != 1) return;
   if(CopyBuffer(g_hH1Ema50, 0, 1, 1, h1Ema50) != 1) return;
   if(CopyBuffer(g_hH1Adx14, 0, 1, 1, h1Adx14) != 1) return;

   double e20     = bEma20[1];
   double e50     = bEma50[1];
   double a14     = bAtr14[1];
   double prevRsi = bRsi14[0]; // RSI at bar t-1 (shift 2)
   if(a14 <= 0.0 || !MathIsValidNumber(a14) || !MathIsValidNumber(prevRsi)) return;

   // 1. Manage existing position strictly on closed bar1 (Chandelier Trail / Time Stop)
   ManageOpenPositionOnNewBar(bar1, a14);

   // 2. Strict Non-Overlapping: 1 active position max + skip re-entry on same exit bar
   ulong activeTk = 0;
   if(HasOurPosition(activeTk))
      return;
   if(g_lastExitBarTime > 0 && bar1.time <= g_lastExitBarTime)
      return;

   // 3. Session Filter (07..19 inclusive, Server/UTC time of bar1)
   MqlDateTime dt;
   TimeToStruct(bar1.time, dt);
   if(dt.hour < InpSessionStartHour || dt.hour > InpSessionEndHour)
      return;

   // 4. H1 ADX Filter
   if(h1Adx14[0] < InpMinH1Adx)
      return;

   // 5. Exact S4b Entry Rules (Single-HTF H1 Trend + M15 EMA20-50 Pullback + Resumption Close)
   double o = bar1.open, h = bar1.high, l = bar1.low, c = bar1.close;
   int direction = 0;
   double rawSl  = 0.0;

   if(h1Ema20[0] > h1Ema50[0] &&
      e20 > e50 &&
      MathMin(l, barPrev.low) <= e20 &&
      l >= e50 - 0.5 * a14 &&
      prevRsi <= 50.0 &&
      c > o &&
      c > e20 &&
      c > barPrev.high)
   {
      direction = 1;
      rawSl = (c - MathMin(l, barPrev.low)) + 0.25 * a14;
   }
   else if(h1Ema20[0] < h1Ema50[0] &&
           e20 < e50 &&
           MathMax(h, barPrev.high) >= e20 &&
           h <= e50 + 0.5 * a14 &&
           prevRsi >= 50.0 &&
           c < o &&
           c < e20 &&
           c < barPrev.low)
   {
      direction = -1;
      rawSl = (MathMax(h, barPrev.high) - c) + 0.25 * a14;
   }

   if(direction == 0)
      return;

   double slDist = MathMax(InpMinSlAtr * a14, MathMin(InpMaxSlAtr * a14, rawSl));
   double lot = ComputeSafeLot(slDist);
   if(lot <= 0.0)
      return;

   double entryPx = (direction > 0) ? SymbolInfoDouble(_Symbol, SYMBOL_ASK) : SymbolInfoDouble(_Symbol, SYMBOL_BID);
   double slPx    = NormalizeDouble((direction > 0) ? (entryPx - slDist) : (entryPx + slDist), _Digits);
   string comment = "AQ_S4b_Trail";

   bool ok = (direction > 0)
             ? g_trade.Buy(lot, _Symbol, 0.0, slPx, 0.0, comment)
             : g_trade.Sell(lot, _Symbol, 0.0, slPx, 0.0, comment);

   if(ok)
   {
      ulong newTk = 0;
      if(HasOurPosition(newTk))
      {
         g_posTicket     = newTk;
         g_posInitSlDist = slDist;
         g_posPeakFav    = 0.0;
         g_posHeldBars   = 0;
      }
      if(InpLogParityEvents)
         PrintFormat("PARITY_ENTRY|S4b|%s|%s|lot=%.2f|px=%.3f|sl=%.3f|slDist=%.3f",
                     TimeToString(bar0Time, TIME_DATE|TIME_MINUTES),
                     (direction > 0 ? "BUY" : "SELL"), lot, entryPx, slPx, slDist);
   }
}
//+------------------------------------------------------------------+
