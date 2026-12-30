//+------------------------------------------------------------------+
//|                                       AuraQuant_PriceAction.mqh  |
//|  v5.15 Senior Price Action Candlestick Validator & Zone Context  |
//|  Strict Body/Wick Ratios + Confirmation + Indecision + Key Zones |
//+------------------------------------------------------------------+
#ifndef __AURAQUANT_PRICE_ACTION_MQH__
#define __AURAQUANT_PRICE_ACTION_MQH__

struct CandlePAVerdict
{
   bool   valid;
   int    direction;       // 1 = BUY, -1 = SELL, 0 = NONE
   bool   is_reversal;     // true for Reversal patterns, false for Continuation
   bool   is_indecision;   // true if bar is Doji / Spinning Top / Harami slowdown
   string name;
   string indecision_name;
   double confidence;
   double invalidation;
   double target;
};

void AQ_InitCandlePA(CandlePAVerdict &v)
{
   v.valid           = false;
   v.direction       = 0;
   v.is_reversal     = false;
   v.is_indecision   = false;
   v.name            = "";
   v.indecision_name = "";
   v.confidence      = 0.0;
   v.invalidation    = 0.0;
   v.target          = 0.0;
}

bool AQ_IsStrongBullBar(const MqlRates &r, double minBody, double maxUpWickFrac, double minClosePos)
{
   double rng  = MathMax(r.high - r.low, 1e-9);
   double body = r.close - r.open;
   if(body <= 0.0 || body < minBody)
      return false;
   double upWick = r.high - r.close;
   double cPos   = (r.close - r.low) / rng;
   return (upWick <= maxUpWickFrac * rng && cPos >= minClosePos);
}

bool AQ_IsStrongBearBar(const MqlRates &r, double minBody, double maxDnWickFrac, double minBearClosePos)
{
   double rng  = MathMax(r.high - r.low, 1e-9);
   double body = r.open - r.close;
   if(body <= 0.0 || body < minBody)
      return false;
   double dnWick = r.close - r.low;
   double bearPos = (r.high - r.close) / rng;
   return (dnWick <= maxDnWickFrac * rng && bearPos >= minBearClosePos);
}

