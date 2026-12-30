//+------------------------------------------------------------------+
//|                                AuraQuant_ImportRealTicks.mq5     |
//|  1-Click MT5 Script: Creates `XAUUSDc_REAL` cloned from XAUUSDc  |
//|  Imports 100% Real Ticks via CustomTicksReplace + exact M1 Bars  |
//+------------------------------------------------------------------+
#property copyright "AuraQuant MT5"
#property version   "1.01"
#property script_show_inputs

input string InpCustomSymbol = "XAUUSDc_REAL"; // New Custom Symbol name
input string InpOriginSymbol = "XAUUSDc";      // Source symbol to clone Cent specs from
input string InpFolder       = "aq_ticks";     // Folder inside MT5 Common\Files\
input int    InpChunkTicks   = 250000;         // Ticks per batch (low RAM, fast import)

struct PackedTick
{
   long   time_msc;
   double bid;
   double ask;
};

void FlushM1Bar(MqlRates &m1Arr[], int &m1Count, const MqlRates &bar)
{
   if(m1Count >= ArraySize(m1Arr))
      ArrayResize(m1Arr, m1Count + 4096);
   m1Arr[m1Count++] = bar;
}

void OnStart()
{
   // 1. Create or reuse Custom Symbol cloned from live Exness XAUUSDc
   bool isCustom = false;
   bool exists = SymbolExist(InpCustomSymbol, isCustom);
   if(!exists)
   {
      if(!CustomSymbolCreate(InpCustomSymbol, "Custom", InpOriginSymbol))
      {
         PrintFormat("ERROR: CustomSymbolCreate(%s from %s) failed! err=%d",
                     InpCustomSymbol, InpOriginSymbol, GetLastError());
         return;
      }
      PrintFormat("Created Custom Symbol %s cloned from %s", InpCustomSymbol, InpOriginSymbol);
   }
   else if(!isCustom)
   {
      PrintFormat("ERROR: %s already exists as a broker symbol! Pick another InpCustomSymbol.", InpCustomSymbol);
      return;
   }

   SymbolSelect(InpCustomSymbol, true);
   double pt = SymbolInfoDouble(InpCustomSymbol, SYMBOL_POINT);
   if(pt <= 0.0) pt = 0.001;

   // 2. Clear any previous ticks/bars on the custom symbol so import is 100% clean
   int delT = CustomTicksDelete(InpCustomSymbol, 0, LONG_MAX);
   int delR = CustomRatesDelete(InpCustomSymbol, 0, LONG_MAX);
   PrintFormat("Cleared old data on %s: deleted ticks=%d, rates=%d", InpCustomSymbol, delT, delR);

   // 3. Read manifest.txt from Common\Files\aq_ticks\
   string manPath = InpFolder + "\\manifest.txt";
   int mh = FileOpen(manPath, FILE_READ | FILE_TXT | FILE_ANSI | FILE_COMMON);
   if(mh == INVALID_HANDLE)
   {
      PrintFormat("ERROR: Cannot open %s in Common\\Files! Run fetch_exness_real_ticks.py first. err=%d",
                  manPath, GetLastError());
      return;
   }

   string files[];
   while(!FileIsEnding(mh))
   {
      string line = FileReadString(mh);
      StringTrimLeft(line);
      StringTrimRight(line);
      if(StringLen(line) > 0)
      {
         int sz = ArraySize(files);
         ArrayResize(files, sz + 1);
         files[sz] = line;
      }
   }
   FileClose(mh);

   if(ArraySize(files) == 0)
   {
      Print("ERROR: manifest.txt is empty!");
      return;
   }

   PrintFormat("Starting 100%% Real Tick + M1 Bar import into %s (%d monthly files)...", InpCustomSymbol, ArraySize(files));
   ulong tStart = GetTickCount64();
   long  totalAdded = 0;
   long  totalBars  = 0;

   PackedTick rawBuf[];
   MqlTick    mt5Buf[];
   ArrayResize(rawBuf, InpChunkTicks);
   ArrayResize(mt5Buf, InpChunkTicks);

   MqlRates curBar;
   ZeroMemory(curBar);
   bool hasCurBar = false;

   for(int fi = 0; fi < ArraySize(files); fi++)
   {
      string binPath = InpFolder + "\\" + files[fi];
      int fh = FileOpen(binPath, FILE_READ | FILE_BIN | FILE_COMMON);
      if(fh == INVALID_HANDLE)
      {
         PrintFormat("ERROR: Cannot open %s (err=%d)", binPath, GetLastError());
         continue;
      }

      MqlRates m1Arr[];
      ArrayResize(m1Arr, 35000);
      int m1Count = 0;
      long fileTicks = 0;

      while(!FileIsEnding(fh))
      {
         uint readCnt = FileReadArray(fh, rawBuf, 0, InpChunkTicks);
         if(readCnt == 0) break;

         if(ArraySize(mt5Buf) != (int)readCnt)
            ArrayResize(mt5Buf, (int)readCnt);

         for(uint k = 0; k < readCnt; k++)
         {
            long   tms = rawBuf[k].time_msc;
            double b   = rawBuf[k].bid;
            double a   = rawBuf[k].ask;
            datetime tSec = (datetime)(tms / 1000);
            datetime tMin = (datetime)((tSec / 60) * 60);
            int spPts = (int)MathMax(0, MathRound((a - b) / pt));

            mt5Buf[k].time        = tSec;
            mt5Buf[k].time_msc    = tms;
            mt5Buf[k].bid         = b;
            mt5Buf[k].ask         = a;
            mt5Buf[k].last        = 0.0;
            mt5Buf[k].volume      = 0;
            mt5Buf[k].volume_real = 0.0;
            mt5Buf[k].flags       = TICK_FLAG_BID | TICK_FLAG_ASK;

            if(!hasCurBar)
            {
               curBar.time        = tMin;
               curBar.open        = b;
               curBar.high        = b;
               curBar.low         = b;
               curBar.close       = b;
               curBar.tick_volume = 1;
               curBar.spread      = spPts;
               curBar.real_volume = 0;
               hasCurBar          = true;
            }
            else if(tMin == curBar.time)
            {
               if(b > curBar.high) curBar.high = b;
               if(b < curBar.low)  curBar.low  = b;
               curBar.close = b;
               curBar.tick_volume++;
               if(spPts < curBar.spread) curBar.spread = spPts;
            }
            else
            {
               FlushM1Bar(m1Arr, m1Count, curBar);
               curBar.time        = tMin;
               curBar.open        = b;
               curBar.high        = b;
               curBar.low         = b;
               curBar.close       = b;
               curBar.tick_volume = 1;
               curBar.spread      = spPts;
               curBar.real_volume = 0;
            }
         }

         long fromMsc = mt5Buf[0].time_msc;
         long toMsc   = mt5Buf[readCnt - 1].time_msc;
         int added = CustomTicksReplace(InpCustomSymbol, fromMsc, toMsc, mt5Buf);
         if(added < 0)
         {
            PrintFormat("ERROR: CustomTicksReplace failed on %s! err=%d", files[fi], GetLastError());
            break;
         }
         fileTicks  += added;
         totalAdded += added;
      }
      FileClose(fh);

      if(fi == ArraySize(files) - 1 && hasCurBar)
      {
         FlushM1Bar(m1Arr, m1Count, curBar);
         hasCurBar = false;
      }
      if(m1Count > 0)
      {
         ArrayResize(m1Arr, m1Count);
         int updated = CustomRatesUpdate(InpCustomSymbol, m1Arr);
         if(updated > 0) totalBars += updated;
      }

      PrintFormat("  [%2d/%2d] %s -> ticks=%I64d | M1 bars=%d (total ticks=%I64d)",
                  fi + 1, ArraySize(files), files[fi], fileTicks, m1Count, totalAdded);
   }

   double elapsedSec = (double)(GetTickCount64() - tStart) / 1000.0;
   string msg = StringFormat("DONE! %s ready: %I64d Real Ticks + %I64d M1 bars imported in %.1fs!",
                             InpCustomSymbol, totalAdded, totalBars, elapsedSec);
   Print(msg);
   Alert(msg);
}
//+------------------------------------------------------------------+
