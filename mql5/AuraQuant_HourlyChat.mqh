//+------------------------------------------------------------------+
//|                                       AuraQuant_HourlyChat.mqh   |
//|   Hourly Consolidated No-Trade Explanation Chat for MT5 Mobile     |
//|   Aggregates all active charts per login into 1 hourly message   |
//+------------------------------------------------------------------+
#ifndef __AURAQUANT_HOURLY_CHAT_MQH__
#define __AURAQUANT_HOURLY_CHAT_MQH__

struct HourlyNoTradeTracker
{
   long     window_slot;
   datetime init_time;
   int      ticks_seen;
   int      bars_scanned;
   int      trades_opened;
   int      no_signal_bars;
   int      conflict_bars;
   int      filtered_bars;
   int      best_priority;
   string   best_reason;
   string   best_pattern;
   double   best_ml_prob;
   string   last_reason;
   string   last_htf;
   string   last_news;
   datetime last_publish_ts;
};

struct HourlyChartSnapshot
{
   datetime ts;
   string   sym;
   string   tf;
   int      ticks;
   int      bars;
   int      opened;
   int      open_pos;
   int      filtered;
   int      priority;
   string   pat;
   string   reason;
   string   htf;
   string   news;
};

string AQ_SanitizeHourlyToken(const string s)
{
   string out = "";
   int len = StringLen(s);
   for(int i = 0; i < len; i++)
   {
      ushort ch = StringGetCharacter(s, i);
      bool isAlphaNum = ((ch >= 'A' && ch <= 'Z') || (ch >= 'a' && ch <= 'z') || (ch >= '0' && ch <= '9') || ch == '_');
      if(isAlphaNum)
         out += ShortToString(ch);
      else
         out += "_";
   }
   if(StringLen(out) == 0)
      return "UNKNOWN";
   return out;
}

string AQ_CleanSingleLine(const string s)
{
   string out = s;
   StringReplace(out, "\r", " ");
   StringReplace(out, "\n", " ");
   StringReplace(out, "\t", " ");
   StringTrimLeft(out);
   StringTrimRight(out);
   return out;
}

string AQ_HourlyStatusFileName(const long login, const string sym, const string tfName)
{
   return StringFormat("aq_hr_%I64d_%s_%s.txt",
                       login,
                       AQ_SanitizeHourlyToken(sym),
                       AQ_SanitizeHourlyToken(tfName));
}

string AQ_HourlySlotGvName(const long login)
{
   return StringFormat("AQ_HR_SLOT_%I64d", login);
}

void AQ_ResetHourlyWindow(HourlyNoTradeTracker &tr, const long slot)
{
   tr.window_slot    = slot;
   tr.ticks_seen     = 0;
   tr.bars_scanned   = 0;
   tr.trades_opened  = 0;
   tr.no_signal_bars = 0;
   tr.conflict_bars  = 0;
   tr.filtered_bars  = 0;
   tr.best_priority  = 0;
   tr.best_reason    = "";
   tr.best_pattern   = "";
   tr.best_ml_prob   = 0.0;
}

void AQ_InitHourlyTracker(HourlyNoTradeTracker &tr, const int intervalMin, const bool enabled)
{
   int safeMin     = MathMax(1, intervalMin);
   int intervalSec = MathMax(60, safeMin * 60);
   long curSlot    = (long)(TimeLocal() / intervalSec);

   AQ_ResetHourlyWindow(tr, curSlot);
   tr.init_time       = TimeLocal();
   tr.last_reason     = "กำลังเตรียมข้อมูล";
   tr.last_htf        = "HTF: -";
   tr.last_news       = "";
   tr.last_publish_ts = 0;

   if(MQLInfoInteger(MQL_TESTER) != 0)
      return;

   long login = AccountInfoInteger(ACCOUNT_LOGIN);
   string gvName = AQ_HourlySlotGvName(login);
   if(!GlobalVariableCheck(gvName) || (curSlot - (long)GlobalVariableGet(gvName)) > 1)
      GlobalVariableSet(gvName, (double)curSlot);

   if(enabled)
   {
      int delay = MathMin(10, MathMax(3, intervalSec / 6));
      datetime nextTrigger = (datetime)((curSlot + 1) * intervalSec + delay);
      MqlDateTime ndt;
      TimeToStruct(nextTrigger, ndt);
      PrintFormat("AuraQuant v5.16 HourlyChat ready (%s %s) | interval=%dm | next=%02d:%02d:%02d | push=%s",
                  _Symbol,
                  EnumToString(Period()),
                  safeMin,
                  ndt.hour, ndt.min, ndt.sec,
                  (TerminalInfoInteger(TERMINAL_NOTIFICATIONS_ENABLED) != 0 ? "ON" : "OFF"));
   }
}