// Evaluates all Senior Price Action candlestick patterns strictly on closed bars ending at endIdx.
// Requires endIdx >= 5 and valid atrVal > 0.
void AQ_ScanStrictCandlesticks(const MqlRates &rates[], int endIdx, double atrVal,
                               double nearestSupport, double nearestResistance,
                               CandlePAVerdict &out)
{
   AQ_InitCandlePA(out);
   if(endIdx < 5 || endIdx >= ArraySize(rates) || atrVal <= 0.0)
      return;

   MqlRates r0 = rates[endIdx];
   MqlRates r1 = rates[endIdx - 1];
   MqlRates r2 = rates[endIdx - 2];
   MqlRates r3 = rates[endIdx - 3];
   MqlRates r4 = rates[endIdx - 4];

   double rng0    = MathMax(r0.high - r0.low, 1e-9);
   double body0   = MathAbs(r0.close - r0.open);
   double upWick0 = r0.high - MathMax(r0.open, r0.close);
   double dnWick0 = MathMin(r0.open, r0.close) - r0.low;

   double rng1    = MathMax(r1.high - r1.low, 1e-9);
   double body1   = MathAbs(r1.close - r1.open);
   double upWick1 = r1.high - MathMax(r1.open, r1.close);
   double dnWick1 = MathMin(r1.open, r1.close) - r1.low;

   double body2   = MathAbs(r2.close - r2.open);
   double body3   = MathAbs(r3.close - r3.open);
   double body4   = MathAbs(r4.close - r4.open);

   // Local micro-context for reversal gating (dip before bullish reversal, rally before bearish reversal)
   double minLow5  = r0.low;
   double maxHigh5 = r0.high;
   for(int k = 1; k <= 4; k++)
   {
      if(rates[endIdx - k].low  < minLow5)  minLow5  = rates[endIdx - k].low;
      if(rates[endIdx - k].high > maxHigh5) maxHigh5 = rates[endIdx - k].high;
   }
   bool nearSup   = (nearestSupport > 0.0 && MathAbs(MathMin(r0.low, r1.low) - nearestSupport) <= 0.90 * atrVal);
   bool nearRes   = (nearestResistance > 0.0 && MathAbs(MathMax(r0.high, r1.high) - nearestResistance) <= 0.90 * atrVal);
   bool prevDip   = (r1.close < r4.close) || (MathMin(r0.low, r1.low) <= minLow5 + 0.15 * atrVal) || nearSup;
   bool prevRally = (r1.close > r4.close) || (MathMax(r0.high, r1.high) >= maxHigh5 - 0.15 * atrVal) || nearRes;

   // Indecision / Slowdown check: Doji, Spinning Top, Harami (do NOT counter-trade blindly)
   bool isDojiSpin = (body0 <= 0.20 * rng0 && upWick0 >= 0.25 * rng0 && dnWick0 >= 0.25 * rng0);
   bool isHarami   = (body1 >= 0.45 * atrVal && body0 <= 0.42 * body1 &&
                      MathMax(r0.open, r0.close) <= MathMax(r1.open, r1.close) &&
                      MathMin(r0.open, r0.close) >= MathMin(r1.open, r1.close));
   if(isDojiSpin)
   {
      out.is_indecision   = true;
      out.indecision_name = (body0 <= 0.08 * rng0) ? "Doji" : "Spinning Top";
   }
   else if(isHarami)
   {
      out.is_indecision   = true;
      out.indecision_name = "Harami";
   }

   // =========================================================================
   // 1. MULTI-BAR CONTINUATION PATTERNS (Rising / Falling Three Methods)
   // =========================================================================
   if(r4.close > r4.open && body4 >= 0.60 * atrVal &&
      r0.close > r0.open && body0 >= 0.50 * atrVal && r0.close > r4.high &&
      body3 <= 0.55 * body4 && body2 <= 0.55 * body4 && body1 <= 0.55 * body4 &&
      MathMin(r3.low, MathMin(r2.low, r1.low)) >= r4.low - 0.10 * atrVal &&
      MathMax(r3.high, MathMax(r2.high, r1.high)) <= r4.high + 0.10 * atrVal)
   {
      out.valid        = true;
      out.direction    = 1;
      out.is_reversal  = false;
      out.name         = "Rising Three Methods";
      out.confidence   = 0.69;
      out.invalidation = MathMin(r4.low, MathMin(r1.low, r0.low)) - 0.30 * atrVal;
      out.target       = r0.close + 2.0 * MathMax(r0.close - out.invalidation, atrVal);
      return;
   }

   if(r4.close < r4.open && body4 >= 0.60 * atrVal &&
      r0.close < r0.open && body0 >= 0.50 * atrVal && r0.close < r4.low &&
      body3 <= 0.55 * body4 && body2 <= 0.55 * body4 && body1 <= 0.55 * body4 &&
      MathMax(r3.high, MathMax(r2.high, r1.high)) <= r4.high + 0.10 * atrVal &&
      MathMin(r3.low, MathMin(r2.low, r1.low)) >= r4.low - 0.10 * atrVal)
   {
      out.valid        = true;
      out.direction    = -1;
      out.is_reversal  = false;
      out.name         = "Falling Three Methods";
      out.confidence   = 0.69;
      out.invalidation = MathMax(r4.high, MathMax(r1.high, r0.high)) + 0.30 * atrVal;
      out.target       = r0.close - 2.0 * MathMax(out.invalidation - r0.close, atrVal);
      return;
   }

   // =========================================================================
   // 2. THREE-BAR REVERSAL PATTERNS (Three White Soldiers / Black Crows / Stars)
   // =========================================================================
   if(prevDip &&
      AQ_IsStrongBullBar(r2, 0.35 * atrVal, 0.30, 0.68) &&
      AQ_IsStrongBullBar(r1, 0.35 * atrVal, 0.30, 0.68) &&
      AQ_IsStrongBullBar(r0, 0.35 * atrVal, 0.30, 0.68) &&
      r1.close > r2.close && r0.close > r1.close)
   {
      out.valid        = true;
      out.direction    = 1;
      out.is_reversal  = true;
      out.name         = "Three White Soldiers";
      out.confidence   = 0.70;
      out.invalidation = MathMin(r2.low, MathMin(r1.low, r0.low)) - 0.30 * atrVal;
      out.target       = r0.close + 2.0 * MathMax(r0.close - out.invalidation, atrVal);
      return;
   }

   if(prevRally &&
      AQ_IsStrongBearBar(r2, 0.35 * atrVal, 0.30, 0.68) &&
      AQ_IsStrongBearBar(r1, 0.35 * atrVal, 0.30, 0.68) &&
      AQ_IsStrongBearBar(r0, 0.35 * atrVal, 0.30, 0.68) &&
      r1.close < r2.close && r0.close < r1.close)
   {
      out.valid        = true;
      out.direction    = -1;
      out.is_reversal  = true;
      out.name         = "Three Black Crows";
      out.confidence   = 0.70;
      out.invalidation = MathMax(r2.high, MathMax(r1.high, r0.high)) + 0.30 * atrVal;
      out.target       = r0.close - 2.0 * MathMax(out.invalidation - r0.close, atrVal);
      return;
   }

   if(prevDip &&
      r2.close < r2.open && body2 >= 0.45 * atrVal &&
      body1 <= 0.45 * body2 &&
      r0.close > r0.open && body0 >= 0.35 * atrVal &&
      r0.close >= 0.5 * (r2.open + r2.close))
   {
      out.valid        = true;
      out.direction    = 1;
      out.is_reversal  = true;
      out.name         = "Morning Star";
      out.confidence   = 0.69;
      out.invalidation = MathMin(r0.low, MathMin(r1.low, r2.low)) - 0.35 * atrVal;
      out.target       = r0.close + 2.0 * MathMax(r0.close - out.invalidation, atrVal);
      return;
   }

   if(prevRally &&
      r2.close > r2.open && body2 >= 0.45 * atrVal &&
      body1 <= 0.45 * body2 &&
      r0.close < r0.open && body0 >= 0.35 * atrVal &&
      r0.close <= 0.5 * (r2.open + r2.close))
   {
      out.valid        = true;
      out.direction    = -1;
      out.is_reversal  = true;
      out.name         = "Evening Star";
      out.confidence   = 0.69;
      out.invalidation = MathMax(r0.high, MathMax(r1.high, r2.high)) + 0.35 * atrVal;
      out.target       = r0.close - 2.0 * MathMax(out.invalidation - r0.close, atrVal);
      return;
   }

   // =========================================================================
   // 3. TWO-BAR REVERSAL PATTERNS (Engulfing, Piercing Line, Dark Cloud Cover,
   //    Confirmed Inverted Hammer, Confirmed Hanging Man)
   // =========================================================================
   if(prevDip &&
      r1.close < r1.open && r0.close > r0.open && body0 >= 0.42 * atrVal &&
      r0.open <= r1.close + 0.08 * atrVal && r0.close >= r1.open && body0 > body1 * 1.05)
   {
      out.valid        = true;
      out.direction    = 1;
      out.is_reversal  = true;
      out.name         = "Bullish Engulfing";
      out.confidence   = 0.66;
      out.invalidation = MathMin(r0.low, r1.low) - 0.35 * atrVal;
      out.target       = r0.close + 2.0 * MathMax(r0.close - out.invalidation, atrVal);
      return;
   }

   if(prevRally &&
      r1.close > r1.open && r0.close < r0.open && body0 >= 0.42 * atrVal &&
      r0.open >= r1.close - 0.08 * atrVal && r0.close <= r1.open && body0 > body1 * 1.05)
   {
      out.valid        = true;
      out.direction    = -1;
      out.is_reversal  = true;
      out.name         = "Bearish Engulfing";
      out.confidence   = 0.66;
      out.invalidation = MathMax(r0.high, r1.high) + 0.35 * atrVal;
      out.target       = r0.close - 2.0 * MathMax(out.invalidation - r0.close, atrVal);
      return;
   }

   // Piercing Line: r1 strong bearish -> r0 bullish opens near/below r1.low and closes > 50% of r1 body
   if(prevDip &&
      r1.close < r1.open && body1 >= 0.45 * atrVal &&
      r0.close > r0.open && r0.open <= r1.low + 0.12 * atrVal &&
      r0.close > 0.5 * (r1.open + r1.close) && r0.close < r1.open)
   {
      out.valid        = true;
      out.direction    = 1;
      out.is_reversal  = true;
      out.name         = "Piercing Line";
      out.confidence   = 0.65;
      out.invalidation = MathMin(r0.low, r1.low) - 0.35 * atrVal;
      out.target       = r0.close + 2.0 * MathMax(r0.close - out.invalidation, atrVal);
      return;
   }

   // Dark Cloud Cover: r1 strong bullish -> r0 bearish opens near/above r1.high and closes < 50% of r1 body
   if(prevRally &&
      r1.close > r1.open && body1 >= 0.45 * atrVal &&
      r0.close < r0.open && r0.open >= r1.high - 0.12 * atrVal &&
      r0.close < 0.5 * (r1.open + r1.close) && r0.close > r1.open)
   {
      out.valid        = true;
      out.direction    = -1;
      out.is_reversal  = true;
      out.name         = "Dark Cloud Cover";
      out.confidence   = 0.65;
      out.invalidation = MathMax(r0.high, r1.high) + 0.35 * atrVal;
      out.target       = r0.close - 2.0 * MathMax(out.invalidation - r0.close, atrVal);
      return;
   }

   // Confirmed Inverted Hammer: r1 upper wick >= 2x body after dip, AND r0 closed bullish ABOVE r1.high
   if(prevDip &&
      rng1 >= 0.55 * atrVal && upWick1 >= MathMax(2.0 * MathMax(body1, 1e-6), 0.55 * rng1) &&
      dnWick1 <= 0.20 * rng1 &&
      r0.close > r0.open && r0.close > r1.high)
   {
      out.valid        = true;
      out.direction    = 1;
      out.is_reversal  = true;
      out.name         = "Inverted Hammer";
      out.confidence   = 0.64;
      out.invalidation = MathMin(r0.low, r1.low) - 0.30 * atrVal;
      out.target       = r0.close + 2.0 * MathMax(r0.close - out.invalidation, atrVal);
      return;
   }

   // Confirmed Hanging Man: r1 lower wick >= 2x body after rally, AND r0 closed bearish BELOW r1.low
   if(prevRally &&
      rng1 >= 0.55 * atrVal && dnWick1 >= MathMax(2.0 * MathMax(body1, 1e-6), 0.55 * rng1) &&
      upWick1 <= 0.20 * rng1 &&
      r0.close < r0.open && r0.close < r1.low)
   {
      out.valid        = true;
      out.direction    = -1;
      out.is_reversal  = true;
      out.name         = "Hanging Man";
      out.confidence   = 0.64;
      out.invalidation = MathMax(r0.high, r1.high) + 0.30 * atrVal;
      out.target       = r0.close - 2.0 * MathMax(out.invalidation - r0.close, atrVal);
      return;
   }

   // =========================================================================
   // 4. SINGLE-BAR STRICT WICK REVERSALS (Hammer/Dragonfly, Shooting Star/Gravestone)
   // =========================================================================
   if(prevDip &&
      rng0 >= 0.60 * atrVal &&
      dnWick0 >= MathMax(2.0 * MathMax(body0, 1e-6), 0.58 * rng0) &&
      upWick0 <= 0.18 * rng0 &&
      r0.close >= r0.low + 0.65 * rng0)
   {
      out.valid        = true;
      out.direction    = 1;
      out.is_reversal  = true;
      out.name         = (body0 <= 0.12 * rng0) ? "Dragonfly Doji" : "Hammer";
      out.confidence   = 0.65;
      out.invalidation = r0.low - 0.30 * atrVal;
      out.target       = r0.close + 2.0 * MathMax(r0.close - out.invalidation, atrVal);
      return;
   }

   if(prevRally &&
      rng0 >= 0.60 * atrVal &&
      upWick0 >= MathMax(2.0 * MathMax(body0, 1e-6), 0.58 * rng0) &&
      dnWick0 <= 0.18 * rng0 &&
      r0.close <= r0.high - 0.65 * rng0)
   {
      out.valid        = true;
      out.direction    = -1;
      out.is_reversal  = true;
      out.name         = (body0 <= 0.12 * rng0) ? "Gravestone Doji" : "Shooting Star";
      out.confidence   = 0.65;
      out.invalidation = r0.high + 0.30 * atrVal;
      out.target       = r0.close - 2.0 * MathMax(out.invalidation - r0.close, atrVal);
      return;
   }

   // =========================================================================
   // 5. MOMENTUM CONTINUATION MARUBOZU (Full-body bar with tiny wicks, not over-extended)
   // =========================================================================
   if(r0.close > r0.open && body0 >= 0.70 * atrVal && body0 <= 1.40 * atrVal &&
      (body0 / rng0) >= 0.85 && upWick0 <= 0.08 * rng0 && dnWick0 <= 0.08 * rng0 &&
      r0.close > r1.high)
   {
      out.valid        = true;
      out.direction    = 1;
      out.is_reversal  = false;
      out.name         = "Bullish Marubozu";
      out.confidence   = 0.64;
      out.invalidation = r0.low - 0.25 * atrVal;
      out.target       = r0.close + 2.0 * MathMax(r0.close - out.invalidation, atrVal);
      return;
   }

   if(r0.close < r0.open && body0 >= 0.70 * atrVal && body0 <= 1.40 * atrVal &&
      (body0 / rng0) >= 0.85 && upWick0 <= 0.08 * rng0 && dnWick0 <= 0.08 * rng0 &&
      r0.close < r1.low)
   {
      out.valid        = true;
      out.direction    = -1;
      out.is_reversal  = false;
      out.name         = "Bearish Marubozu";
      out.confidence   = 0.64;
      out.invalidation = r0.high + 0.25 * atrVal;
      out.target       = r0.close - 2.0 * MathMax(out.invalidation - r0.close, atrVal);
      return;
   }
}

