//+------------------------------------------------------------------+
//|                                     AuraQuant_CoreS2c_Prod.mq5   |
//|  Production EA: Core Strategy S2c2 (Asian Box ORB + Trail + EOD) |
//|  LOCKED PURE-RULE ENGINE: NO ML, NO Gemini, NO Parameter Tuning  |
//|  Ops Armor: Crash Recovery, SL/Close Retry, Market-Closed Guard, |
//|             Watchdog Heartbeat, Mobile Push, Compact HUD         |
//+------------------------------------------------------------------+
#property copyright "AuraQuant MT5"
#property version   "1.00"
#property strict

#include <Trade\Trade.mqh>

#define AQ_S2C_VERSION "S2c2_Prod_1.00"

//--- Inputs: Risk & Mode (Core S2c2 rules LOCKED 100% identical to validated Test EA)
input group "=== Core S2c2 Risk & Mode ==="
input double InpRiskPercent          = 2.50;   // Risk per trade (% Equity)
input double InpMaxLotSize           = 0.01;   // Max Lot cap (0.01 for 1,031 USC Cent | 10.00 for 10k test)
input double InpMaxRiskOvershootMult = 1.25;   // Hard-reject if MinLot pushes actual risk > N x target (0=off)
input bool   InpUseChandelierTrail   = true;   // true = S2c2 (Trail 2.5 ATR + EOD) | false = S2c1 (EOD Only)
input long   InpMagicNumber          = 202628; // Magic Number (S2c2 Production)

input group "=== Locked S2c2 Entry & Exit Rules (DO NOT TUNE ON OOS) ==="
input int    InpAsianEndHourExcl     = 7;      // Asian Box hours: 0 .. (N-1), i.e. 00:00-06:45
input int    InpMinAsianBars         = 16;     // Min closed M15 bars in Asian Box (4h)
input int    InpEntryStartHour       = 7;      // Entry window start hour (inclusive)
input int    InpEntryEndHour         = 15;     // Entry window end hour (inclusive)
input double InpMinBoxH1Atr          = 0.60;   // Min Box Width (x H1 ATR14)
input double InpMaxBoxH1Atr          = 2.50;   // Max Box Width (x H1 ATR14)
input double InpMinSlAtr             = 1.50;   // Min SL (x M15 ATR14)
input double InpMaxSlAtr             = 2.50;   // Max SL (x M15 ATR14)
input double InpTrailStartR          = 1.00;   // Activate OnNewBar Chandelier Trail after +R peak
input double InpTrailAtrMult         = 2.50;   // Chandelier Trail distance (x M15 ATR14)
input int    InpEodFlatHour          = 20;     // EOD Flat hour (bar1 >= HH:MM)
input int    InpEodFlatMinute        = 45;     // EOD Flat minute
input int    InpMaxHoldBars          = 64;     // Safety time stop in M15 bars

input group "=== Production Safety, Ops & Notifications ==="
input bool   InpAllowLiveAccount     = false;  // Safety gate: set true ONLY when ready for Live account
input bool   InpEnableHeartbeat      = true;   // Write 60s Watchdog heartbeat (Common\Files\aq_hb_*.txt)
input bool   InpPushNotifyMobile     = true;   // Mobile Push notifications (Entry/Close/Trail/MarketClosed)
input bool   InpPushOnTrailMove      = false;  // Also Push when Chandelier Trail moves SL (off = quieter)
input bool   InpShowHud              = true;   // Show compact HUD on chart
input bool   InpLogParityEvents      = true;   // Print structured entry/exit/reject log lines

//--- Runtime Globals
CTrade   g_trade;
int      g_hAtr14   = INVALID_HANDLE;
int      g_hH1Ema20 = INVALID_HANDLE;
int      g_hH1Ema50 = INVALID_HANDLE;
int      g_hH1Atr14 = INVALID_HANDLE;

bool     g_isTester = false;
bool     g_isVisual = false;

datetime g_lastBarTime           = 0;
datetime g_lastExitBarTime       = 0;
long     g_lastTradedDay         = -1;

ulong    g_posTicket             = 0;
double   g_posInitSlDist         = 0.0;
double   g_posPeakFav            = 0.0;
int      g_posHeldBars           = 0;
bool     g_pendingEodClose       = false;

datetime g_lastSlFailTs          = 0;
datetime g_nextCloseRetryTs      = 0;
bool     g_marketClosedAlertSent = false;
bool     g_slClosedAlertSent     = false;
datetime g_lastHeartbeatTs       = 0;

// Telemetry counters & HUD snapshot
int      g_hardRejectCount       = 0;
int      g_executedCount         = 0;
int      g_marketClosedEodCount  = 0;
string   g_hudBoxLine            = "Asian Box: รอข้อมูล...";
string   g_hudTrendLine          = "H1 Trend: -";
string   g_hudStatusLine         = "Status: พร้อมทำงาน";
string   g_hudPosLine            = "Position: ว่าง (0/1)";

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