void AQ_RecordNoTradeBar(HourlyNoTradeTracker &tr,
                         const int priority,
                         const string reason,
                         const string patDesc,
                         const double mlProb,
                         const string htfDesc,
                         const string newsDesc)
{
   tr.bars_scanned++;
   if(priority == 2)      tr.no_signal_bars++;
   else if(priority == 3) tr.conflict_bars++;
   else if(priority >= 4) tr.filtered_bars++;

   string cleanReason  = AQ_CleanSingleLine(reason);
   string cleanPat     = AQ_CleanSingleLine(patDesc);
   string cleanHtf     = AQ_CleanSingleLine(htfDesc);
   string cleanNews    = AQ_CleanSingleLine(newsDesc);

   tr.last_reason = cleanReason;
   tr.last_htf    = cleanHtf;
   tr.last_news   = cleanNews;

   if(priority > tr.best_priority ||
      (priority == tr.best_priority && (mlProb > tr.best_ml_prob || StringLen(tr.best_reason) == 0)))
   {
      tr.best_priority = priority;
      tr.best_reason   = cleanReason;
      tr.best_pattern  = cleanPat;
      tr.best_ml_prob  = mlProb;
   }
}

void AQ_RecordTradeOpened(HourlyNoTradeTracker &tr,
                          const int count,
                          const string note,
                          const string htfDesc,
                          const string newsDesc)
{
   tr.bars_scanned++;
   tr.trades_opened += MathMax(0, count);
   tr.last_reason = AQ_CleanSingleLine(note);
   tr.last_htf    = AQ_CleanSingleLine(htfDesc);
   tr.last_news   = AQ_CleanSingleLine(newsDesc);
}

void AQ_PublishHourlyStatus(HourlyNoTradeTracker &tr,
                            const string sym,
                            const string tfName,
                            const int openPos,
                            const bool algoOk,
                            const bool liveBlocked,
                            const bool newsBlocked,
                            const string newsDesc,
                            const bool forceWrite)
{
   if(MQLInfoInteger(MQL_TESTER) != 0)
      return;

   datetime nowUtc = TimeCurrent();
   datetime nowLoc = TimeLocal();
   if(!forceWrite && tr.last_publish_ts > 0 && (nowLoc - tr.last_publish_ts) < 30)
      return;

   int effPriority   = tr.best_priority;
   string effReason  = tr.best_reason;
   string effPattern = tr.best_pattern;

   if(!algoOk)
   {
      effPriority = 5;
      effReason   = "ปุ่ม Algo Trading ปิดอยู่";
   }
   else if(liveBlocked)
   {
      effPriority = 5;
      effReason   = "บล็อกบัญชีจริง (Demo-First)";
   }
   else if(newsBlocked)
   {
      effPriority = 5;
      effReason   = "บล็อกข่าวแรง " + AQ_CleanSingleLine(newsDesc);
   }
   else if(StringLen(effReason) == 0)
   {
      effPriority = (effPriority > 0) ? effPriority : 1;
      effReason   = (StringLen(tr.last_reason) > 0) ? tr.last_reason : "กำลังเตรียมข้อมูล";
   }

   long login   = AccountInfoInteger(ACCOUNT_LOGIN);
   string fname = AQ_HourlyStatusFileName(login, sym, tfName);

   int fh = FileOpen(fname, FILE_WRITE | FILE_TXT | FILE_UNICODE | FILE_COMMON | FILE_SHARE_READ);
   if(fh == INVALID_HANDLE)
      return;

   FileWriteString(fh, StringFormat("ts=%I64d\n", (long)MathMax(nowLoc, nowUtc)));
   FileWriteString(fh, StringFormat("ts_local=%I64d\n", (long)nowLoc));
   FileWriteString(fh, StringFormat("sym=%s\n", AQ_CleanSingleLine(sym)));
   FileWriteString(fh, StringFormat("tf=%s\n", AQ_CleanSingleLine(tfName)));
   FileWriteString(fh, StringFormat("ticks=%d\n", tr.ticks_seen));
   FileWriteString(fh, StringFormat("bars=%d\n", tr.bars_scanned));
   FileWriteString(fh, StringFormat("opened=%d\n", tr.trades_opened));
   FileWriteString(fh, StringFormat("open_pos=%d\n", openPos));
   FileWriteString(fh, StringFormat("filtered=%d\n", tr.filtered_bars));
   FileWriteString(fh, StringFormat("priority=%d\n", effPriority));
   FileWriteString(fh, StringFormat("pat=%s\n", AQ_CleanSingleLine(effPattern)));
   FileWriteString(fh, StringFormat("reason=%s\n", AQ_CleanSingleLine(effReason)));
   FileWriteString(fh, StringFormat("htf=%s\n", AQ_CleanSingleLine(tr.last_htf)));
   FileWriteString(fh, StringFormat("news=%s\n", AQ_CleanSingleLine(tr.last_news)));
   FileClose(fh);

   tr.last_publish_ts = nowLoc;
}

