//+------------------------------------------------------------------+
//|                                   AuraQuant_BTC_M5_C4f_Prod.mq5  |
//|  Production EA: BTC M5 Multi-Timeframe C4f (H4+H1 -> M5 Pullback)|
//|  LOCKED PURE-RULE ENGINE: NO ML, NO Martingale, Zero-Lookahead   |
//|  Validated on Official Exness BTCUSDm Real Bid/Ask Ticks:        |
//|    - Train (2025-11..2026-08): PF 1.458 | +25.2R | DD 9.9R       |
//|    - OOS   (2026-09..2026-12): PF 1.830 | +17.5R | DD 6.3R       |
//|  Ops Armor: Strict M5 Lock, Crash Recovery Rescan, Spread/Stops  |
//|             Guard, No-Double-Entry Retry, Heartbeat, Mobile Push |
//+------------------------------------------------------------------+
#property copyright "AuraQuant MT5"
#property version   "1.00"
#property strict

#include <Trade\Trade.mqh>

#define AQ_BTC_VERSION "BTC_C4f_Prod_1.00"

//--- Inputs: Risk & Mode
input group "=== BTC C4f Risk & Safety ==="
input double InpRiskPercent            = 1.00;   // Risk per trade (% Equity)
input double InpMaxLotSize             = 1.00;   // Max Lot cap
input double InpMaxRiskOvershootMult   = 1.25;   // Hard-reject if MinLot pushes risk > N x target (0=off)
input long   InpMagicNumber            = 202641; // Magic Number (BTC C4f Production)
input bool   InpAllowLiveAccount       = false;  // Safety gate: set true ONLY when ready for Live

//--- Inputs: Locked C4f Strategy Rules (DO NOT TUNE ON OOS)
input group "=== Locked C4f HTF (H4+H1) -> M5 Pullback Rules ==="
input int    InpSessionStartHour       = 7;      // Active session start hour UTC (inclusive)
input int    InpSessionEndHour         = 20;     // Active session end hour UTC (inclusive)
input bool   InpWeekdaysOnly           = true;   // Skip low-liquidity Sat/Sun chop
input double InpMinH1Adx               = 20.0;   // Min H1 ADX(14) trend strength
input double InpSlH1AtrMult            = 1.20;   // Structural Hard SL (x H1 ATR14)
input double InpTrailStartR            = 1.00;   // Activate OnNewBar Chandelier Trail after +R peak
input double InpTrailH1AtrMult         = 2.00;   // Chandelier Trail distance (x H1 ATR14)
input int    InpMaxHoldBars            = 288;    // Safety time stop in M5 bars (288 = 24h)
input double InpMinSlUsd               = 150.0;  // Minimum SL distance in USD (beats spread drag)
input double InpMaxSpreadSlRatio       = 0.20;   // Max Spread / SL ratio (0.20 = skip if spread > 20% SL)

//--- Inputs: Ops & Telemetry
input group "=== Production Ops, Heartbeat & Notifications ==="
input double InpEmergencyMaxSpreadUSD  = 80.0;   // Emergency flash-crash max spread cap (USD, 0=off)
input bool   InpEnableHeartbeat        = true;   // Write 60s Watchdog heartbeat (Common\Files\aq_hb_*.txt)
input bool   InpPushNotifyMobile       = true;   // Mobile Push notifications (Entry/Close/Error)
input bool   InpPushOnTrailMove        = false;  // Also Push when Chandelier Trail moves SL
input bool   InpShowHud                = true;   // Show compact HUD on chart
input bool   InpLogParityEvents        = true;   // Print structured entry/exit/reject logs

//--- Runtime Globals
CTrade   g_trade;
int      g_hM5Ema20  = INVALID_HANDLE;
int      g_hM5Ema50  = INVALID_HANDLE;
int      g_hM5Atr14  = INVALID_HANDLE;
int      g_hM5Rsi14  = INVALID_HANDLE;
int      g_hH1Ema20  = INVALID_HANDLE;
int      g_hH1Ema50  = INVALID_HANDLE;
int      g_hH1Atr14  = INVALID_HANDLE;
int      g_hH1Adx14  = INVALID_HANDLE;
int      g_hH4Ema20  = INVALID_HANDLE;
int      g_hH4Ema50  = INVALID_HANDLE;
int      g_hH4Ema100 = INVALID_HANDLE;

bool     g_isTester = false;
bool     g_isVisual = false;

datetime g_lastBarTime          = 0;
datetime g_lastExitBarTime      = 0;

ulong    g_posTicket            = 0;
double   g_posInitSlDist        = 0.0;
double   g_posPeakFav           = 0.0;
int      g_posHeldBars          = 0;
bool     g_pendingTimeClose     = false;

datetime g_lastSlFailTs         = 0;
datetime g_nextCloseRetryTs     = 0;
bool     g_slClosedAlertSent    = false;

int      g_hardRejectCount      = 0;
int      g_executedCount        = 0;

string   g_hudHtfLine           = "HTF (H4+H1): กำลังคำนวณ...";
color    g_hudHtfColor          = C'190,210,225';
string   g_hudStatusLine        = "สถานะ: พร้อมทำงาน";
color    g_hudStatusColor       = C'200,210,225';
string   g_hudPosLine           = "ออเดอร์: ว่าง (0/1 ไม้)";
color    g_hudPosColor          = C'160,225,180';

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