//+------------------------------------------------------------------+
//| Crash Recovery: GlobalVariable + Atomic File State Persistence   |
//+------------------------------------------------------------------+
string GetStatePrefix()
{
   return StringFormat("AQ_S2C_%I64d_%s_%I64d_",
                       AccountInfoInteger(ACCOUNT_LOGIN),
                       SanitizeId(_Symbol),
                       InpMagicNumber);
}

string GetStateFileName()
{
   return StringFormat("aq_s2c_state_%I64d_%s_%I64d.txt",
                       AccountInfoInteger(ACCOUNT_LOGIN),
                       SanitizeId(_Symbol),
                       InpMagicNumber);
}

void SaveRuntimeState()
{
   if(g_isTester) return;

   string pfx = GetStatePrefix();
   GlobalVariableSet(pfx + "day",    (double)g_lastTradedDay);
   GlobalVariableSet(pfx + "exit",   (double)g_lastExitBarTime);
   GlobalVariableSet(pfx + "tk",     (double)g_posTicket);
   GlobalVariableSet(pfx + "sl",     g_posInitSlDist);
   GlobalVariableSet(pfx + "peak",   g_posPeakFav);
   GlobalVariableSet(pfx + "bars",   (double)g_posHeldBars);
   GlobalVariableSet(pfx + "peod",   g_pendingEodClose ? 1.0 : 0.0);

   string fn  = GetStateFileName();
   string tmp = fn + ".tmp";
   int fh = FileOpen(tmp, FILE_WRITE | FILE_TXT | FILE_ANSI | FILE_COMMON);
   if(fh != INVALID_HANDLE)
   {
      FileWriteString(fh, StringFormat("last_traded_day=%I64d\n", g_lastTradedDay));
      FileWriteString(fh, StringFormat("last_exit_bar=%I64d\n", (long)g_lastExitBarTime));
      FileWriteString(fh, StringFormat("pos_ticket=%I64u\n", g_posTicket));
      FileWriteString(fh, StringFormat("pos_init_sl=%.8f\n", g_posInitSlDist));
      FileWriteString(fh, StringFormat("pos_peak_fav=%.8f\n", g_posPeakFav));
      FileWriteString(fh, StringFormat("pos_held_bars=%d\n", g_posHeldBars));
      FileWriteString(fh, StringFormat("pending_eod=%d\n", g_pendingEodClose ? 1 : 0));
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
         if(k == "last_traded_day")      g_lastTradedDay   = (long)StringToInteger(v);
         else if(k == "last_exit_bar")   g_lastExitBarTime = (datetime)StringToInteger(v);
         else if(k == "pos_ticket")      g_posTicket       = (ulong)StringToInteger(v);
         else if(k == "pos_init_sl")     g_posInitSlDist   = StringToDouble(v);
         else if(k == "pos_peak_fav")    g_posPeakFav      = StringToDouble(v);
         else if(k == "pos_held_bars")   g_posHeldBars     = (int)StringToInteger(v);
         else if(k == "pending_eod")     g_pendingEodClose = (StringToInteger(v) != 0);
      }
      FileClose(fh);
      loadedFile = true;
   }

   if(!loadedFile)
   {
      string pfx = GetStatePrefix();
      if(GlobalVariableCheck(pfx + "day"))  g_lastTradedDay   = (long)GlobalVariableGet(pfx + "day");
      if(GlobalVariableCheck(pfx + "exit")) g_lastExitBarTime = (datetime)GlobalVariableGet(pfx + "exit");
      if(GlobalVariableCheck(pfx + "tk"))   g_posTicket       = (ulong)GlobalVariableGet(pfx + "tk");
      if(GlobalVariableCheck(pfx + "sl"))   g_posInitSlDist   = GlobalVariableGet(pfx + "sl");
      if(GlobalVariableCheck(pfx + "peak")) g_posPeakFav      = GlobalVariableGet(pfx + "peak");
      if(GlobalVariableCheck(pfx + "bars")) g_posHeldBars     = (int)GlobalVariableGet(pfx + "bars");
      if(GlobalVariableCheck(pfx + "peod")) g_pendingEodClose = (GlobalVariableGet(pfx + "peod") > 0.5);
   }
}