void AQ_OnDeinitHourlyChat(const string sym, const string tfName, const int reason)
{
   if(MQLInfoInteger(MQL_TESTER) != 0)
      return;

   if(reason == REASON_REMOVE || reason == REASON_CHARTCLOSE)
   {
      string fname = AQ_HourlyStatusFileName(AccountInfoInteger(ACCOUNT_LOGIN), sym, tfName);
      if(FileIsExist(fname, FILE_COMMON))
         FileDelete(fname, FILE_COMMON);
   }
}

string AQ_ShortenPatternLabel(const string patDesc)
{
   string p = AQ_CleanSingleLine(patDesc);
   int parenIdx = StringFind(p, " (");
   if(parenIdx > 0)
      p = StringSubstr(p, 0, parenIdx);
   StringTrimRight(p);
   if(StringLen(p) > 22)
      p = StringSubstr(p, 0, 22);
   return p;
}

bool AQ_ReadHourlySnapshotFile(const string fname, HourlyChartSnapshot &snap)
{
   int fh = FileOpen(fname, FILE_READ | FILE_TXT | FILE_UNICODE | FILE_COMMON | FILE_SHARE_READ | FILE_SHARE_WRITE);
   if(fh == INVALID_HANDLE)
      return false;

   snap.ts       = 0;
   snap.sym      = "";
   snap.tf       = "";
   snap.ticks    = 0;
   snap.bars     = 0;
   snap.opened   = 0;
   snap.open_pos = 0;
   snap.filtered = 0;
   snap.priority = 0;
   snap.pat      = "";
   snap.reason   = "";
   snap.htf      = "";
   snap.news     = "";

   datetime tsLocal = 0;
   while(!FileIsEnding(fh))
   {
      string line = FileReadString(fh);
      int eqPos = StringFind(line, "=");
      if(eqPos <= 0)
         continue;
      string k = StringSubstr(line, 0, eqPos);
      string v = StringSubstr(line, eqPos + 1);
      if(k == "ts")            snap.ts       = (datetime)StringToInteger(v);
      else if(k == "ts_local") tsLocal       = (datetime)StringToInteger(v);
      else if(k == "sym")      snap.sym      = v;
      else if(k == "tf")       snap.tf       = v;
      else if(k == "ticks")    snap.ticks    = (int)StringToInteger(v);
      else if(k == "bars")     snap.bars     = (int)StringToInteger(v);
      else if(k == "opened")   snap.opened   = (int)StringToInteger(v);
      else if(k == "open_pos") snap.open_pos = (int)StringToInteger(v);
      else if(k == "filtered") snap.filtered = (int)StringToInteger(v);
      else if(k == "priority") snap.priority = (int)StringToInteger(v);
      else if(k == "pat")      snap.pat      = v;
      else if(k == "reason")   snap.reason   = v;
      else if(k == "htf")      snap.htf      = v;
      else if(k == "news")     snap.news     = v;
   }
   FileClose(fh);

   if(tsLocal > 0)
      snap.ts = tsLocal;

   return (StringLen(snap.sym) > 0 && snap.ts > 0);
}

