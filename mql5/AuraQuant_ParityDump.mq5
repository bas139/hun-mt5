//+------------------------------------------------------------------+
//|                                       AuraQuant_ParityDump.mq5   |
//|  Standalone MQL5 Script: Dumps 500 closed bars of MT5 built-in   |
//|  indicators + all 39 LightGBM features + AQ_PredictWinProb to    |
//|  Common\Files\aq_parity_dump.csv for bit-for-bit Python parity.  |
//+------------------------------------------------------------------+
#property copyright "AuraQuant MT5"
#property version   "1.00"
#property script_show_inputs

#include "..\Experts\AuraQuant_TrainedAI.mqh"

input int InpDumpBars = 500; // Number of recent closed bars to dump

ENUM_TIMEFRAMES PD_GetHtf1(ENUM_TIMEFRAMES cur)
{
   switch(cur)
   {
      case PERIOD_M1: case PERIOD_M2: case PERIOD_M3: case PERIOD_M4: case PERIOD_M5: return PERIOD_M15;
      case PERIOD_M6: case PERIOD_M10: return PERIOD_M30;
      case PERIOD_M12: case PERIOD_M15: case PERIOD_M20: return PERIOD_H1;
      case PERIOD_M30: case PERIOD_H1: case PERIOD_H2: return PERIOD_H4;
      default: return PERIOD_D1;
   }
}

ENUM_TIMEFRAMES PD_GetHtf2(ENUM_TIMEFRAMES cur)
{
   switch(cur)
   {
      case PERIOD_M1: case PERIOD_M2: case PERIOD_M3: case PERIOD_M4: return PERIOD_M15;
      case PERIOD_M5: case PERIOD_M6: case PERIOD_M10: return PERIOD_H1;
      case PERIOD_M12: case PERIOD_M15: case PERIOD_M20: case PERIOD_M30: return PERIOD_H4;
      default: return PERIOD_D1;
   }
}

string PD_TfStr(ENUM_TIMEFRAMES tf)
{
   string s = EnumToString(tf);
   StringReplace(s, "PERIOD_", "");
   return s;
}

void PD_AppendUtf8(int fh, const string line)
{
   char bytes[];
   int copied = StringToCharArray(line, bytes, 0, WHOLE_ARRAY, CP_UTF8);
   if(copied > 0 && bytes[copied - 1] == 0)
      copied--;
   if(copied > 0)
      FileWriteArray(fh, bytes, 0, copied);
}

bool PD_LookupClosedHtf(const ENUM_TIMEFRAMES htf, const datetime barTime,
                        const int hE20, const int hE50, const int hAtr, const int hAdx,
                        const double closePx,
                        int &outBias, double &outAdx, double &outSlope)
{
   int htfSec = PeriodSeconds(htf);
   // Match causal closed HTF bar: htf_bar.time + htfSec <= barTime
   datetime targetOpen = barTime - htfSec;
   int sh = iBarShift(_Symbol, htf, targetOpen, false);
   if(sh < 1) sh = 1;
   while(sh < 5000 && (iTime(_Symbol, htf, sh) + htfSec) > barTime)
      sh++;

   double b20[], b50[], bAtr[], bAdx[];
   ArraySetAsSeries(b20, true); ArraySetAsSeries(b50, true);
   ArraySetAsSeries(bAtr, true); ArraySetAsSeries(bAdx, true);
   if(CopyBuffer(hE20, 0, sh, 1, b20) != 1 ||
      CopyBuffer(hE50, 0, sh, 1, b50) != 1 ||
      CopyBuffer(hAtr, 0, sh, 1, bAtr) != 1 ||
      CopyBuffer(hAdx, 0, sh, 1, bAdx) != 1)
      return false;

   outBias  = (closePx > b50[0] && b20[0] > b50[0]) ? 1 : ((closePx < b50[0] && b20[0] < b50[0]) ? -1 : 0);
   outAdx   = bAdx[0];
   outSlope = (b20[0] - b50[0]) / MathMax(bAtr[0], 1e-9);
   return true;
}

