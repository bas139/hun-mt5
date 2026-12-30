//+------------------------------------------------------------------+
//|                                       AuraQuant_Reliability.mqh  |
//|  Post-API Price Drift Guard, Crash Recovery (GV Persistence),    |
//|  1-Minute Watchdog Heartbeat, and Gemini A/B Counterfactual CSV  |
//+------------------------------------------------------------------+
#ifndef __AURAQUANT_RELIABILITY_MQH__
#define __AURAQUANT_RELIABILITY_MQH__

string AQ_RelSanitizeToken(const string s)
{
   string out = "";
   int len = StringLen(s);
   for(int i = 0; i < len; i++)
   {
      ushort ch = StringGetCharacter(s, i);
      bool ok = ((ch >= 'A' && ch <= 'Z') || (ch >= 'a' && ch <= 'z') || (ch >= '0' && ch <= '9') || ch == '_');
      out += ok ? ShortToString(ch) : "_";
   }
   return (StringLen(out) > 0) ? out : "UNK";
}

string AQ_RelCsvField(const string s)
{
   string clean = s;
   StringReplace(clean, "\r", " ");
   StringReplace(clean, "\n", " ");
   StringReplace(clean, "\"", "\"\"");
   return "\"" + clean + "\"";
}

int AQ_RelDayKeyToInt(const string dayKey)
{
   string digits = dayKey;
   StringReplace(digits, "-", "");
   return (int)StringToInteger(digits);
}

string AQ_RelStatePrefix(const long login, const string sym, const string tfName, const long magic)
{
   long loginTail = (login >= 0) ? (login % 1000000) : 0;
   long magicTail = (magic >= 0) ? (magic % 10000) : 0;
   string sTok    = StringSubstr(AQ_RelSanitizeToken(sym), 0, 10);
   string tfTok   = StringSubstr(AQ_RelSanitizeToken(tfName), 0, 4);
   return StringFormat("AQ_%I64d_%I64d_%s_%s_", loginTail, magicTail, sTok, tfTok);
}

string AQ_RelTicketPrefix(const ulong ticket)
{
   return StringFormat("AQ_T_%I64u_", ticket);
}

string AQ_RelHeartbeatFileName(const long login, const string sym, const string tfName)
{
   return StringFormat("aq_hb_%I64d_%s_%s.txt",
                       login,
                       AQ_RelSanitizeToken(sym),
                       AQ_RelSanitizeToken(tfName));
}

//+------------------------------------------------------------------+
//| 1. Post-API Latency, Price Drift & Spread Guard                  |
//+------------------------------------------------------------------+
bool AQ_CheckPostApiGuard(const int dir,
                          const double sigPrice,
                          const double slDist,
                          const double atrVal,
                          const double maxSpreadAtrRatio,
                          const ulong reqStartMs,
                          const int maxLatencyMs,
                          const double maxDriftSlPct,
                          double &outLiveEntry,
                          double &outDriftSlPct,
                          ulong &outLatencyMs,
                          string &outAbortReason)
{
   ulong nowMs = GetTickCount64();
   outLatencyMs = (nowMs >= reqStartMs) ? (nowMs - reqStartMs) : 0;

   double ask = SymbolInfoDouble(_Symbol, SYMBOL_ASK);
   double bid = SymbolInfoDouble(_Symbol, SYMBOL_BID);
   outLiveEntry = (dir > 0) ? ask : bid;

   double safeSl = MathMax(slDist, 10.0 * _Point);
   double drift  = MathAbs(outLiveEntry - sigPrice);
   outDriftSlPct = (drift / safeSl) * 100.0;

   double spreadPx  = MathMax(ask - bid, 0.0);
   double spreadAtr = (atrVal > 0.0) ? (spreadPx / atrVal) : 0.0;

   if(maxLatencyMs > 0 && outLatencyMs > (ulong)maxLatencyMs)
   {
      outAbortReason = StringFormat("API ช้าเกินเกณฑ์ (%I64ums > %dms)", outLatencyMs, maxLatencyMs);
      return false;
   }
   if(maxDriftSlPct > 0.0 && outDriftSlPct > maxDriftSlPct)
   {
      outAbortReason = StringFormat("ราคาวิ่งหนีหลังรอ API (Drift %.1f%% > %.0f%% SL)", outDriftSlPct, maxDriftSlPct);
      return false;
   }
   if(maxSpreadAtrRatio > 0.0 && spreadAtr > maxSpreadAtrRatio)
   {
      outAbortReason = StringFormat("สเปรดถ่างหลังรอ API (%.2fx > %.2fx ATR)", spreadAtr, maxSpreadAtrRatio);
      return false;
   }

   outAbortReason = "";
   return true;
}