// Classifies whether current setup sits at a key Price Action zone (Support/Resistance, EMA20/50, Sweep, Chart Breakout)
string AQ_EvaluateLocationContext(int dir, double closePx, double lowPx, double highPx, double atrVal,
                                  double supPx, double resPx, double ema20, double ema50,
                                  bool hasChartPat, bool isSweep, bool &outAtKeyZone)
{
   outAtKeyZone = false;
   if(atrVal <= 0.0)
      return "MID_RANGE";

   if(isSweep)
   {
      outAtKeyZone = true;
      return "KEY_ZONE(LiquiditySweep)";
   }
   if(dir > 0 && supPx > 0.0 && MathAbs(lowPx - supPx) <= 0.90 * atrVal)
   {
      outAtKeyZone = true;
      return "KEY_ZONE(Support)";
   }
   if(dir < 0 && resPx > 0.0 && MathAbs(highPx - resPx) <= 0.90 * atrVal)
   {
      outAtKeyZone = true;
      return "KEY_ZONE(Resistance)";
   }
   if(ema20 > 0.0 && MathAbs(closePx - ema20) <= 0.65 * atrVal)
   {
      outAtKeyZone = true;
      return "KEY_ZONE(EMA20)";
   }
   if(ema50 > 0.0 && MathAbs(closePx - ema50) <= 0.65 * atrVal)
   {
      outAtKeyZone = true;
      return "KEY_ZONE(EMA50)";
   }
   if(hasChartPat)
   {
      outAtKeyZone = true;
      return "KEY_ZONE(ChartBreakout)";
   }
   return "MID_RANGE";
}

#endif // __AURAQUANT_PRICE_ACTION_MQH__