void ReconstructStateFromBrokerOnInit()
{
   if(g_isTester) return;

   // 1. Ensure g_lastTradedDay reflects any deal already executed today (prevents double entry after file wipe)
   datetime nowT = TimeCurrent();
   datetime dayStart = (datetime)((nowT / 86400) * 86400);
   if(HistorySelect(dayStart - 86400, nowT + 60))
   {
      int total = HistoryDealsTotal();
      for(int i = total - 1; i >= 0; i--)
      {
         ulong dl = HistoryDealGetTicket(i);
         if(dl == 0) continue;
         if(HistoryDealGetInteger(dl, DEAL_MAGIC) != InpMagicNumber) continue;
         if(HistoryDealGetString(dl, DEAL_SYMBOL) != _Symbol) continue;
         long entry = HistoryDealGetInteger(dl, DEAL_ENTRY);
         datetime dt = (datetime)HistoryDealGetInteger(dl, DEAL_TIME);
         if(entry == DEAL_ENTRY_IN)
         {
            long d = (long)(dt / 86400);
            if(d > g_lastTradedDay) g_lastTradedDay = d;
         }
         else if(entry == DEAL_ENTRY_OUT)
         {
            datetime barT = (datetime)((dt / 900) * 900);
            if(barT > g_lastExitBarTime) g_lastExitBarTime = barT;
         }
      }
   }

   // 2. If an open position exists, recover missing PeakFav / HeldBars from closed M15 bars since open
   ulong tk = 0;
   if(HasOurPosition(tk) && PositionSelectByTicket(tk))
   {
      int dir = (PositionGetInteger(POSITION_TYPE) == POSITION_TYPE_BUY) ? 1 : -1;
      double openPx = PositionGetDouble(POSITION_PRICE_OPEN);
      double curSl  = PositionGetDouble(POSITION_SL);
      datetime openT = (datetime)PositionGetInteger(POSITION_TIME);
      long openDay = (long)(openT / 86400);
      if(openDay > g_lastTradedDay) g_lastTradedDay = openDay;

      bool needRebuild = (g_posTicket != tk || g_posInitSlDist <= 0.0);
      if(needRebuild)
      {
         g_posTicket = tk;
         double a14Buf[1];
         double fallbackSl = (CopyBuffer(g_hAtr14, 0, 1, 1, a14Buf) == 1 && a14Buf[0] > 0.0)
                             ? (InpMinSlAtr * a14Buf[0]) : (15.0);
         g_posInitSlDist = (curSl > 0.0) ? MathAbs(openPx - curSl) : fallbackSl;
         g_posPeakFav = 0.0;
         g_posHeldBars = 0;
         g_pendingEodClose = false;

         MqlRates hist[];
         int copied = CopyRates(_Symbol, PERIOD_CURRENT, 1, 96, hist);
         for(int i = 0; i < copied; i++)
         {
            if(hist[i].time < (datetime)((openT / 900) * 900)) continue;
            g_posHeldBars++;
            double fav = (dir > 0) ? (hist[i].high - openPx) : (openPx - hist[i].low);
            if(fav > g_posPeakFav) g_posPeakFav = fav;
            MqlDateTime dti;
            TimeToStruct(hist[i].time, dti);
            if(dti.hour > InpEodFlatHour || (dti.hour == InpEodFlatHour && dti.min >= InpEodFlatMinute))
               g_pendingEodClose = true;
         }
         PrintFormat("Crash Recovery [%s #%I64u]: rebuilt InitSl=%.3f PeakFav=%.3f HeldBars=%d PendingEOD=%s",
                     _Symbol, tk, g_posInitSlDist, g_posPeakFav, g_posHeldBars, (g_pendingEodClose ? "YES" : "NO"));
         SaveRuntimeState();
      }
   }
   else if(g_posTicket != 0)
   {
      // Position closed while MT5 was offline
      g_posTicket = 0;
      g_posInitSlDist = 0.0;
      g_posPeakFav = 0.0;
      g_posHeldBars = 0;
      g_pendingEodClose = false;
      SaveRuntimeState();
   }
}

//+------------------------------------------------------------------+
//| Watchdog Heartbeat (100% compatible with mt5_heartbeat_watchdog) |
//+------------------------------------------------------------------+
void WriteHeartbeatFile()
{
   if(g_isTester || !InpEnableHeartbeat) return;
   ulong tk = 0;
   int openCnt = HasOurPosition(tk) ? 1 : 0;
   bool algoOk = (TerminalInfoInteger(TERMINAL_TRADE_ALLOWED) != 0 && MQLInfoInteger(MQL_TRADE_ALLOWED) != 0);

   string fn = StringFormat("aq_hb_%I64d_%s_M15_%I64d.txt",
                            AccountInfoInteger(ACCOUNT_LOGIN),
                            SanitizeId(_Symbol),
                            InpMagicNumber);
   string tmp = fn + ".tmp";
   int fh = FileOpen(tmp, FILE_WRITE | FILE_TXT | FILE_ANSI | FILE_COMMON);
   if(fh != INVALID_HANDLE)
   {
      FileWriteString(fh, StringFormat("login=%I64d\n", AccountInfoInteger(ACCOUNT_LOGIN)));
      FileWriteString(fh, StringFormat("sym=%s\n", _Symbol));
      FileWriteString(fh, "tf=M15\n");
      FileWriteString(fh, StringFormat("version=%s\n", AQ_S2C_VERSION));
      FileWriteString(fh, StringFormat("equity=%.2f\n", AccountInfoDouble(ACCOUNT_EQUITY)));
      FileWriteString(fh, StringFormat("open_pos=%d\n", openCnt));
      FileWriteString(fh, StringFormat("algo_ok=%d\n", algoOk ? 1 : 0));
      FileWriteString(fh, StringFormat("ts_utc=%I64d\n", (long)TimeGMT()));
      FileClose(fh);
      FileMove(tmp, FILE_COMMON, fn, FILE_COMMON | FILE_REWRITE);
      g_lastHeartbeatTs = TimeCurrent();
   }
}