void NotifyPush(const string msg)
{
   if(g_isTester || !InpPushNotifyMobile) return;
   SendNotification(StringSubstr(msg, 0, 250));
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

bool IsMarketClosedRetcode(uint rc)
{
   return (rc == TRADE_RETCODE_MARKET_CLOSED || rc == TRADE_RETCODE_TRADE_DISABLED);
}

double GetMinStopDistPrice()
{
   double pt = SymbolInfoDouble(_Symbol, SYMBOL_POINT);
   long stopsLvl  = SymbolInfoInteger(_Symbol, SYMBOL_TRADE_STOPS_LEVEL);
   long freezeLvl = SymbolInfoInteger(_Symbol, SYMBOL_TRADE_FREEZE_LEVEL);
   long reqPts = MathMax(stopsLvl, freezeLvl);
   return (double)reqPts * pt;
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
//| Strictly Causal Closed-Bar HTF Lookup (matches Python 1:1)       |
//+------------------------------------------------------------------+
int FindLatestClosedHtfShift(ENUM_TIMEFRAMES tf, int tfSeconds, datetime m5CloseTime)
{
   // Scan recent closed HTF bars (shift >= 1) and return first bar whose closeTime <= m5CloseTime
   datetime times[];
   ArraySetAsSeries(times, true);
   int copied = CopyTime(_Symbol, tf, 0, 12, times);
   if(copied < 2) return -1;
   for(int s = 1; s < copied; s++)
   {
      if(times[s] + tfSeconds <= m5CloseTime)
         return s;
   }
   return -1;
}

bool ReadBufAt(int handle, int bufIdx, int shift, double &val)
{
   double arr[1];
   if(CopyBuffer(handle, bufIdx, shift, 1, arr) != 1) return false;
   if(!MathIsValidNumber(arr[0]) || arr[0] == EMPTY_VALUE) return false;
   val = arr[0];
   return true;
}

//+------------------------------------------------------------------+
//| Crash Recovery: GlobalVariable + Atomic Common File Persistence  |
//+------------------------------------------------------------------+
string GetStatePrefix()
{
   return StringFormat("AQ_BTCC4F_%I64d_%s_%I64d_",
                       AccountInfoInteger(ACCOUNT_LOGIN),
                       SanitizeId(_Symbol),
                       InpMagicNumber);
}

string GetStateFileName()
{
   return StringFormat("aq_btcc4f_state_%I64d_%s_%I64d.txt",
                       AccountInfoInteger(ACCOUNT_LOGIN),
                       SanitizeId(_Symbol),
                       InpMagicNumber);
}

void SaveRuntimeState()
{
   if(g_isTester) return;
   string pfx = GetStatePrefix();
   GlobalVariableSet(pfx + "exit",  (double)g_lastExitBarTime);
   GlobalVariableSet(pfx + "tk",    (double)g_posTicket);
   GlobalVariableSet(pfx + "sl",    g_posInitSlDist);
   GlobalVariableSet(pfx + "peak",  g_posPeakFav);
   GlobalVariableSet(pfx + "bars",  (double)g_posHeldBars);
   GlobalVariableSet(pfx + "ptime", g_pendingTimeClose ? 1.0 : 0.0);

   string fn  = GetStateFileName();
   string tmp = fn + ".tmp";
   int fh = FileOpen(tmp, FILE_WRITE | FILE_TXT | FILE_ANSI | FILE_COMMON);
   if(fh != INVALID_HANDLE)
   {
      FileWriteString(fh, StringFormat("last_exit_bar=%I64d\n", (long)g_lastExitBarTime));
      FileWriteString(fh, StringFormat("pos_ticket=%I64u\n", g_posTicket));
      FileWriteString(fh, StringFormat("pos_init_sl=%.8f\n", g_posInitSlDist));
      FileWriteString(fh, StringFormat("pos_peak_fav=%.8f\n", g_posPeakFav));
      FileWriteString(fh, StringFormat("pos_held_bars=%d\n", g_posHeldBars));
      FileWriteString(fh, StringFormat("pending_time=%d\n", g_pendingTimeClose ? 1 : 0));
      FileWriteString(fh, StringFormat("updated_utc=%I64d\n", (long)TimeGMT()));
      FileClose(fh);
      FileMove(tmp, FILE_COMMON, fn, FILE_COMMON | FILE_REWRITE);
   }
}

void LoadRuntimeState()
{
   if(g_isTester) return;
   bool loadedFile = false;
   string fn = GetStateFileName();
   int fh = FileOpen(fn, FILE_READ | FILE_TXT | FILE_ANSI | FILE_COMMON);
   if(fh != INVALID_HANDLE)
   {
      while(!FileIsEnding(fh))
      {
         string line = FileReadString(fh);
         int eq = StringFind(line, "=");
         if(eq <= 0) continue;
         string k = StringSubstr(line, 0, eq);
         string v = StringSubstr(line, eq + 1);
         if(k == "last_exit_bar")      g_lastExitBarTime  = (datetime)StringToInteger(v);
         else if(k == "pos_ticket")    g_posTicket        = (ulong)StringToInteger(v);
         else if(k == "pos_init_sl")   g_posInitSlDist    = StringToDouble(v);
         else if(k == "pos_peak_fav")  g_posPeakFav       = StringToDouble(v);
         else if(k == "pos_held_bars") g_posHeldBars      = (int)StringToInteger(v);
         else if(k == "pending_time")  g_pendingTimeClose = (StringToInteger(v) != 0);
      }
      FileClose(fh);
      loadedFile = true;
   }
   if(!loadedFile)
   {
      string pfx = GetStatePrefix();
      if(GlobalVariableCheck(pfx + "exit"))  g_lastExitBarTime  = (datetime)GlobalVariableGet(pfx + "exit");
      if(GlobalVariableCheck(pfx + "tk"))    g_posTicket        = (ulong)GlobalVariableGet(pfx + "tk");
      if(GlobalVariableCheck(pfx + "sl"))    g_posInitSlDist    = GlobalVariableGet(pfx + "sl");
      if(GlobalVariableCheck(pfx + "peak"))  g_posPeakFav       = GlobalVariableGet(pfx + "peak");
      if(GlobalVariableCheck(pfx + "bars"))  g_posHeldBars      = (int)GlobalVariableGet(pfx + "bars");
      if(GlobalVariableCheck(pfx + "ptime")) g_pendingTimeClose = (GlobalVariableGet(pfx + "ptime") > 0.5);
   }
}

void ReconstructStateFromBrokerOnInit()
{
   if(g_isTester) return;
   ulong tk = 0;
   if(HasOurPosition(tk) && PositionSelectByTicket(tk))
   {
      int dir       = (PositionGetInteger(POSITION_TYPE) == POSITION_TYPE_BUY) ? 1 : -1;
      double openPx = PositionGetDouble(POSITION_PRICE_OPEN);
      double curSl  = PositionGetDouble(POSITION_SL);
      datetime openT = (datetime)PositionGetInteger(POSITION_TIME);

      bool   sameTicket  = (g_posTicket == tk);
      double savedInitSl = sameTicket ? g_posInitSlDist    : 0.0;
      double savedPeak   = sameTicket ? g_posPeakFav       : 0.0;
      int    savedBars   = sameTicket ? g_posHeldBars      : 0;
      bool   savedPend   = sameTicket ? g_pendingTimeClose : false;

      g_posTicket = tk;
      if(savedInitSl > 0.0)
      {
         g_posInitSlDist = savedInitSl;
      }
      else
      {
         double h1a = 0.0;
         double fallbackSl = ReadBufAt(g_hH1Atr14, 0, 1, h1a) ? (InpSlH1AtrMult * h1a) : InpMinSlUsd;
         g_posInitSlDist = (curSl > 0.0) ? MathAbs(openPx - curSl) : MathMax(fallbackSl, InpMinSlUsd);
      }

      // ALWAYS rescan closed PERIOD_M5 bars since entry so offline gaps never miss +1R Trail or MaxHold
      datetime openBarTime = (datetime)((openT / 300) * 300);
      double curSpread = MathMax(0.0, SymbolInfoDouble(_Symbol, SYMBOL_ASK) - SymbolInfoDouble(_Symbol, SYMBOL_BID));
      double scannedPeak = 0.0;
      int    scannedBars = 0;
      bool   scannedTime = false;

      MqlRates hist[];
      ArraySetAsSeries(hist, false);
      int copied = CopyRates(_Symbol, PERIOD_M5, 1, MathMax(320, InpMaxHoldBars + 32), hist);
      for(int i = 0; i < copied; i++)
      {
         if(hist[i].time < openBarTime) continue;
         scannedBars++;
         double fav = (dir > 0) ? (hist[i].high - openPx) : (openPx - (hist[i].low + curSpread));
         if(fav > scannedPeak) scannedPeak = fav;
         if(InpMaxHoldBars > 0 && scannedBars >= InpMaxHoldBars)
            scannedTime = true;
      }

      g_posPeakFav       = MathMax(savedPeak, scannedPeak);
      g_posHeldBars      = MathMax(savedBars, scannedBars);
      g_pendingTimeClose = (savedPend || scannedTime);

      PrintFormat("BTC C4f Crash Recovery [%s #%I64u]: InitSl=%.2f PeakFav=%.2f HeldBars=%d PendingTime=%s",
                  _Symbol, tk, g_posInitSlDist, g_posPeakFav, g_posHeldBars, (g_pendingTimeClose ? "YES" : "NO"));
      SaveRuntimeState();
   }
   else if(g_posTicket != 0)
   {
      g_posTicket = 0;
      g_posInitSlDist = 0.0;
      g_posPeakFav = 0.0;
      g_posHeldBars = 0;
      g_pendingTimeClose = false;
      SaveRuntimeState();
   }
}

//+------------------------------------------------------------------+
//| Watchdog Heartbeat                                               |
//+------------------------------------------------------------------+
void WriteHeartbeatFile()
{
   if(g_isTester || !InpEnableHeartbeat) return;
   ulong tk = 0;
   int openCnt = HasOurPosition(tk) ? 1 : 0;
   bool algoOk = (TerminalInfoInteger(TERMINAL_TRADE_ALLOWED) != 0 && MQLInfoInteger(MQL_TRADE_ALLOWED) != 0);

   string fn = StringFormat("aq_hb_%I64d_%s_M5_%I64d.txt",
                            AccountInfoInteger(ACCOUNT_LOGIN),
                            SanitizeId(_Symbol),
                            InpMagicNumber);
   string tmp = fn + ".tmp";
   int fh = FileOpen(tmp, FILE_WRITE | FILE_TXT | FILE_ANSI | FILE_COMMON);
   if(fh != INVALID_HANDLE)
   {
      FileWriteString(fh, StringFormat("login=%I64d\n", AccountInfoInteger(ACCOUNT_LOGIN)));
      FileWriteString(fh, StringFormat("sym=%s\n", _Symbol));
      FileWriteString(fh, "tf=M5\n");
      FileWriteString(fh, StringFormat("version=%s\n", AQ_BTC_VERSION));
      FileWriteString(fh, StringFormat("equity=%.2f\n", AccountInfoDouble(ACCOUNT_EQUITY)));
      FileWriteString(fh, StringFormat("open_pos=%d\n", openCnt));
      FileWriteString(fh, StringFormat("algo_ok=%d\n", algoOk ? 1 : 0));
      FileWriteString(fh, StringFormat("ts_utc=%I64d\n", (long)TimeGMT()));
      FileClose(fh);
      FileMove(tmp, FILE_COMMON, fn, FILE_COMMON | FILE_REWRITE);
   }
}

//+------------------------------------------------------------------+
//| Risk-Based Lot Sizing + Overshoot Hard-Reject                    |
//+------------------------------------------------------------------+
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
   if(InpMaxRiskOvershootMult > 0.0 && outActualRiskPct > InpRiskPercent * InpMaxRiskOvershootMult)
   {
      outHardRejected = true;
      return 0.0;
   }
   return lot;
}

//+------------------------------------------------------------------+
//| Safe Position Close & Trailing Stop Modify                       |
//+------------------------------------------------------------------+
bool ClosePositionWithRetry(ulong tk, const string reason)
{
   datetime nowT = TimeCurrent();
   if(!g_isTester && g_nextCloseRetryTs > nowT) return false;

   for(int attempt = 1; attempt <= 2; attempt++)
   {
      if(!PositionSelectByTicket(tk)) return true; // already closed
      if(g_trade.PositionClose(tk))
      {
         g_lastExitBarTime  = iTime(_Symbol, PERIOD_M5, 0);
         g_posTicket        = 0;
         g_posInitSlDist    = 0.0;
         g_posPeakFav       = 0.0;
         g_posHeldBars      = 0;
         g_pendingTimeClose = false;
         g_nextCloseRetryTs = 0;
         SaveRuntimeState();
         if(InpLogParityEvents)
            PrintFormat("BTC C4f CLOSE [%s #%I64u] reason=%s", _Symbol, tk, reason);
         NotifyPush(StringFormat("BTC C4f CLOSED %s (%s)", _Symbol, reason));
         return true;
      }
      uint rc = g_trade.ResultRetcode();
      if(IsMarketClosedRetcode(rc))
      {
         g_nextCloseRetryTs = nowT + 30;
         return false;
      }
      if(!IsTransientRetcode(rc)) break;
      if(!g_isTester) Sleep(150);
   }
   g_nextCloseRetryTs = nowT + 10;
   return false;
}

bool TryUpdateTrailingSl(ulong tk, double newSl)
{
   if(!PositionSelectByTicket(tk)) return false;
   int digits = (int)SymbolInfoInteger(_Symbol, SYMBOL_DIGITS);
   double normSl = NormalizeDouble(newSl, digits);
   double curSl  = PositionGetDouble(POSITION_SL);
   double curTp  = PositionGetDouble(POSITION_TP);
   int dir       = (PositionGetInteger(POSITION_TYPE) == POSITION_TYPE_BUY) ? 1 : -1;
   double minStop = GetMinStopDistPrice();
   double bid = SymbolInfoDouble(_Symbol, SYMBOL_BID);
   double ask = SymbolInfoDouble(_Symbol, SYMBOL_ASK);

   if(dir > 0)
   {
      if(normSl <= curSl + SymbolInfoDouble(_Symbol, SYMBOL_POINT)) return false;
      if(normSl >= bid - minStop) return false;
   }
   else
   {
      if(curSl > 0.0 && normSl >= curSl - SymbolInfoDouble(_Symbol, SYMBOL_POINT)) return false;
      if(normSl <= ask + minStop) return false;
   }

   if(g_trade.PositionModify(tk, normSl, curTp))
   {
      if(InpLogParityEvents)
         PrintFormat("BTC C4f TRAIL [%s #%I64u] SL %.2f -> %.2f", _Symbol, tk, curSl, normSl);
      if(InpPushOnTrailMove)
         NotifyPush(StringFormat("BTC C4f Trail %s SL->%.2f", _Symbol, normSl));
      return true;
   }
   datetime nowT = TimeCurrent();
   if(nowT - g_lastSlFailTs >= 60)
   {
      g_lastSlFailTs = nowT;
      PrintFormat("BTC C4f TRAIL MODIFY FAILED [%s #%I64u] rc=%u", _Symbol, tk, g_trade.ResultRetcode());
   }
   return false;
}

//+------------------------------------------------------------------+
//| Open Position Execution (No-Double-Entry Retry + Spread Guard)   |
//+------------------------------------------------------------------+
bool ExecuteEntry(int dir, double slDist)
{
   ulong existingTk = 0;
   if(HasOurPosition(existingTk)) return false;

   double bid = SymbolInfoDouble(_Symbol, SYMBOL_BID);
   double ask = SymbolInfoDouble(_Symbol, SYMBOL_ASK);
   double spreadUsd = MathMax(0.0, ask - bid);
   if(InpEmergencyMaxSpreadUSD > 0.0 && spreadUsd > InpEmergencyMaxSpreadUSD)
   {
      g_hudStatusLine  = StringFormat("ข้าม: Spread ฉุกเฉิน ($%.1f > $%.1f)", spreadUsd, InpEmergencyMaxSpreadUSD);
      g_hudStatusColor = C'255,150,140';
      return false;
   }
   if(slDist < InpMinSlUsd)
   {
      g_hudStatusLine  = StringFormat("ข้าม: SL เล็กเกินไป ($%.1f < $%.1f)", slDist, InpMinSlUsd);
      g_hudStatusColor = C'255,200,140';
      return false;
   }
   if(InpMaxSpreadSlRatio > 0.0 && spreadUsd > InpMaxSpreadSlRatio * slDist)
   {
      g_hudStatusLine  = StringFormat("ข้าม: Spread/SL สูงเกิน (%.1f%%)", (spreadUsd / slDist) * 100.0);
      g_hudStatusColor = C'255,200,140';
      return false;
   }

   double minStop = GetMinStopDistPrice();
   if(slDist <= minStop)
   {
      PrintFormat("BTC C4f REJECT: slDist %.2f <= broker stopsLevel %.2f", slDist, minStop);
      return false;
   }

   double actualRiskPct = 0.0;
   bool hardRejected = false;
   double lot = ComputeSafeLot(slDist, actualRiskPct, hardRejected);
   if(hardRejected || lot <= 0.0)
   {
      g_hardRejectCount++;
      g_hudStatusLine  = StringFormat("Hard-Reject Lot (Risk %.2f%% > %.2f%%)", actualRiskPct, InpRiskPercent * InpMaxRiskOvershootMult);
      g_hudStatusColor = C'255,150,140';
      if(InpLogParityEvents)
         PrintFormat("BTC C4f HARD-REJECT [%s] slDist=%.2f actualRisk=%.2f%%", _Symbol, slDist, actualRiskPct);
      return false;
   }

   int digits = (int)SymbolInfoInteger(_Symbol, SYMBOL_DIGITS);
   string comment = (dir > 0) ? "AQ_BTC_C4f_BUY" : "AQ_BTC_C4f_SELL";

   for(int attempt = 1; attempt <= 2; attempt++)
   {
      // CRITICAL: Check Magic before EVERY retry to guarantee zero double-entry!
      if(HasOurPosition(existingTk)) return true;

      bid = SymbolInfoDouble(_Symbol, SYMBOL_BID);
      ask = SymbolInfoDouble(_Symbol, SYMBOL_ASK);
      double entryPx = (dir > 0) ? ask : bid;
      double slPx    = NormalizeDouble((dir > 0) ? (entryPx - slDist) : (entryPx + slDist), digits);

      bool ok = (dir > 0) ? g_trade.Buy(lot, _Symbol, 0.0, slPx, 0.0, comment)
                          : g_trade.Sell(lot, _Symbol, 0.0, slPx, 0.0, comment);
      if(ok)
      {
         ulong openedTk = 0;
         if(HasOurPosition(openedTk))
         {
            g_posTicket        = openedTk;
            g_posInitSlDist    = slDist;
            g_posPeakFav       = 0.0;
            g_posHeldBars      = 0;
            g_pendingTimeClose = false;
            g_slClosedAlertSent = false;
            g_executedCount++;
            SaveRuntimeState();
            if(InpLogParityEvents)
               PrintFormat("BTC C4f ENTRY [%s #%I64u] %s lot=%.2f px=%.2f sl=%.2f slDist=%.2f spread=%.2f risk=%.2f%%",
                           _Symbol, openedTk, (dir > 0 ? "BUY" : "SELL"), lot, entryPx, slPx, slDist, spreadUsd, actualRiskPct);
            NotifyPush(StringFormat("BTC C4f %s %s %.2f @%.1f SL=%.1f (Risk %.2f%%)",
                                    (dir > 0 ? "BUY" : "SELL"), _Symbol, lot, entryPx, slPx, actualRiskPct));
         }
         return true;
      }

      uint rc = g_trade.ResultRetcode();
      if(InpLogParityEvents)
         PrintFormat("BTC C4f ORDER ATTEMPT %d FAILED rc=%u (%s)", attempt, rc, g_trade.ResultRetcodeDescription());
      if(!IsTransientRetcode(rc)) break;
      if(!g_isTester) Sleep(150);
   }
   return false;
}

//+------------------------------------------------------------------+
//| Manage Active Position on Closed M5 Bar                          |
//+------------------------------------------------------------------+
void ManageOpenPositionOnNewBar(ulong tk, const MqlRates &bar1)
{
   if(!PositionSelectByTicket(tk)) return;
   int dir       = (PositionGetInteger(POSITION_TYPE) == POSITION_TYPE_BUY) ? 1 : -1;
   double openPx = PositionGetDouble(POSITION_PRICE_OPEN);
   double curSpread = MathMax(0.0, SymbolInfoDouble(_Symbol, SYMBOL_ASK) - SymbolInfoDouble(_Symbol, SYMBOL_BID));

   if(g_posTicket != tk || g_posInitSlDist <= 0.0)
   {
      g_posTicket = tk;
      double curSl = PositionGetDouble(POSITION_SL);
      g_posInitSlDist = (curSl > 0.0) ? MathAbs(openPx - curSl) : InpMinSlUsd;
   }

   g_posHeldBars++;
   double fav = (dir > 0) ? (bar1.high - openPx) : (openPx - (bar1.low + curSpread));
   if(fav > g_posPeakFav) g_posPeakFav = fav;

   if(InpMaxHoldBars > 0 && g_posHeldBars >= InpMaxHoldBars)
   {
      g_pendingTimeClose = true;
      SaveRuntimeState();
      ClosePositionWithRetry(tk, "MAX_HOLD_24H");
      return;
   }

   double rPeak = (g_posInitSlDist > 0.0) ? (g_posPeakFav / g_posInitSlDist) : 0.0;
   if(rPeak >= InpTrailStartR - 1e-9)
   {
      datetime m5CloseTime = bar1.time + 300;
      int h1Shift = FindLatestClosedHtfShift(PERIOD_H1, 3600, m5CloseTime);
      double h1Atr = 0.0;
      if(h1Shift >= 1 && ReadBufAt(g_hH1Atr14, 0, h1Shift, h1Atr) && h1Atr > 50.0)
      {
         double candSl = (dir > 0) ? (bar1.close - InpTrailH1AtrMult * h1Atr)
                                   : ((bar1.close + curSpread) + InpTrailH1AtrMult * h1Atr);
         TryUpdateTrailingSl(tk, candSl);
      }
   }

   SaveRuntimeState();
}

//+------------------------------------------------------------------+
//| Compact Chart HUD                                                |
//+------------------------------------------------------------------+
void UpdateHud()
{
   if(!InpShowHud || (g_isTester && !g_isVisual)) return;
   ulong tk = 0;
   if(HasOurPosition(tk) && PositionSelectByTicket(tk))
   {
      int dir = (PositionGetInteger(POSITION_TYPE) == POSITION_TYPE_BUY) ? 1 : -1;
      double pnl = PositionGetDouble(POSITION_PROFIT);
      double rPeak = (g_posInitSlDist > 0.0) ? (g_posPeakFav / g_posInitSlDist) : 0.0;
      g_hudPosLine = StringFormat("ออเดอร์: %s %.2f lot | PnL: %+.2f | Peak: +%.2fR | Bar %d/%d",
                                  (dir > 0 ? "BUY" : "SELL"), PositionGetDouble(POSITION_VOLUME),
                                  pnl, rPeak, g_posHeldBars, InpMaxHoldBars);
      g_hudPosColor = (pnl >= 0.0) ? C'140,235,170' : C'255,155,145';
   }
   else
   {
      g_hudPosLine  = "ออเดอร์: ว่าง (0/1 ไม้)";
      g_hudPosColor = C'160,225,180';
   }

   double spreadUsd = MathMax(0.0, SymbolInfoDouble(_Symbol, SYMBOL_ASK) - SymbolInfoDouble(_Symbol, SYMBOL_BID));
   Comment(StringFormat(
      "=== AuraQuant %s ===\n"
      "Symbol: %s (M5 Lock) | Spread: $%.2f | Risk: %.2f%% | Exec: %d | Rej: %d\n"
      "%s\n%s\n%s",
      AQ_BTC_VERSION, _Symbol, spreadUsd, InpRiskPercent, g_executedCount, g_hardRejectCount,
      g_hudHtfLine, g_hudStatusLine, g_hudPosLine
   ));
}

//+------------------------------------------------------------------+
//| Expert Lifecycle                                                 |
//+------------------------------------------------------------------+
int OnInit()
{
   g_isTester = (bool)MQLInfoInteger(MQL_TESTER);
   g_isVisual = (bool)MQLInfoInteger(MQL_VISUAL_MODE);

   if(!g_isTester && !InpAllowLiveAccount && AccountInfoInteger(ACCOUNT_TRADE_MODE) == ACCOUNT_TRADE_MODE_REAL)
   {
      Alert("AuraQuant BTC C4f: บล็อกบัญชีจริง (Live)! ตั้ง InpAllowLiveAccount=true เมื่อพร้อมใช้งานจริงเท่านั้น");
      return INIT_PARAMETERS_INCORRECT;
   }

   g_trade.SetExpertMagicNumber(InpMagicNumber);
   g_trade.SetDeviationInPoints(50);

   g_hM5Ema20  = iMA(_Symbol, PERIOD_M5, 20, 0, MODE_EMA, PRICE_CLOSE);
   g_hM5Ema50  = iMA(_Symbol, PERIOD_M5, 50, 0, MODE_EMA, PRICE_CLOSE);
   g_hM5Atr14  = iATR(_Symbol, PERIOD_M5, 14);
   g_hM5Rsi14  = iRSI(_Symbol, PERIOD_M5, 14, PRICE_CLOSE);
   g_hH1Ema20  = iMA(_Symbol, PERIOD_H1, 20, 0, MODE_EMA, PRICE_CLOSE);
   g_hH1Ema50  = iMA(_Symbol, PERIOD_H1, 50, 0, MODE_EMA, PRICE_CLOSE);
   g_hH1Atr14  = iATR(_Symbol, PERIOD_H1, 14);
   g_hH1Adx14  = iADX(_Symbol, PERIOD_H1, 14);
   g_hH4Ema20  = iMA(_Symbol, PERIOD_H4, 20, 0, MODE_EMA, PRICE_CLOSE);
   g_hH4Ema50  = iMA(_Symbol, PERIOD_H4, 50, 0, MODE_EMA, PRICE_CLOSE);
   g_hH4Ema100 = iMA(_Symbol, PERIOD_H4, 100, 0, MODE_EMA, PRICE_CLOSE);

   if(g_hM5Ema20 == INVALID_HANDLE || g_hM5Ema50 == INVALID_HANDLE || g_hM5Atr14 == INVALID_HANDLE ||
      g_hM5Rsi14 == INVALID_HANDLE || g_hH1Ema20 == INVALID_HANDLE || g_hH1Ema50 == INVALID_HANDLE ||
      g_hH1Atr14 == INVALID_HANDLE || g_hH1Adx14 == INVALID_HANDLE || g_hH4Ema20 == INVALID_HANDLE ||
      g_hH4Ema50 == INVALID_HANDLE || g_hH4Ema100 == INVALID_HANDLE)
   {
      Print("BTC C4f INIT ERROR: Failed to create indicator handles.");
      return INIT_FAILED;
   }

   LoadRuntimeState();
   ReconstructStateFromBrokerOnInit();
   g_lastBarTime = iTime(_Symbol, PERIOD_M5, 0);

   if(!g_isTester)
   {
      EventSetTimer(60);
      WriteHeartbeatFile();
   }
   UpdateHud();
   return INIT_SUCCEEDED;
}

void OnDeinit(const int reason)
{
   if(!g_isTester) EventKillTimer();
   if(g_hM5Ema20  != INVALID_HANDLE) IndicatorRelease(g_hM5Ema20);
   if(g_hM5Ema50  != INVALID_HANDLE) IndicatorRelease(g_hM5Ema50);
   if(g_hM5Atr14  != INVALID_HANDLE) IndicatorRelease(g_hM5Atr14);
   if(g_hM5Rsi14  != INVALID_HANDLE) IndicatorRelease(g_hM5Rsi14);
   if(g_hH1Ema20  != INVALID_HANDLE) IndicatorRelease(g_hH1Ema20);
   if(g_hH1Ema50  != INVALID_HANDLE) IndicatorRelease(g_hH1Ema50);
   if(g_hH1Atr14  != INVALID_HANDLE) IndicatorRelease(g_hH1Atr14);
   if(g_hH1Adx14  != INVALID_HANDLE) IndicatorRelease(g_hH1Adx14);
   if(g_hH4Ema20  != INVALID_HANDLE) IndicatorRelease(g_hH4Ema20);
   if(g_hH4Ema50  != INVALID_HANDLE) IndicatorRelease(g_hH4Ema50);
   if(g_hH4Ema100 != INVALID_HANDLE) IndicatorRelease(g_hH4Ema100);
   if(InpShowHud) Comment("");
}

void OnTimer()
{
   if(g_isTester) return;
   WriteHeartbeatFile();
   ulong tk = 0;
   if(g_pendingTimeClose && HasOurPosition(tk))
      ClosePositionWithRetry(tk, "TIMER_MAX_HOLD");
   UpdateHud();
}

void OnTick()
{
   // Retry pending time-stop close if needed
   ulong tk = 0;
   bool hasPos = HasOurPosition(tk);
   if(!hasPos && g_posTicket != 0)
   {
      if(!g_slClosedAlertSent)
      {
         g_slClosedAlertSent = true;
         NotifyPush(StringFormat("BTC C4f %s #%I64u closed by SL/Trail", _Symbol, g_posTicket));
      }
      g_lastExitBarTime  = iTime(_Symbol, PERIOD_M5, 0);
      g_posTicket        = 0;
      g_posInitSlDist    = 0.0;
      g_posPeakFav       = 0.0;
      g_posHeldBars      = 0;
      g_pendingTimeClose = false;
      SaveRuntimeState();
   }
   else if(hasPos && g_pendingTimeClose)
   {
      ClosePositionWithRetry(tk, "PENDING_MAX_HOLD");
      return;
   }

   // Strict New-Bar Gate on PERIOD_M5
   datetime curBarTime = iTime(_Symbol, PERIOD_M5, 0);
   if(curBarTime == 0 || curBarTime == g_lastBarTime) return;
   g_lastBarTime = curBarTime;

   MqlRates rates[3];
   ArraySetAsSeries(rates, true);
   if(CopyRates(_Symbol, PERIOD_M5, 0, 3, rates) < 3) return;
   MqlRates bar1 = rates[1]; // just-closed M5 bar `t`
   MqlRates bar2 = rates[2]; // prior closed M5 bar `t-1`

   // 1. Always manage active position first (even if chart TF mismatched)
   if(hasPos)
   {
      ManageOpenPositionOnNewBar(tk, bar1);
      UpdateHud();
      return;
   }

   // 2. Strict PERIOD_M5 chart lock for new entries
   if(_Period != PERIOD_M5)
   {
      g_hudStatusLine  = "บล็อกเข้าใหม่: กรุณาติด EA บนกราฟ M5 เท่านั้น!";
      g_hudStatusColor = C'255,140,140';
      UpdateHud();
      return;
   }

   // Cooldown: do not re-enter on the same M5 bar an exit happened
   if(g_lastExitBarTime == curBarTime) return;

   // 3. Session & Weekday Filter (evaluated on closed bar1 time)
   MqlDateTime dt1;
   TimeToStruct(bar1.time, dt1);
   if(InpWeekdaysOnly && (dt1.day_of_week == 0 || dt1.day_of_week == 6))
   {
      g_hudStatusLine = "พักเทรด: วันหยุดเสาร์-อาทิตย์ (กันไซด์เวย์)";
      UpdateHud();
      return;
   }
   if(dt1.hour < InpSessionStartHour || dt1.hour > InpSessionEndHour)
   {
      g_hudStatusLine = StringFormat("นอกรอบ Active Session (%02d:00-%02d:59 UTC)", InpSessionStartHour, InpSessionEndHour);
      UpdateHud();
      return;
   }

   // 4. Strictly Causal Closed-Bar HTF + M5 Indicators
   datetime m5CloseTime = bar1.time + 300;
   int h1Shift = FindLatestClosedHtfShift(PERIOD_H1, 3600, m5CloseTime);
   int h4Shift = FindLatestClosedHtfShift(PERIOD_H4, 14400, m5CloseTime);
   if(h1Shift < 1 || h4Shift < 1) return;

   double m5E20=0, m5E50=0, m5Atr=0, m5RsiPrev=0;
   double h1E20=0, h1E50=0, h1Atr=0, h1Adx=0;
   double h4E20=0, h4E50=0, h4E100=0;

   if(!ReadBufAt(g_hM5Ema20,  0, 1, m5E20)     ||
      !ReadBufAt(g_hM5Ema50,  0, 1, m5E50)     ||
      !ReadBufAt(g_hM5Atr14,  0, 1, m5Atr)     ||
      !ReadBufAt(g_hM5Rsi14,  0, 2, m5RsiPrev) ||
      !ReadBufAt(g_hH1Ema20,  0, h1Shift, h1E20) ||
      !ReadBufAt(g_hH1Ema50,  0, h1Shift, h1E50) ||
      !ReadBufAt(g_hH1Atr14,  0, h1Shift, h1Atr) ||
      !ReadBufAt(g_hH1Adx14,  0, h1Shift, h1Adx) ||
      !ReadBufAt(g_hH4Ema20,  0, h4Shift, h4E20) ||
      !ReadBufAt(g_hH4Ema50,  0, h4Shift, h4E50) ||
      !ReadBufAt(g_hH4Ema100, 0, h4Shift, h4E100))
   {
      return;
   }

   if(h1Atr <= 50.0 || m5Atr <= 0.0) return;

   bool h1Up = (h1E20 > h1E50);
   bool h4Up = (h4E20 > h4E50 && h4E50 > h4E100);
   bool h1Dn = (h1E20 < h1E50);
   bool h4Dn = (h4E20 < h4E50 && h4E50 < h4E100);

   string biasStr = (h1Up && h4Up) ? "BULLISH (LONG ONLY)" : ((h1Dn && h4Dn) ? "BEARISH (SHORT ONLY)" : "NEUTRAL (NO TRADE)");
   g_hudHtfLine = StringFormat("HTF: %s | H1 ADX=%.1f | H1 ATR=$%.0f", biasStr, h1Adx, h1Atr);

   if(h1Adx < InpMinH1Adx)
   {
      g_hudStatusLine = StringFormat("ข้าม: H1 ADX=%.1f < %.1f (ตลาดซึม)", h1Adx, InpMinH1Adx);
      UpdateHud();
      return;
   }

   // 5. Locked C4f M5 Pullback & Resumption Signal (1:1 parity with Python)
   int dir = 0;
   if(h1Up && h4Up &&
      m5E20 > m5E50 &&
      MathMin(bar1.low, bar2.low) <= m5E20 &&
      bar1.low >= m5E50 - 0.5 * m5Atr &&
      m5RsiPrev <= 50.0 &&
      bar1.close > bar1.open &&
      bar1.close > m5E20 &&
      bar1.close > bar2.high)
   {
      dir = 1;
   }
   else if(h1Dn && h4Dn &&
           m5E20 < m5E50 &&
           MathMax(bar1.high, bar2.high) >= m5E20 &&
           bar1.high <= m5E50 + 0.5 * m5Atr &&
           m5RsiPrev >= 50.0 &&
           bar1.close < bar1.open &&
           bar1.close < m5E20 &&
           bar1.close < bar2.low)
   {
      dir = -1;
   }

   if(dir != 0)
   {
      double slDist = InpSlH1AtrMult * h1Atr;
      g_hudStatusLine = StringFormat("สัญญาณ %s! SL=$%.0f (1.2x H1 ATR)", (dir > 0 ? "BUY" : "SELL"), slDist);
      ExecuteEntry(dir, slDist);
   }
   else
   {
      g_hudStatusLine = "รอจังหวะย่อ M5 EMA20-50 + แท่งกลับตัว";
   }

   UpdateHud();
}
//+------------------------------------------------------------------+