void OnStart()
{
   int nDump = MathMax(50, MathMin(2000, InpDumpBars));
   int totalCopy = nDump + 250;
   MqlRates rates[];
   ArraySetAsSeries(rates, false);
   int copied = CopyRates(_Symbol, PERIOD_CURRENT, 1, totalCopy, rates);
   if(copied < nDump + 60)
   {
      Print("AuraQuant ParityDump: Not enough bars copied (", copied, ")");
      return;
   }

   ENUM_TIMEFRAMES htf1 = PD_GetHtf1(Period());
   ENUM_TIMEFRAMES htf2 = PD_GetHtf2(Period());

   int hAtr14 = iATR(_Symbol, PERIOD_CURRENT, 14);
   int hAtr50 = iATR(_Symbol, PERIOD_CURRENT, 50);
   int hE20   = iMA(_Symbol, PERIOD_CURRENT, 20, 0, MODE_EMA, PRICE_CLOSE);
   int hE50   = iMA(_Symbol, PERIOD_CURRENT, 50, 0, MODE_EMA, PRICE_CLOSE);
   int hE200  = iMA(_Symbol, PERIOD_CURRENT, 200, 0, MODE_EMA, PRICE_CLOSE);
   int hRsi   = iRSI(_Symbol, PERIOD_CURRENT, 14, PRICE_CLOSE);
   int hMacd  = iMACD(_Symbol, PERIOD_CURRENT, 12, 26, 9, PRICE_CLOSE);
   int hAdx   = iADX(_Symbol, PERIOD_CURRENT, 14);

   int h1E20 = iMA(_Symbol, htf1, 20, 0, MODE_EMA, PRICE_CLOSE);
   int h1E50 = iMA(_Symbol, htf1, 50, 0, MODE_EMA, PRICE_CLOSE);
   int h1Atr = iATR(_Symbol, htf1, 14);
   int h1Adx = iADX(_Symbol, htf1, 14);

   int h2E20 = iMA(_Symbol, htf2, 20, 0, MODE_EMA, PRICE_CLOSE);
   int h2E50 = iMA(_Symbol, htf2, 50, 0, MODE_EMA, PRICE_CLOSE);
   int h2Atr = iATR(_Symbol, htf2, 14);
   int h2Adx = iADX(_Symbol, htf2, 14);

   int hdE20 = iMA(_Symbol, PERIOD_D1, 20, 0, MODE_EMA, PRICE_CLOSE);
   int hdE50 = iMA(_Symbol, PERIOD_D1, 50, 0, MODE_EMA, PRICE_CLOSE);
   int hdAtr = iATR(_Symbol, PERIOD_D1, 14);
   int hdAdx = iADX(_Symbol, PERIOD_D1, 14);

   // Wait briefly for indicator buffers to calculate
   Sleep(400);

   double bAtr14[], bAtr50[], bE20[], bE50[], bE200[], bRsi[], bMacdM[], bMacdS[], bAdx[], bPlus[], bMinus[];
   ArraySetAsSeries(bAtr14, false); ArraySetAsSeries(bAtr50, false);
   ArraySetAsSeries(bE20, false);   ArraySetAsSeries(bE50, false);  ArraySetAsSeries(bE200, false);
   ArraySetAsSeries(bRsi, false);   ArraySetAsSeries(bMacdM, false); ArraySetAsSeries(bMacdS, false);
   ArraySetAsSeries(bAdx, false);   ArraySetAsSeries(bPlus, false); ArraySetAsSeries(bMinus, false);

   if(CopyBuffer(hAtr14, 0, 1, copied, bAtr14) != copied ||
      CopyBuffer(hAtr50, 0, 1, copied, bAtr50) != copied ||
      CopyBuffer(hE20,   0, 1, copied, bE20)   != copied ||
      CopyBuffer(hE50,   0, 1, copied, bE50)   != copied ||
      CopyBuffer(hE200,  0, 1, copied, bE200)  != copied ||
      CopyBuffer(hRsi,   0, 1, copied, bRsi)   != copied ||
      CopyBuffer(hMacd,  0, 1, copied, bMacdM) != copied ||
      CopyBuffer(hMacd,  1, 1, copied, bMacdS) != copied ||
      CopyBuffer(hAdx,   0, 1, copied, bAdx)   != copied ||
      CopyBuffer(hAdx,   1, 1, copied, bPlus)  != copied ||
      CopyBuffer(hAdx,   2, 1, copied, bMinus) != copied)
   {
      Print("AuraQuant ParityDump: CopyBuffer failed");
      return;
   }

   string fname = "aq_parity_dump.csv";
   int fh = FileOpen(fname, FILE_WRITE | FILE_BIN | FILE_COMMON | FILE_SHARE_READ);
   if(fh == INVALID_HANDLE)
   {
      Print("AuraQuant ParityDump: Cannot open ", fname);
      return;
   }

   string hdr = "symbol,tf,bar_time,open,high,low,close,tick_volume,"
                "atr14,atr50,ema20,ema50,ema200,rsi14,macd_hist,adx14,pdi14,mdi14";
   for(int k = 0; k < 39; k++)
      hdr += StringFormat(",f%d", k);
   hdr += ",ml_prob\r\n";
   PD_AppendUtf8(fh, hdr);

   double fixedSpread = 20.0 * _Point;
   int startIdx = copied - nDump;
   int written = 0;

   for(int idx = startIdx; idx < copied; idx++)
   {
      double atrVal    = MathMax(bAtr14[idx], 10.0 * _Point);
      double atrRegime = atrVal / MathMax(bAtr50[idx], 1e-9);
      double closePx   = rates[idx].close;
      double openPx    = rates[idx].open;
      double hiPx      = rates[idx].high;
      double loPx      = rates[idx].low;
      double macdHist  = bMacdM[idx] - bMacdS[idx];

      int h1B = 0, h2B = 0, d1B = 0;
      double h1A = 20.0, h1S = 0.0, h2A = 20.0, h2S = 0.0, d1A = 20.0, d1S = 0.0;
      PD_LookupClosedHtf(htf1, rates[idx].time, h1E20, h1E50, h1Atr, h1Adx, closePx, h1B, h1A, h1S);
      PD_LookupClosedHtf(htf2, rates[idx].time, h2E20, h2E50, h2Atr, h2Adx, closePx, h2B, h2A, h2S);
      PD_LookupClosedHtf(PERIOD_D1, rates[idx].time, hdE20, hdE50, hdAtr, hdAdx, closePx, d1B, d1A, d1S);

      // Pure price features matching AuraQuant_PatternAI.mq5 1:1
      double netChg = MathAbs(closePx - rates[idx - 14].close);
      double sumDiff = 0.0;
      for(int j = idx - 13; j <= idx; j++) sumDiff += MathAbs(rates[j].close - rates[j - 1].close);
      double er14 = (sumDiff > 1e-12) ? (netChg / sumDiff) : 0.0;

      double sumVol = 0.0;
      for(int j = idx - 20; j < idx; j++) sumVol += (double)rates[j].tick_volume;
      double avgVol = sumVol / 20.0;
      double volRatio = (avgVol > 1.0) ? MathMin(5.0, (double)rates[idx].tick_volume / avgVol) : 1.0;

      double sumRng = 0.0, hi6 = rates[idx - 5].high, lo6 = rates[idx - 5].low;
      for(int j = idx - 5; j <= idx; j++)
      {
         sumRng += MathMax(0.0, rates[j].high - rates[j].low);
         if(rates[j].high > hi6) hi6 = rates[j].high;
         if(rates[j].low  < lo6) lo6 = rates[j].low;
      }
      double chop6 = sumRng / MathMax(hi6 - lo6, 1e-9);

      double sum20 = 0.0;
      for(int j = idx - 19; j <= idx; j++) sum20 += rates[j].close;
      double sma20 = sum20 / 20.0;
      double sq20 = 0.0;
      for(int j = idx - 19; j <= idx; j++) { double d = rates[j].close - sma20; sq20 += d * d; }
      double std20 = MathMax(MathSqrt(sq20 / 19.0), 1e-9);
      double bbZRaw = (closePx - sma20) / std20;

      double hh20 = rates[idx - 20].high, ll20 = rates[idx - 20].low;
      for(int j = idx - 19; j <= idx - 1; j++)
      {
         if(rates[j].high > hh20) hh20 = rates[j].high;
         if(rates[j].low  < ll20) ll20 = rates[j].low;
      }
      double donchRaw = (closePx - ll20) / MathMax(hh20 - ll20, 1e-9);
      double ret3Raw  = (closePx - rates[idx - 3].close) / atrVal;
      double ret8Raw  = (closePx - rates[idx - 8].close) / atrVal;

      double barRng   = MathMax(hiPx - loPx, 1e-9);
      double closePos = (closePx - loPx) / barRng;
      double lowWick  = MathMin(openPx, closePx) - loPx;
      double rejWick  = lowWick / barRng;
      double estSl    = 1.35 * atrVal;

      MqlDateTime barDt;
      TimeToStruct(rates[idx].time, barDt);
      double hourRad = 2.0 * M_PI * ((double)barDt.hour + (double)barDt.min / 60.0) / 24.0;

      double f[39];
      f[0]  = 0.72; f[1] = 1.0; f[2] = 0.0; f[3] = 0.0; f[4] = 2.0;
      f[5]  = (double)h1B; f[6]  = h1A; f[7]  = h1S;
      f[8]  = (double)h2B; f[9]  = h2A; f[10] = h2S;
      f[11] = (double)d1B; f[12] = d1A; f[13] = d1S;
      f[14] = (closePx - bE20[idx]) / atrVal;
      f[15] = (closePx - bE50[idx]) / atrVal;
      f[16] = (closePx - bE200[idx]) / atrVal;
      f[17] = (bE20[idx] - bE20[idx - 3]) / atrVal;
      f[18] = macdHist / atrVal;
      f[19] = (bRsi[idx] - 50.0) / 50.0;
      f[20] = bAdx[idx];
      f[21] = (bPlus[idx] - bMinus[idx]) / 50.0;
      f[22] = er14;
      f[23] = atrRegime;
      f[24] = volRatio;
      f[25] = closePos;
      f[26] = MathAbs(closePx - openPx) / atrVal;
      f[27] = rejWick;
      f[28] = chop6;
      f[29] = bbZRaw;
      f[30] = donchRaw;
      f[31] = ret3Raw;
      f[32] = ret8Raw;
      f[33] = 5.0;
      f[34] = 5.0;
      f[35] = estSl / atrVal;
      f[36] = fixedSpread / atrVal;
      f[37] = MathSin(hourRad);
      f[38] = MathCos(hourRad);

      double prob = AQ_PredictWinProb(f);

      string row = StringFormat("%s,%s,%I64d,%.6f,%.6f,%.6f,%.6f,%I64d,%.8f,%.8f,%.8f,%.8f,%.8f,%.8f,%.8f,%.8f,%.8f,%.8f",
                                _Symbol, PD_TfStr(Period()), (long)rates[idx].time,
                                openPx, hiPx, loPx, closePx, rates[idx].tick_volume,
                                bAtr14[idx], bAtr50[idx], bE20[idx], bE50[idx], bE200[idx],
                                bRsi[idx], macdHist, bAdx[idx], bPlus[idx], bMinus[idx]);
      for(int k = 0; k < 39; k++)
         row += StringFormat(",%.8f", f[k]);
      row += StringFormat(",%.8f\r\n", prob);
      PD_AppendUtf8(fh, row);
      written++;
   }

   FileClose(fh);
   IndicatorRelease(hAtr14); IndicatorRelease(hAtr50);
   IndicatorRelease(hE20);   IndicatorRelease(hE50); IndicatorRelease(hE200);
   IndicatorRelease(hRsi);   IndicatorRelease(hMacd); IndicatorRelease(hAdx);
   IndicatorRelease(h1E20);  IndicatorRelease(h1E50); IndicatorRelease(h1Atr); IndicatorRelease(h1Adx);
   IndicatorRelease(h2E20);  IndicatorRelease(h2E50); IndicatorRelease(h2Atr); IndicatorRelease(h2Adx);
   IndicatorRelease(hdE20);  IndicatorRelease(hdE50); IndicatorRelease(hdAtr); IndicatorRelease(hdAdx);

   PrintFormat("AuraQuant ParityDump DONE: wrote %d bars (%s %s) -> Common\\Files\\%s",
               written, _Symbol, PD_TfStr(Period()), fname);
   Alert(StringFormat("AuraQuant ParityDump: บันทึกครบ %d แท่ง (%s %s) ลง %s แล้ว",
                      written, _Symbol, PD_TfStr(Period()), fname));
}
//+------------------------------------------------------------------+