//+------------------------------------------------------------------+
//| Safe Lot Sizing (Exact S2c2 formula + Hard-Reject Guard)         |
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
//| Safe SL Modify & Safe Position Close (Market-Closed & Retry)     |
//+------------------------------------------------------------------+
bool SafeModifyPositionSL(ulong tk, double newSl)
{
   if(!IsTradeSessionOpenNow())
   {
      if(!g_slClosedAlertSent)
      {
         g_slClosedAlertSent = true;
         PrintFormat("AuraQuant S2c2 [%s #%I64u]: Skip SL Trail modify — Market Closed", _Symbol, tk);
      }
      return false;
   }
   if(g_lastSlFailTs > 0 && (TimeCurrent() - g_lastSlFailTs) < 15)
      return false;

   for(int attempt = 1; attempt <= 2; attempt++)
   {
      if(g_trade.PositionModify(tk, newSl, 0.0))
      {
         g_lastSlFailTs = 0;
         g_slClosedAlertSent = false;
         return true;
      }
      uint rc = g_trade.ResultRetcode();
      if(IsMarketClosedRetcode(rc))
      {
         if(!g_slClosedAlertSent)
         {
            g_slClosedAlertSent = true;
            PrintFormat("AuraQuant S2c2 [%s #%I64u]: SL modify skipped (rc=%u Market Closed)", _Symbol, tk, rc);
         }
         g_lastSlFailTs = TimeCurrent();
         return false;
      }
      if(!IsTransientRetcode(rc) || attempt == 2)
      {
         PrintFormat("AuraQuant S2c2 [%s #%I64u]: SL modify failed rc=%u (%s)", _Symbol, tk, rc, g_trade.ResultRetcodeDescription());
         g_lastSlFailTs = TimeCurrent();
         return false;
      }
      if(!g_isTester) Sleep(150);
   }
   return false;
}

bool TryClosePositionSafe(ulong tk, const string reason, datetime exitBarStamp)
{
   if(!PositionSelectByTicket(tk))
   {
      g_pendingEodClose = false;
      g_marketClosedAlertSent = false;
      SaveRuntimeState();
      return true;
   }

   if(!IsTradeSessionOpenNow())
   {
      g_pendingEodClose = true;
      g_nextCloseRetryTs = TimeCurrent() + 60;
      g_marketClosedEodCount++;
      if(!g_marketClosedAlertSent)
      {
         g_marketClosedAlertSent = true;
         string alertMsg = StringFormat("AQ S2c2 %s: ตลาดปิดก่อน 20:45 (%s) — รอปิดไม้ #%I64u อัตโนมัติทันทีที่ตลาดเปิด",
                                        _Symbol, reason, tk);
         Print(alertMsg);
         NotifyPush(alertMsg);
      }
      SaveRuntimeState();
      return false;
   }

   for(int attempt = 1; attempt <= 2; attempt++)
   {
      if(g_trade.PositionClose(tk))
      {
         g_lastExitBarTime       = exitBarStamp;
         g_pendingEodClose       = false;
         g_marketClosedAlertSent = false;
         g_nextCloseRetryTs      = 0;
         SaveRuntimeState();
         return true;
      }
      uint rc = g_trade.ResultRetcode();
      if(IsMarketClosedRetcode(rc))
      {
         g_pendingEodClose  = true;
         g_nextCloseRetryTs = TimeCurrent() + 300; // Wait 5 min on unscheduled holiday close (zero spam)
         g_marketClosedEodCount++;
         if(!g_marketClosedAlertSent)
         {
            g_marketClosedAlertSent = true;
            string alertMsg = StringFormat("AQ S2c2 %s: ตลาดปิดก่อนเวลา (rc=%u) — รอปิดไม้ #%I64u อัตโนมัติเมื่อตลาดเปิด",
                                           _Symbol, rc, tk);
            Print(alertMsg);
            NotifyPush(alertMsg);
         }
         SaveRuntimeState();
         return false;
      }
      if(!IsTransientRetcode(rc) || attempt == 2)
      {
         g_pendingEodClose  = true;
         g_nextCloseRetryTs = TimeCurrent() + 15;
         PrintFormat("AuraQuant S2c2 [%s #%I64u]: Close failed rc=%u (%s) — retry in 15s",
                     _Symbol, tk, rc, g_trade.ResultRetcodeDescription());
         SaveRuntimeState();
         return false;
      }
      if(!g_isTester) Sleep(150);
   }
   return false;
}