//+------------------------------------------------------------------+
//| 2. Crash Recovery: Bot State & Per-Ticket Peak Persistence (GVs) |
//+------------------------------------------------------------------+
void AQ_SaveBotRuntimeState(const long login,
                            const string sym,
                            const string tfName,
                            const long magic,
                            const int consecutiveLosses,
                            const datetime lastLossBarTime,
                            const string dayKey,
                            const double dayStartEquity,
                            const double peakEquity)
{
   if(MQLInfoInteger(MQL_TESTER) != 0)
      return;

   string pfx = AQ_RelStatePrefix(login, sym, tfName, magic);
   GlobalVariableSet(pfx + "LOSS", (double)MathMax(0, consecutiveLosses));
   GlobalVariableSet(pfx + "LBAR", (double)lastLossBarTime);
   if(StringLen(dayKey) > 0)
      GlobalVariableSet(pfx + "DAYK", (double)AQ_RelDayKeyToInt(dayKey));
   if(dayStartEquity > 0.0)
      GlobalVariableSet(pfx + "DYEQ", dayStartEquity);
   if(peakEquity > 0.0)
      GlobalVariableSet(pfx + "PKEQ", peakEquity);
}

bool AQ_LoadBotRuntimeState(const long login,
                            const string sym,
                            const string tfName,
                            const long magic,
                            const string curDayKey,
                            int &consecutiveLosses,
                            datetime &lastLossBarTime,
                            string &dayKey,
                            double &dayStartEquity,
                            double &peakEquity)
{
   if(MQLInfoInteger(MQL_TESTER) != 0)
      return false;

   string pfx = AQ_RelStatePrefix(login, sym, tfName, magic);
   bool restored = false;

   if(GlobalVariableCheck(pfx + "LOSS"))
   {
      consecutiveLosses = MathMax(0, (int)MathRound(GlobalVariableGet(pfx + "LOSS")));
      restored = true;
   }
   if(GlobalVariableCheck(pfx + "LBAR"))
   {
      long savedBar = (long)MathRound(GlobalVariableGet(pfx + "LBAR"));
      if(savedBar > 0)
      {
         lastLossBarTime = (datetime)savedBar;
         restored = true;
      }
   }

   int curDayInt = AQ_RelDayKeyToInt(curDayKey);
   if(GlobalVariableCheck(pfx + "DAYK") && GlobalVariableCheck(pfx + "DYEQ"))
   {
      int savedDayInt = (int)MathRound(GlobalVariableGet(pfx + "DAYK"));
      double savedDayEq = GlobalVariableGet(pfx + "DYEQ");
      if(savedDayInt == curDayInt && savedDayEq > 0.0)
      {
         dayKey = curDayKey;
         dayStartEquity = savedDayEq;
         restored = true;
      }
   }

   if(GlobalVariableCheck(pfx + "PKEQ"))
   {
      double savedPeak = GlobalVariableGet(pfx + "PKEQ");
      if(savedPeak > peakEquity && savedPeak > 0.0)
      {
         peakEquity = savedPeak;
         restored = true;
      }
   }

   return restored;
}

