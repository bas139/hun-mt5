#ifndef __AURAQUANT_NEWS_FILTER_MQH__
#define __AURAQUANT_NEWS_FILTER_MQH__

//+------------------------------------------------------------------+
//| AuraQuant Native MT5 Economic Calendar & News Guard              |
//| Uses MT5 built-in Calendar API (Server Time) for zero-key news   |
//| blackout, pre-news breakeven shield, and Gemini LLM context.     |
//+------------------------------------------------------------------+

struct NewsSnapshot
{
   bool     calendar_ok;
   bool     block_entry;
   bool     pre_news_protect;
   int      nearest_high_min;
   string   nearest_high_desc;
   string   hud_summary;
   string   llm_brief;
   datetime last_refresh;
};

void AQ_InitNewsSnapshot(NewsSnapshot &snap)
{
   snap.calendar_ok       = false;
   snap.block_entry       = false;
   snap.pre_news_protect  = false;
   snap.nearest_high_min  = 9999;
   snap.nearest_high_desc = "";
   snap.hud_summary       = "กำลังเช็กปฏิทินข่าว...";
   snap.llm_brief         = "Calendar loading";
   snap.last_refresh      = 0;
}

bool AQ_IsCalendarCurrency(const string cur)
{
   return (cur == "USD" || cur == "EUR" || cur == "GBP" || cur == "JPY" ||
           cur == "CHF" || cur == "CAD" || cur == "AUD" || cur == "NZD" ||
           cur == "CNY");
}

void AQ_GetSymbolNewsCurrencies(const string sym, string &c1, string &c2)
{
   c1 = "";
   c2 = "";

   string baseCur = SymbolInfoString(sym, SYMBOL_CURRENCY_BASE);
   string profCur = SymbolInfoString(sym, SYMBOL_CURRENCY_PROFIT);
   StringToUpper(baseCur);
   StringToUpper(profCur);

   if(AQ_IsCalendarCurrency(baseCur))
      c1 = baseCur;
   if(AQ_IsCalendarCurrency(profCur) && profCur != c1)
   {
      if(c1 == "") c1 = profCur;
      else         c2 = profCur;
   }

   if(c1 == "" && StringLen(sym) >= 6)
   {
      string p1 = StringSubstr(sym, 0, 3);
      string p2 = StringSubstr(sym, 3, 3);
      StringToUpper(p1);
      StringToUpper(p2);
      if(AQ_IsCalendarCurrency(p1)) c1 = p1;
      if(AQ_IsCalendarCurrency(p2) && p2 != c1)
      {
         if(c1 == "") c1 = p2;
         else         c2 = p2;
      }
   }

   if(c1 == "")
      c1 = "USD";
}

string AQ_FormatCalNumber(long rawVal)
{
   if(rawVal == LONG_MIN)
      return "";
   return DoubleToString((double)rawVal / 1000000.0, 2);
}

string AQ_FormatMinOffset(int diffMin)
{
   if(diffMin == 0)
      return "NOW";
   int absM = MathAbs(diffMin);
   string sign = (diffMin > 0) ? "+" : "-";
   if(absM >= 60)
   {
      int hrs  = absM / 60;
      int mins = absM % 60;
      if(mins == 0) return StringFormat("%s%dh", sign, hrs);
      return StringFormat("%s%dh%dm", sign, hrs, mins);
   }
   return StringFormat("%s%dm", sign, absM);
}

string AQ_ShortNewsName(const string name, int maxLen)
{
   string s = name;
   StringReplace(s, "\r", " ");
   StringReplace(s, "\n", " ");
   StringTrimLeft(s);
   StringTrimRight(s);
   if(StringLen(s) > maxLen)
      s = StringSubstr(s, 0, maxLen - 2) + "..";
   return s;
}