//+------------------------------------------------------------------+
//| Exact Asian Box Reconstruction (Stateless, 100% Python Parity)   |
//+------------------------------------------------------------------+
bool ComputeAsianBoxForDay(long targetDay, double &outHi, double &outLo, int &outCnt)
{
   outHi  = -1e18;
   outLo  =  1e18;
   outCnt = 0;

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
//| Compact Minimal HUD (Chart Only — Skipped in Headless Tester)    |
//+------------------------------------------------------------------+
void SetHudLabel(const string name, int x, int y, const string text, color clr, int fontSize = 9)
{
   if(ObjectFind(0, name) < 0)
   {
      ObjectCreate(0, name, OBJ_LABEL, 0, 0, 0);
      ObjectSetInteger(0, name, OBJPROP_CORNER, CORNER_LEFT_UPPER);
      ObjectSetInteger(0, name, OBJPROP_SELECTABLE, false);
      ObjectSetInteger(0, name, OBJPROP_HIDDEN, true);
      ObjectSetString(0, name, OBJPROP_FONT, "Consolas");
   }
   ObjectSetInteger(0, name, OBJPROP_XDISTANCE, x);
   ObjectSetInteger(0, name, OBJPROP_YDISTANCE, y);
   ObjectSetInteger(0, name, OBJPROP_FONTSIZE, fontSize);
   ObjectSetInteger(0, name, OBJPROP_COLOR, clr);
   ObjectSetString(0, name, OBJPROP_TEXT, text);
}

void UpdateCompactHud()
{
   if(!InpShowHud || (g_isTester && !g_isVisual)) return;

   string bg = "AQ_S2C_HUD_BG";
   if(ObjectFind(0, bg) < 0)
   {
      ObjectCreate(0, bg, OBJ_RECTANGLE_LABEL, 0, 0, 0);
      ObjectSetInteger(0, bg, OBJPROP_CORNER, CORNER_LEFT_UPPER);
      ObjectSetInteger(0, bg, OBJPROP_XDISTANCE, 12);
      ObjectSetInteger(0, bg, OBJPROP_YDISTANCE, 18);
      ObjectSetInteger(0, bg, OBJPROP_XSIZE, 380);
      ObjectSetInteger(0, bg, OBJPROP_YSIZE, 118);
      ObjectSetInteger(0, bg, OBJPROP_BGCOLOR, C'18,22,28');
      ObjectSetInteger(0, bg, OBJPROP_BORDER_COLOR, C'55,65,81');
      ObjectSetInteger(0, bg, OBJPROP_BORDER_TYPE, BORDER_FLAT);
      ObjectSetInteger(0, bg, OBJPROP_SELECTABLE, false);
      ObjectSetInteger(0, bg, OBJPROP_HIDDEN, true);
   }

   string modeTag = InpUseChandelierTrail ? "S2c2 (Trail+EOD)" : "S2c1 (EOD Only)";
   string liveTag = (AccountInfoInteger(ACCOUNT_TRADE_MODE) == ACCOUNT_TRADE_MODE_REAL)
                    ? (InpAllowLiveAccount ? "LIVE" : "LIVE-BLOCKED")
                    : "DEMO";

   SetHudLabel("AQ_S2C_HUD_L0", 22, 26, StringFormat("AuraQuant %s | %s M15 [%s]", modeTag, _Symbol, liveTag), C'245,196,81', 10);
   SetHudLabel("AQ_S2C_HUD_L1", 22, 46, g_hudTrendLine,  C'210,220,235', 9);
   SetHudLabel("AQ_S2C_HUD_L2", 22, 62, g_hudBoxLine,    C'180,210,200', 9);
   SetHudLabel("AQ_S2C_HUD_L3", 22, 78, g_hudPosLine,    C'160,225,180', 9);
   SetHudLabel("AQ_S2C_HUD_L4", 22, 94, g_hudStatusLine, C'185,195,210', 9);
   SetHudLabel("AQ_S2C_HUD_L5", 22, 110, StringFormat("Eq: %.2f | Risk: %.2f%% (MaxLot %.2f) | Rej: %d",
                                                      AccountInfoDouble(ACCOUNT_EQUITY), InpRiskPercent, InpMaxLotSize, g_hardRejectCount),
               C'150,165,185', 8);
}

void ClearHudObjects()
{
   ObjectsDeleteAll(0, "AQ_S2C_HUD_");
}

//+------------------------------------------------------------------+
//| Lifecycle: OnInit / OnDeinit / OnTimer / OnTradeTransaction      |
//+------------------------------------------------------------------+
int OnInit()
{
   g_isTester = (MQLInfoInteger(MQL_TESTER) != 0);
   g_isVisual = (MQLInfoInteger(MQL_VISUAL_MODE) != 0);

   if(Period() != PERIOD_M15)
      Print("WARNING: AuraQuant_CoreS2c_Prod is locked for M15!");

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

   g_lastBarTime           = 0;
   g_lastExitBarTime       = 0;
   g_lastTradedDay         = -1;
   g_posTicket             = 0;
   g_posInitSlDist         = 0.0;
   g_posPeakFav            = 0.0;
   g_posHeldBars           = 0;
   g_pendingEodClose       = false;
   g_lastSlFailTs          = 0;
   g_nextCloseRetryTs      = 0;
   g_marketClosedAlertSent = false;
   g_slClosedAlertSent     = false;
   g_hardRejectCount       = 0;
   g_executedCount         = 0;
   g_marketClosedEodCount  = 0;

   LoadRuntimeState();
   ReconstructStateFromBrokerOnInit();

   if(!g_isTester)
   {
      EventSetTimer(60);
      WriteHeartbeatFile();
      UpdateCompactHud();
   }
   return INIT_SUCCEEDED;
}

void OnDeinit(const int reason)
{
   if(!g_isTester)
   {
      EventKillTimer();
      SaveRuntimeState();
      ClearHudObjects();
   }
   if(g_hAtr14   != INVALID_HANDLE) IndicatorRelease(g_hAtr14);
   if(g_hH1Ema20 != INVALID_HANDLE) IndicatorRelease(g_hH1Ema20);
   if(g_hH1Ema50 != INVALID_HANDLE) IndicatorRelease(g_hH1Ema50);
   if(g_hH1Atr14 != INVALID_HANDLE) IndicatorRelease(g_hH1Atr14);

   if(InpLogParityEvents)
      PrintFormat("S2C_PROD_SUMMARY|executed=%d|hard_rejected=%d|market_closed_eod_events=%d",
                  g_executedCount, g_hardRejectCount, g_marketClosedEodCount);
}

void OnTimer()
{
   if(g_isTester) return;
   WriteHeartbeatFile();
   UpdateCompactHud();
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
            double px  = HistoryDealGetDouble(trans.deal, DEAL_PRICE);
            double pnl = HistoryDealGetDouble(trans.deal, DEAL_PROFIT)
                       + HistoryDealGetDouble(trans.deal, DEAL_SWAP)
                       + HistoryDealGetDouble(trans.deal, DEAL_COMMISSION);
            string tag = InpUseChandelierTrail ? "S2c2" : "S2c1";

            if(InpLogParityEvents)
               PrintFormat("PARITY_EXIT|%s|%s|px=%.3f|pnl=%.2f",
                           tag,
                           TimeToString((datetime)HistoryDealGetInteger(trans.deal, DEAL_TIME), TIME_DATE|TIME_MINUTES),
                           px, pnl);

            NotifyPush(StringFormat("AQ %s CLOSE %s | %+.2f | Eq %.2f",
                                    tag, _Symbol, pnl, AccountInfoDouble(ACCOUNT_EQUITY)));

            g_posTicket             = 0;
            g_posInitSlDist         = 0.0;
            g_posPeakFav            = 0.0;
            g_posHeldBars           = 0;
            g_pendingEodClose       = false;
            g_marketClosedAlertSent = false;
            g_slClosedAlertSent     = false;
            g_nextCloseRetryTs      = 0;
            g_hudPosLine            = "Position: ว่าง (0/1)";
            SaveRuntimeState();
            UpdateCompactHud();
         }
      }
   }
}