string AQ_BuildChartChatLine(const HourlyChartSnapshot &s)
{
   if(s.opened > 0)
      return StringSubstr(StringFormat("- %s: เปิดแล้ว %d ไม้", s.sym, s.opened), 0, 62);

   string prefix = (s.open_pos > 0) ? StringFormat("ถือ%dไม้|", s.open_pos) : "";
   string body   = "";
   string htf    = (StringLen(s.htf) > 0 && s.htf != "HTF: -") ? s.htf : "";

   if(s.priority >= 5)
   {
      body = s.reason;
   }
   else if(s.priority == 4)
   {
      body = s.reason;
      string shortPat = AQ_ShortenPatternLabel(s.pat);
      if(StringLen(shortPat) > 0 && StringFind(body, shortPat) < 0 && (StringLen(body) + StringLen(shortPat) + 3) <= 46)
         body += " (" + shortPat + ")";
      if(s.filtered > 1)
         body += StringFormat(" x%d", s.filtered);
   }
   else if(s.priority == 3)
   {
      body = s.reason;
      string shortPat = AQ_ShortenPatternLabel(s.pat);
      if(StringLen(shortPat) > 0 && (StringLen(body) + StringLen(shortPat) + 3) <= 46)
         body += " (" + shortPat + ")";
   }
   else if(s.priority == 2)
   {
      if(s.bars > 0)
         body = (StringLen(htf) > 0)
                ? StringFormat("ยังไม่เจอสัญญาณกราฟ (%dแท่ง %s)", s.bars, htf)
                : StringFormat("ยังไม่เจอสัญญาณกราฟ (%dแท่ง)", s.bars);
      else
         body = (StringLen(htf) > 0)
                ? StringFormat("รอจบแท่ง%s (%s)", s.tf, htf)
                : StringFormat("รอจบแท่ง%s", s.tf);
   }
   else
   {
      body = (StringLen(s.reason) > 0) ? s.reason : "กำลังเตรียมข้อมูล";
   }

   string full = StringFormat("- %s: %s%s", s.sym, prefix, body);
   if(StringLen(full) > 62)
      full = StringSubstr(full, 0, 59) + "...";
   return full;
}

void AQ_SendChunkedNotification(const string header, const string &lines[], const int lineCount)
{
   bool pushEnabled = (TerminalInfoInteger(TERMINAL_NOTIFICATIONS_ENABLED) != 0);
   string curMsg = header;
   int sentChunks = 0;

   for(int i = 0; i < lineCount; i++)
   {
      string nextLine = StringSubstr(lines[i], 0, 220);
      if(StringLen(curMsg) + 1 + StringLen(nextLine) > 235)
      {
         string safe = StringSubstr(curMsg, 0, 250);
         Print("AuraQuant HourlyChat: ", safe);
         if(pushEnabled)
         {
            if(!SendNotification(safe))
               Print("AuraQuant HourlyChat Push Error: ", GetLastError());
            sentChunks++;
            Sleep(600);
         }
         curMsg = "[AQ ต่อ]\n" + nextLine;
      }
      else
      {
         curMsg += "\n" + nextLine;
      }
   }

   if(StringLen(curMsg) > 0)
   {
      string safe = StringSubstr(curMsg, 0, 250);
      Print("AuraQuant HourlyChat: ", safe);
      if(pushEnabled)
      {
         if(!SendNotification(safe))
            Print("AuraQuant HourlyChat Push Error: ", GetLastError());
         sentChunks++;
      }
      else if(sentChunks == 0)
      {
         Print("AuraQuant HourlyChat Note: Push notifications disabled in MT5 Options -> Notifications");
      }
   }
}