void AQ_SaveTicketPeak(const ulong ticket, const double initRisk, const double maxR)
{
   if(MQLInfoInteger(MQL_TESTER) != 0 || ticket == 0)
      return;

   string pfx = AQ_RelTicketPrefix(ticket);
   if(initRisk > 0.0)
      GlobalVariableSet(pfx + "R", initRisk);
   GlobalVariableSet(pfx + "M", MathMax(0.0, maxR));
}

bool AQ_LoadTicketPeak(const ulong ticket, double &outInitRisk, double &outMaxR)
{
   if(MQLInfoInteger(MQL_TESTER) != 0 || ticket == 0)
      return false;

   string pfx = AQ_RelTicketPrefix(ticket);
   if(!GlobalVariableCheck(pfx + "R"))
      return false;

   double rVal = GlobalVariableGet(pfx + "R");
   if(rVal <= 0.0)
      return false;

   outInitRisk = rVal;
   outMaxR = GlobalVariableCheck(pfx + "M") ? MathMax(0.0, GlobalVariableGet(pfx + "M")) : 0.0;
   return true;
}

void AQ_DeleteTicketPeak(const ulong ticket)
{
   if(MQLInfoInteger(MQL_TESTER) != 0 || ticket == 0)
      return;

   string pfx = AQ_RelTicketPrefix(ticket);
   if(GlobalVariableCheck(pfx + "R")) GlobalVariableDel(pfx + "R");
   if(GlobalVariableCheck(pfx + "M")) GlobalVariableDel(pfx + "M");
}

double AQ_InferRecoveredMaxR(const int posDir, const double openPx, const double curSl, const double initRisk)
{
   if(curSl <= 0.0 || initRisk <= 0.0)
      return 0.0;

   double slR = (posDir > 0) ? ((curSl - openPx) / initRisk) : ((openPx - curSl) / initRisk);
   if(slR >= 0.62)  return MathMax(1.05, slR / 0.65);
   if(slR >= 0.45)  return 0.90;
   if(slR >= 0.00)  return 0.75;
   if(slR >= -0.55) return 0.55;
   return 0.0;
}

//+------------------------------------------------------------------+
//| 3. 1-Minute Watchdog Heartbeat Writer                            |
//+------------------------------------------------------------------+
void AQ_WriteHeartbeat(const long login,
                       const string sym,
                       const string tfName,
                       const int openPos,
                       const bool algoOk,
                       const string version,
                       datetime &lastHbTs,
                       const bool forceWrite = false)
{
   if(MQLInfoInteger(MQL_TESTER) != 0)
      return;

   datetime nowLoc = TimeLocal();
   if(!forceWrite && lastHbTs > 0 && (nowLoc - lastHbTs) < 60)
      return;

   string fname = AQ_RelHeartbeatFileName(login, sym, tfName);
   int fh = FileOpen(fname, FILE_WRITE | FILE_TXT | FILE_ANSI | FILE_COMMON | FILE_SHARE_READ);
   if(fh == INVALID_HANDLE)
      return;

   FileWriteString(fh, StringFormat("ts_utc=%I64d\n", (long)TimeGMT()));
   FileWriteString(fh, StringFormat("ts_local=%I64d\n", (long)nowLoc));
   FileWriteString(fh, StringFormat("ts_srv=%I64d\n", (long)TimeCurrent()));
   FileWriteString(fh, StringFormat("login=%I64d\n", login));
   FileWriteString(fh, StringFormat("sym=%s\n", AQ_RelSanitizeToken(sym)));
   FileWriteString(fh, StringFormat("tf=%s\n", AQ_RelSanitizeToken(tfName)));
   FileWriteString(fh, StringFormat("equity=%.2f\n", AccountInfoDouble(ACCOUNT_EQUITY)));
   FileWriteString(fh, StringFormat("balance=%.2f\n", AccountInfoDouble(ACCOUNT_BALANCE)));
   FileWriteString(fh, StringFormat("open_pos=%d\n", openPos));
   FileWriteString(fh, StringFormat("algo_ok=%d\n", algoOk ? 1 : 0));
   FileWriteString(fh, StringFormat("version=%s\n", version));
   FileClose(fh);

   lastHbTs = nowLoc;
}