//+------------------------------------------------------------------+
//| OnNewBar EOD Flat + Chandelier Trail (100% Locked S2c2 Logic)    |
//+------------------------------------------------------------------+
void ManageOpenPositionOnNewBar(const MqlRates &bar1, double atr1)
{
   ulong tk = 0;
   if(!HasOurPosition(tk))
   {
      if(g_posTicket != 0 || g_pendingEodClose)
      {
         g_posTicket = 0;
         g_posInitSlDist = 0.0;
         g_posPeakFav = 0.0;
         g_posHeldBars = 0;
         g_pendingEodClose = false;
         g_marketClosedAlertSent = false;
         SaveRuntimeState();
      }
      g_hudPosLine = "Position: ว่าง (0/1)";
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

   // 1. Locked EOD Flat check (20:45 or MaxHold 64 bars) with Market-Closed safety
   MqlDateTime dt1;
   TimeToStruct(bar1.time, dt1);
   bool isEod     = (dt1.hour > InpEodFlatHour || (dt1.hour == InpEodFlatHour && dt1.min >= InpEodFlatMinute));
   bool isMaxHold = (InpMaxHoldBars > 0 && g_posHeldBars >= InpMaxHoldBars);

   if(isEod || isMaxHold || g_pendingEodClose)
   {
      string why = isEod ? "EOD 20:45" : (isMaxHold ? "MaxHold 64B" : "Pending EOD");
      TryClosePositionSafe(tk, why, bar1.time);
      g_hudPosLine = StringFormat("Position: %s #%I64u (%s)", (dir > 0 ? "BUY" : "SELL"), tk, g_pendingEodClose ? "รอตลาดเปิดปิดไม้" : "ปิดแล้ว");
      return;
   }

   // 2. Locked OnNewBar Chandelier Trail (S2c2 mode ONLY — strictly closed bar1!)
   double fav = (dir > 0) ? (bar1.high - openPx) : (openPx - bar1.low);
   if(fav > g_posPeakFav) g_posPeakFav = fav;
   double rPeak = g_posPeakFav / MathMax(g_posInitSlDist, 1e-9);
   double curR  = ((dir > 0) ? (bar1.close - openPx) : (openPx - bar1.close)) / MathMax(g_posInitSlDist, 1e-9);
   g_hudPosLine = StringFormat("Pos: %s | Now %+.2fR | Peak %+.2fR | SL %.2f",
                               (dir > 0 ? "BUY" : "SELL"), curR, rPeak, curSl);

   if(InpUseChandelierTrail && rPeak >= InpTrailStartR - 1e-9)
   {
      double cand = (dir > 0) ? (bar1.close - InpTrailAtrMult * atr1) : (bar1.close + InpTrailAtrMult * atr1);
      cand = NormalizeDouble(cand, _Digits);

      double minStop = (double)MathMax(SymbolInfoInteger(_Symbol, SYMBOL_TRADE_STOPS_LEVEL),
                                       SymbolInfoInteger(_Symbol, SYMBOL_TRADE_FREEZE_LEVEL)) * _Point;
      double bid = SymbolInfoDouble(_Symbol, SYMBOL_BID);
      double ask = SymbolInfoDouble(_Symbol, SYMBOL_ASK);

      bool moved = false;
      if(dir > 0)
      {
         if(cand > curSl + _Point && cand < bar1.close && (bid - cand) > minStop + _Point)
            moved = SafeModifyPositionSL(tk, cand);
      }
      else
      {
         if((curSl <= 0.0 || cand < curSl - _Point) && cand > bar1.close && (cand - ask) > minStop + _Point)
            moved = SafeModifyPositionSL(tk, cand);
      }
      if(moved && InpPushOnTrailMove)
         NotifyPush(StringFormat("AQ S2c2 TRAIL %s: SL -> %.3f (Peak +%.2fR)", _Symbol, cand, rPeak));
   }

   SaveRuntimeState();
}

//+------------------------------------------------------------------+
//| Main Tick Handler                                                |
//+------------------------------------------------------------------+
void OnTick()
{
   // 0. If a previous EOD close hit Market Closed (e.g. Black Friday 19:44 UTC), close immediately once market reopens!
   if(g_pendingEodClose && TimeCurrent() >= g_nextCloseRetryTs)
   {
      ulong pendTk = 0;
      if(HasOurPosition(pendTk))
         TryClosePositionSafe(pendTk, "Market Reopen EOD", iTime(_Symbol, PERIOD_CURRENT, 0));
      else
      {
         g_pendingEodClose = false;
         g_marketClosedAlertSent = false;
         SaveRuntimeState();
      }
   }

   // Strictly OnNewBar execution for ALL strategy logic (100% Python & Test EA parity)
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

   string h1DirStr = (h1Ema20[0] > h1Ema50[0]) ? "UP" : ((h1Ema20[0] < h1Ema50[0]) ? "DOWN" : "FLAT");
   g_hudTrendLine = StringFormat("H1 Trend: %s | H1 ATR: %.2f | M15 ATR: %.2f", h1DirStr, ha, a14);

   // 1. Manage open position strictly on closed bar1 (EOD Flat + OnNewBar Chandelier Trail)
   ManageOpenPositionOnNewBar(bar1, a14);

   // 2. Demo-First Live Account Safety Gate (never blocks Strategy Tester!)
   if(!g_isTester && !InpAllowLiveAccount && AccountInfoInteger(ACCOUNT_TRADE_MODE) == ACCOUNT_TRADE_MODE_REAL)
   {
      g_hudStatusLine = "Status: บล็อกบัญชีจริง (ตั้ง InpAllowLiveAccount=true)";
      UpdateCompactHud();
      return;
   }
   if(!g_isTester && (TerminalInfoInteger(TERMINAL_TRADE_ALLOWED) == 0 || MQLInfoInteger(MQL_TRADE_ALLOWED) == 0))
   {
      g_hudStatusLine = "Status: ปุ่ม Algo Trading ปิดอยู่";
      UpdateCompactHud();
      return;
   }

   // 3. Reconstruct Asian Box for HUD & Entry
   long curDay = (long)(bar1.time / 86400);
   double boxHi = 0.0, boxLo = 0.0;
   int boxCnt = 0;
   bool boxReady = ComputeAsianBoxForDay(curDay, boxHi, boxLo, boxCnt);
   double boxW = boxReady ? (boxHi - boxLo) : 0.0;
   bool boxWidthOk = (boxReady && boxW >= InpMinBoxH1Atr * ha && boxW <= InpMaxBoxH1Atr * ha);

   if(boxReady)
      g_hudBoxLine = StringFormat("Box(00-06): %.1f-%.1f (W %.1f = %.2fx H1ATR %s)",
                                  boxLo, boxHi, boxW, boxW / ha, (boxWidthOk ? "OK" : "SKIP"));
   else
      g_hudBoxLine = StringFormat("Box(00-06): กำลังเก็บแท่ง (%d/%d)", boxCnt, InpMinAsianBars);

   // 4. Strict Non-Overlapping & 1 Trade Per UTC Day
   ulong activeTk = 0;
   if(HasOurPosition(activeTk))
   {
      g_hudStatusLine = "Status: ถือออเดอร์ (รอ Trail / EOD 20:45)";
      UpdateCompactHud();
      return;
   }
   if(g_lastExitBarTime > 0 && bar1.time <= g_lastExitBarTime)
   {
      UpdateCompactHud();
      return;
   }

   MqlDateTime dt;
   TimeToStruct(bar1.time, dt);
   if(dt.hour < InpEntryStartHour || dt.hour > InpEntryEndHour)
   {
      g_hudStatusLine = StringFormat("Status: นอกเวลาเข้า (%02d:00, เทรด 07-15 UTC)", dt.hour);
      UpdateCompactHud();
      return;
   }
   if(curDay == g_lastTradedDay)
   {
      g_hudStatusLine = "Status: เทรดครบ 1 ไม้ของวันนี้แล้ว";
      UpdateCompactHud();
      return;
   }
   if(!boxWidthOk)
   {
      g_hudStatusLine = "Status: กรอบเอเชียไม่อยู่ในเกณฑ์ 0.6-2.5x H1ATR";
      UpdateCompactHud();
      return;
   }

   // 5. Locked S2c2 Breakout Entry Condition (100% identical to Test EA & Python)
   double c = bar1.close;
   int direction = 0;
   if(c > boxHi && h1Ema20[0] > h1Ema50[0])
      direction = 1;
   else if(c < boxLo && h1Ema20[0] < h1Ema50[0])
      direction = -1;

   if(direction == 0)
   {
      g_hudStatusLine = "Status: รอปิดทะลุกรอบเอเชียตามเทรนด์ H1";
      UpdateCompactHud();
      return;
   }

   double slDist = MathMax(InpMinSlAtr * a14, MathMin(InpMaxSlAtr * a14, boxW));
   double actualRiskPct = 0.0;
   bool hardRejected = false;
   double lot = ComputeSafeLot(slDist, actualRiskPct, hardRejected);

   if(lot <= 0.0)
   {
      if(hardRejected)
      {
         g_lastTradedDay = curDay; // Mark breakout day consumed: no late chasing & no 15-min push spam
         g_hardRejectCount++;
         SaveRuntimeState();
         string rejMsg = StringFormat("HARD_REJECT|%s|%s|slDist=%.2f|actualRisk=%.2f%%>cap=%.2f%%",
                                      TimeToString(bar0Time, TIME_DATE|TIME_MINUTES),
                                      (direction > 0 ? "BUY" : "SELL"),
                                      slDist, actualRiskPct, InpRiskPercent * InpMaxRiskOvershootMult);
         if(InpLogParityEvents) Print(rejMsg);
         g_hudStatusLine = StringFormat("Hard-Reject: SL กว้าง (Risk %.2f%% > %.2f%%)", actualRiskPct, InpRiskPercent * InpMaxRiskOvershootMult);
         NotifyPush(StringFormat("AQ S2c2 SKIP %s: Hard-Reject (SL %.1f, Risk %.2f%% > %.2f%%)",
                                 _Symbol, slDist, actualRiskPct, InpRiskPercent * InpMaxRiskOvershootMult));
      }
      UpdateCompactHud();
      return;
   }

   if(!IsTradeSessionOpenNow())
   {
      g_hudStatusLine = "Status: ตลาดปิด (งดเปิดไม้)";
      UpdateCompactHud();
      return;
   }

   double entryPx = (direction > 0) ? SymbolInfoDouble(_Symbol, SYMBOL_ASK) : SymbolInfoDouble(_Symbol, SYMBOL_BID);
   double slPx    = NormalizeDouble((direction > 0) ? (entryPx - slDist) : (entryPx + slDist), _Digits);
   string tag     = InpUseChandelierTrail ? "S2c2" : "S2c1";
   string comment = InpUseChandelierTrail ? "AQ_S2c2_Prod" : "AQ_S2c1_Prod";

   bool ok = (direction > 0)
             ? g_trade.Buy(lot, _Symbol, 0.0, slPx, 0.0, comment)
             : g_trade.Sell(lot, _Symbol, 0.0, slPx, 0.0, comment);

   if(ok)
   {
      g_lastTradedDay = curDay;
      g_executedCount++;
      ulong newTk = 0;
      if(HasOurPosition(newTk))
      {
         g_posTicket     = newTk;
         g_posInitSlDist = slDist;
         g_posPeakFav    = 0.0;
         g_posHeldBars   = 0;
         g_pendingEodClose = false;
         g_marketClosedAlertSent = false;
         g_slClosedAlertSent = false;
      }
      SaveRuntimeState();

      if(InpLogParityEvents)
         PrintFormat("PARITY_ENTRY|%s|%s|%s|lot=%.2f|px=%.3f|sl=%.3f|slDist=%.3f|risk=%.2f%%",
                     tag, TimeToString(bar0Time, TIME_DATE|TIME_MINUTES),
                     (direction > 0 ? "BUY" : "SELL"), lot, entryPx, slPx, slDist, actualRiskPct);

      NotifyPush(StringFormat("AQ %s OPEN %s %s %.2f @ %.2f | SL %.2f (Risk %.2f%%)",
                              tag, _Symbol, (direction > 0 ? "BUY" : "SELL"), lot, entryPx, slPx, actualRiskPct));
      g_hudStatusLine = StringFormat("Status: เปิด %s %.2f lot (Risk %.2f%%)", (direction > 0 ? "BUY" : "SELL"), lot, actualRiskPct);
   }
   else
   {
      PrintFormat("AuraQuant S2c2 OPEN FAILED [%s]: rc=%u (%s)", _Symbol, g_trade.ResultRetcode(), g_trade.ResultRetcodeDescription());
      g_hudStatusLine = StringFormat("Status: เปิดไม้ไม่สำเร็จ (rc=%u)", g_trade.ResultRetcode());
   }
   UpdateCompactHud();
}
//+------------------------------------------------------------------+
