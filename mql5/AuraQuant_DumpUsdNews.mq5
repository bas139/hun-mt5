//+------------------------------------------------------------------+
//|                                   AuraQuant_DumpUsdNews.mq5      |
//|  Dumps MT5 Historical High-Impact USD Calendar Events (UTC)      |
//|  Output: Common\Files\aq_usd_high_news_2024_2026.csv             |
//+------------------------------------------------------------------+
#property copyright "AuraQuant MT5"
#property version   "1.00"
#property script_show_inputs

input datetime InpFromDate = D'2024.06.01 00:00'; // Start date (Server time)
input datetime InpToDate   = D'2026.12.31 23:59'; // End date (Server time)
input string   InpOutFile  = "aq_usd_high_news_2024_2026.csv"; // Output CSV in Common\Files

void OnStart()
{
   long rawOff       = (long)TimeCurrent() - (long)TimeGMT();
   long srvOffsetSec = (long)MathRound((double)rawOff / 1800.0) * 1800;

   MqlCalendarValue values[];
   ResetLastError();
   int total = CalendarValueHistory(values, InpFromDate, InpToDate, NULL, "USD");
   if(total < 0)
   {
      PrintFormat("ERROR: CalendarValueHistory failed! err=%d", GetLastError());
      Alert("AuraQuant_DumpUsdNews failed! err=", GetLastError());
      return;
   }

   string tmpFile = InpOutFile + ".tmp";
   int fh = FileOpen(tmpFile, FILE_WRITE | FILE_TXT | FILE_ANSI | FILE_COMMON);
   if(fh == INVALID_HANDLE)
   {
      PrintFormat("ERROR: Cannot open %s in Common\\Files! err=%d", tmpFile, GetLastError());
      return;
   }

   FileWriteString(fh, "time_utc,datetime_utc,time_server,event_id,currency,importance,event_name\n");

   int highCnt = 0;
   for(int i = 0; i < total; i++)
   {
      MqlCalendarEvent ev;
      if(!CalendarEventById(values[i].event_id, ev))
         continue;
      if(ev.importance != CALENDAR_IMPORTANCE_HIGH)
         continue;

      datetime utcTime = (datetime)((long)values[i].time - srvOffsetSec);
      string safeName = ev.name;
      StringReplace(safeName, ",", ";");
      StringReplace(safeName, "\r", " ");
      StringReplace(safeName, "\n", " ");

      string row = StringFormat("%I64d,%s,%I64d,%I64u,USD,HIGH,%s\n",
                                (long)utcTime,
                                TimeToString(utcTime, TIME_DATE | TIME_MINUTES),
                                (long)values[i].time,
                                values[i].event_id,
                                safeName);
      FileWriteString(fh, row);
      highCnt++;
   }

   FileClose(fh);
   FileMove(tmpFile, FILE_COMMON, InpOutFile, FILE_COMMON | FILE_REWRITE);

   string msg = StringFormat("DONE! Dumped %d High-Impact USD news events (out of %d total USD events, srvOffset=%+I64ds) -> Common\\Files\\%s",
                             highCnt, total, srvOffsetSec, InpOutFile);
   Print(msg);
   Alert(msg);
}
//+------------------------------------------------------------------+