void AQ_OnDeinitHeartbeat(const long login, const string sym, const string tfName, const int reason)
{
   if(MQLInfoInteger(MQL_TESTER) != 0)
      return;

   // Only remove heartbeat when user explicitly removes EA or closes the chart;
   // keep it on REASON_CLOSE / crash so external watchdog detects unexpected terminal exit.
   if(reason == REASON_REMOVE || reason == REASON_CHARTCLOSE)
   {
      string fname = AQ_RelHeartbeatFileName(login, sym, tfName);
      if(FileIsExist(fname, FILE_COMMON))
         FileDelete(fname, FILE_COMMON);
   }
}

//+------------------------------------------------------------------+
//| 4. Gemini API Counterfactual A/B CSV Logger (UTF-8)              |
//+------------------------------------------------------------------+
void AQ_AppendUtf8LineCommon(const string fname, const string line)
{
   int fh = FileOpen(fname, FILE_READ | FILE_WRITE | FILE_BIN | FILE_COMMON | FILE_SHARE_READ | FILE_SHARE_WRITE);
   if(fh == INVALID_HANDLE)
      return;

   FileSeek(fh, 0, SEEK_END);
   char bytes[];
   int copied = StringToCharArray(line, bytes, 0, WHOLE_ARRAY, CP_UTF8);
   if(copied > 0 && bytes[copied - 1] == 0)
      copied--;
   if(copied > 0)
      FileWriteArray(fh, bytes, 0, copied);
   FileClose(fh);
}

void AQ_LogGeminiABVerdict(const long login,
                           const string sym,
                           const string tfName,
                           const datetime barTime,
                           const int dir,
                           const string patternName,
                           const double mlProb,
                           const int localTranches,
                           const string apiDecision,
                           const int apiConf,
                           const int apiTranches,
                           const bool downgraded,
                           const ulong latencyMs,
                           const double driftSlPct,
                           const bool driftAborted,
                           const double entryPx,
                           const double slPx,
                           const double tpPx,
                           const double rr,
                           const int digits,
                           const string reason)
{
   if(MQLInfoInteger(MQL_TESTER) != 0)
      return;

   const string fname = "aq_gemini_ab_log.csv";
   bool needHeader = !FileIsExist(fname, FILE_COMMON);
   if(!needHeader)
   {
      int chk = FileOpen(fname, FILE_READ | FILE_BIN | FILE_COMMON | FILE_SHARE_READ | FILE_SHARE_WRITE);
      if(chk != INVALID_HANDLE)
      {
         needHeader = (FileSize(chk) == 0);
         FileClose(chk);
      }
   }

   if(needHeader)
   {
      string hdr = "ts_utc,login,symbol,tf,bar_time,dir,pattern,ml_prob,local_tranches,"
                   "api_decision,api_conf,api_tranches,downgraded,latency_ms,drift_sl_pct,"
                   "drift_aborted,entry_px,sl_px,tp_px,rr,reason\r\n";
      AQ_AppendUtf8LineCommon(fname, hdr);
   }

   string row = StringFormat("%I64d,%I64d,%s,%s,%I64d,%s,%s,%.4f,%d,%s,%d,%d,%d,%I64u,%.2f,%d,%.*f,%.*f,%.*f,%.2f,%s\r\n",
                             (long)TimeGMT(),
                             login,
                             sym,
                             tfName,
                             (long)barTime,
                             (dir > 0) ? "BUY" : "SELL",
                             AQ_RelCsvField(patternName),
                             mlProb,
                             localTranches,
                             apiDecision,
                             apiConf,
                             apiTranches,
                             downgraded ? 1 : 0,
                             latencyMs,
                             driftSlPct,
                             driftAborted ? 1 : 0,
                             digits, entryPx,
                             digits, slPx,
                             digits, tpPx,
                             rr,
                             AQ_RelCsvField(reason));
   AQ_AppendUtf8LineCommon(fname, row);
}

#endif // __AURAQUANT_RELIABILITY_MQH__