void AQ_DispatchConsolidatedHourlyChat(const long login, const int intervalMin, const int intervalSec)
{
   string pattern = StringFormat("aq_hr_%I64d_*.txt", login);
   string fname   = "";
   long   findH   = FileFindFirst(pattern, fname, FILE_COMMON);
   if(findH == INVALID_HANDLE)
      return;

   HourlyChartSnapshot snaps[];
   int snapCount = 0;
   datetime nowLoc = TimeLocal();
   int maxStaleSec = intervalSec + 180;

   do
   {
      HourlyChartSnapshot s;
      if(AQ_ReadHourlySnapshotFile(fname, s))
      {
         long ageSec = (long)(nowLoc - s.ts);
         if(ageSec > 86400)
         {
            FileDelete(fname, FILE_COMMON);
            continue;
         }
         if(ageSec <= maxStaleSec)
         {
            ArrayResize(snaps, snapCount + 1);
            snaps[snapCount] = s;
            snapCount++;
         }
      }
   }
   while(FileFindNext(findH, fname));
   FileFindClose(findH);

   if(snapCount <= 0)
      return;

   // Sort snapshots alphabetically by symbol for stable ordering
   for(int i = 0; i < snapCount - 1; i++)
   {
      for(int j = i + 1; j < snapCount; j++)
      {
         if(StringCompare(snaps[j].sym, snaps[i].sym) < 0)
         {
            HourlyChartSnapshot tmp = snaps[i];
            snaps[i] = snaps[j];
            snaps[j] = tmp;
         }
      }
   }

   int totalTicks  = 0;
   int totalBars   = 0;
   int totalOpened = 0;
   int idleCount   = 0;
   bool anyCritical = false;

   for(int i = 0; i < snapCount; i++)
   {
      totalTicks  += snaps[i].ticks;
      totalBars   += snaps[i].bars;
      totalOpened += snaps[i].opened;
      if(snaps[i].opened <= 0)
         idleCount++;
      if(snaps[i].priority >= 5)
         anyCritical = true;
   }

   // Market-closed guard: skip weekend / dead-feed chatter when no ticks, bars, trades, or blockers exist
   if(totalTicks == 0 && totalBars == 0 && totalOpened == 0 && !anyCritical)
      return;

   // All-traded guard: every pair already opened a trade this hour
   if(idleCount == 0)
      return;

   string lines[];
   ArrayResize(lines, snapCount);
   for(int i = 0; i < snapCount; i++)
      lines[i] = AQ_BuildChartChatLine(snaps[i]);

   MqlDateTime ldt;
   TimeToStruct(nowLoc, ldt);
   double eq = AccountInfoDouble(ACCOUNT_EQUITY);
   string header = (intervalMin == 60)
                   ? StringFormat("[AQ 1ชม. %02d:%02d | Eq $%.0f] ทำไมยังไม่ซื้อ:", ldt.hour, ldt.min, eq)
                   : StringFormat("[AQ %dน. %02d:%02d | Eq $%.0f] ทำไมยังไม่ซื้อ:", intervalMin, ldt.hour, ldt.min, eq);

   AQ_SendChunkedNotification(header, lines, snapCount);
}

void AQ_OnTimerHourlyChat(HourlyNoTradeTracker &tr,
                          const bool enabled,
                          const int intervalMin,
                          const string sym,
                          const string tfName,
                          const int openPos,
                          const bool algoOk,
                          const bool liveBlocked,
                          const bool newsBlocked,
                          const string newsDesc)
{
   if(!enabled || MQLInfoInteger(MQL_TESTER) != 0)
      return;

   AQ_PublishHourlyStatus(tr, sym, tfName, openPos, algoOk, liveBlocked, newsBlocked, newsDesc, false);

   int safeMin     = MathMax(1, intervalMin);
   int intervalSec = MathMax(60, safeMin * 60);
   datetime nowLoc = TimeLocal();
   long curSlot    = (long)(nowLoc / intervalSec);
   int secInSlot   = (int)(nowLoc % intervalSec);

   int dispatchDelay = MathMin(10, MathMax(3, intervalSec / 6));
   int resetDelay    = MathMin(20, dispatchDelay + 8);

   long login    = AccountInfoInteger(ACCOUNT_LOGIN);
   string gvName = AQ_HourlySlotGvName(login);

   if(secInSlot >= dispatchDelay)
   {
      if(!GlobalVariableCheck(gvName))
         GlobalVariableSet(gvName, (double)(curSlot - 1));
      double prevSlot = GlobalVariableGet(gvName);
      if(prevSlot < (double)curSlot)
      {
         if(GlobalVariableSetOnCondition(gvName, (double)curSlot, prevSlot))
         {
            AQ_PublishHourlyStatus(tr, sym, tfName, openPos, algoOk, liveBlocked, newsBlocked, newsDesc, true);
            AQ_DispatchConsolidatedHourlyChat(login, safeMin, intervalSec);
         }
      }
   }

   if(tr.window_slot < curSlot)
   {
      bool dispatched = (GlobalVariableCheck(gvName) && (long)GlobalVariableGet(gvName) >= curSlot);
      if((dispatched && secInSlot >= resetDelay) || secInSlot >= 120)
      {
         AQ_ResetHourlyWindow(tr, curSlot);
         AQ_PublishHourlyStatus(tr, sym, tfName, openPos, algoOk, liveBlocked, newsBlocked, newsDesc, true);
      }
   }
}

#endif // __AURAQUANT_HOURLY_CHAT_MQH__