void AQ_RefreshNewsSnapshot(NewsSnapshot &snap, const string sym,
                            bool enabled, int blockBeforeMin, int blockAfterMin,
                            int protectBeforeMin, int refreshSec = 60)
{
   if(!enabled)
   {
      snap.calendar_ok       = false;
      snap.block_entry       = false;
      snap.pre_news_protect  = false;
      snap.nearest_high_min  = 9999;
      snap.nearest_high_desc = "";
      snap.hud_summary       = "ปิดกรองข่าว";
      snap.llm_brief         = "News filter disabled";
      return;
   }

   if(MQLInfoInteger(MQL_TESTER))
   {
      snap.calendar_ok       = false;
      snap.block_entry       = false;
      snap.pre_news_protect  = false;
      snap.nearest_high_min  = 9999;
      snap.nearest_high_desc = "";
      snap.hud_summary       = "Tester (ไม่ใช้ปฏิทิน)";
      snap.llm_brief         = "Strategy Tester (calendar unavailable)";
      return;
   }

   datetime nowWall = TimeCurrent();
   int minRefresh   = MathMax(15, refreshSec);
   if(snap.last_refresh > 0 && (nowWall - snap.last_refresh) < minRefresh)
      return;
   snap.last_refresh = nowWall;

   datetime nowSrv = TimeTradeServer();
   if(nowSrv <= 0)
      nowSrv = nowWall;

   MqlCalendarValue vals[];
   ResetLastError();
   int cnt = CalendarValueHistory(vals, nowSrv - 90 * 60, nowSrv + 240 * 60);
   if(cnt < 0)
   {
      snap.calendar_ok       = false;
      snap.block_entry       = false;
      snap.pre_news_protect  = false;
      snap.nearest_high_min  = 9999;
      snap.nearest_high_desc = "";
      snap.hud_summary       = "รอข้อมูลปฏิทิน MT5";
      snap.llm_brief         = "MT5 calendar temporarily unavailable";
      return;
   }

   string c1 = "", c2 = "";
   AQ_GetSymbolNewsCurrencies(sym, c1, c2);

   snap.calendar_ok       = true;
   snap.block_entry       = false;
   snap.pre_news_protect  = false;
   snap.nearest_high_min  = 9999;
   snap.nearest_high_desc = "";

   int    bestAbsHigh = 999999;
   string briefLines  = "";
   int    briefCount  = 0;

   for(int i = 0; i < cnt; i++)
   {
      MqlCalendarEvent ev;
      if(!CalendarEventById(vals[i].event_id, ev))
         continue;
      MqlCalendarCountry ctry;
      if(!CalendarCountryById(ev.country_id, ctry))
         continue;

      string evCur = ctry.currency;
      StringToUpper(evCur);
      if(evCur != c1 && (c2 == "" || evCur != c2))
         continue;
      if(ev.importance < CALENDAR_IMPORTANCE_MODERATE)
         continue;

      int diffMin = (int)((vals[i].time - nowSrv) / 60);
      string offStr = AQ_FormatMinOffset(diffMin);

      if(ev.importance == CALENDAR_IMPORTANCE_HIGH)
      {
         int absM = MathAbs(diffMin);
         if(absM < bestAbsHigh)
         {
            bestAbsHigh = absM;
            snap.nearest_high_min  = diffMin;
            snap.nearest_high_desc = StringFormat("%s %s (%s)", evCur, AQ_ShortNewsName(ev.name, 16), offStr);
         }
         if(diffMin <= blockBeforeMin && diffMin >= -blockAfterMin)
            snap.block_entry = true;
         if(diffMin >= 0 && diffMin <= protectBeforeMin)
            snap.pre_news_protect = true;
      }

      if(diffMin >= -90 && diffMin <= 180 && briefCount < 5)
      {
         string impTag = (ev.importance == CALENDAR_IMPORTANCE_HIGH) ? "[HIGH]" : "[MED]";
         string item = StringFormat("%s %s %s (%s)", impTag, evCur, AQ_ShortNewsName(ev.name, 36), offStr);
         string actS = AQ_FormatCalNumber(vals[i].actual_value);
         string fcsS = AQ_FormatCalNumber(vals[i].forecast_value);
         string prvS = AQ_FormatCalNumber(vals[i].prev_value);
         string valParts = "";
         if(actS != "") valParts += " Act=" + actS;
         if(fcsS != "") valParts += " Fcst=" + fcsS;
         if(prvS != "") valParts += " Prev=" + prvS;
         if(valParts != "") item += valParts;

         if(briefCount > 0) briefLines += " | ";
         briefLines += item;
         briefCount++;
      }
   }

   if(snap.block_entry)
      snap.hud_summary = "ข่าวแรง! " + snap.nearest_high_desc;
   else if(snap.nearest_high_desc != "")
      snap.hud_summary = "ข่าว " + snap.nearest_high_desc;
   else
      snap.hud_summary = "ปลอดข่าวแรง";

   if(briefCount == 0)
      snap.llm_brief = "No High/Medium economic news for this pair within -90m..+3h";
   else
      snap.llm_brief = briefLines;
}

#endif // __AURAQUANT_NEWS_FILTER_MQH__
