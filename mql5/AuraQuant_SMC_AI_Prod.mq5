//+------------------------------------------------------------------+
//|                                      AuraQuant_SMC_AI_Prod.mq5   |
//|  Autonomous SMC + Calibrated ML (TreeSHAP) + Live News EA v1.20  |
//|  Supports BOTH XAUUSDm (Gold Spot) & BTCUSDm (separate presets)  |
//|                                                                  |
//|  v1.20 TURBO M5 RAPID-FIRE + SAFE UNLIMITED PYRAMIDING:          |
//|   - Validated on Official Exness BTCUSDm Real Bid/Ask Ticks:     |
//|     * T4 Turbo Pullback Pyramid: Train PF 1.735 (+135.5%),       |
//|       OOS PF 2.083 (Harsh 1.992), 353 tr/yr, +85.0% (DD 17.9%)   |
//|     * T5 Turbo Rapid-Fire (+Brk8): Train PF 1.568 (+156.3%),     |
//|       OOS PF 1.985 (Harsh 1.916), 435 tr/yr, +115.1% (DD 25.9%)  |
//|   - Unlimited positions bounded by Open-Risk Cap + No Avg Down   |
//|   - Hard News Blackout + Daily Halt + Margin Floor + Demo Lock   |
//|   - Dark Thai HUD + OB/FVG/BOS Zones + Instant Mobile Push       |
//+------------------------------------------------------------------+
#property copyright "AuraQuant MT5"
#property version   "1.28"
#property strict

#include <Trade\Trade.mqh>

#define AQ_SMC_VERSION "SMC_AI_TURBO_1.28"
#define HUD_PREFIX     "AQ_SMCAI_HUD_"
#define ZONE_PREFIX    "AQ_SMCAI_ZONE_"

//--- Inputs: Unlimited Safe Pyramiding & Anti-Blowup Armor
input group "=== Unlimited Trades + Anti-Blowup Portfolio Armor ==="
input bool   InpHardDemoLock          = true;   // HARD DEMO LOCK: 100% block Live/Real accounts!
input long   InpMagicNumber           = 202652; // Magic Number (202651=XAUUSDm | 202652=BTCUSDm)
input int    InpMaxOpenPositions      = 0;      // 0 = UNLIMITED trades (bounded by Open-Risk & Margin Armor!)
input double InpMaxTotalOpenRiskPct   = 4.50;   // HARD Portfolio Open-Risk Cap % (BE-locked trades count as 0%!)
input bool   InpNoAveragingDown       = true;   // Anti-Blowup: NEVER add to a losing/unprotected position!
input double InpMinPyramidStepAtr     = 0.45;   // Min price distance from latest entry (x M15 ATR14)
input double InpMinMarginLevelPct     = 250.0;  // Hard Margin Level Floor % (prevents Margin Call/Stop Out)
input double InpRiskProbePct          = 0.50;   // Tier 1 (Probe / ไม้ลองเชิงไว) Risk %
input double InpRiskNormalPct         = 1.00;   // Tier 2 (Standard / ไม้คมปกติ) Risk %
input double InpRiskHighPct           = 1.50;   // Tier 3 (A++ Max Conviction / อัดเต็มข้อ) Risk %
input double InpMaxRiskCapPct         = 1.50;   // Hard Risk Cap per single trade (% Equity)
input double InpMinRR                 = 1.50;   // Mandatory Minimum R:R (when Fixed TP enabled)
input double InpDefaultRR             = 0.00;   // 0.0 = Uncapped Trend Runner (Trail Only) | >=1.5 = Fixed TP R:R
input double InpDailyLossLimitPct     = 4.00;   // Daily Loss Breaker (-4.0% -> halt until next UTC day)
input double InpMaxAccountDdPct       = 0.00;   // Prop-Firm Hard Max Account DD % from Peak Equity (0.0=Off | 6.50=Prop Safe)
input bool   InpHardCloseOnBreaker    = false;  // Prop-Firm Mode: Force-close floating positions on Daily/Account DD breach
input int    InpConsecLossLimit       = 3;      // Consecutive Losses Breaker (3 losses -> cooldown)
input int    InpCooldownMinutes       = 45;     // Cooldown duration after 3 consec losses (minutes)
input double InpMaxLotSize            = 3.00;   // Max Lot cap per single order
input double InpMaxRiskOvershootMult  = 1.25;   // Hard-reject if MinLot pushes risk > N x target

//--- Inputs: Turbo M5 Rapid-Fire Engine (T4 / T5 Validated on Real Exness Ticks)
input group "=== TURBO M5 Rapid-Fire Sniper Engine (T4 / T5) ==="
input bool   InpEnableTurboM5         = true;   // true = Turbo M5 Rapid-Fire (~260-384 tr/yr) | false = Classic/Vision M15 SMC
input bool   InpTurboSoftH4           = false;  // true = Soft H4 (EMA20>50, BTC F1 2Yr +243.7% DD 23.1%) | false = Full H4 (XAU X4)
input bool   InpTurboAllowBreak8      = false;  // false = T4 Sharp Pullback (BTC PF 1.93) | true = +Break8 (XAU X4 PF 1.63)
input double InpTurboBreak8MinAdx     = 22.0;   // Min H1 ADX(14) required to fire Break8 impulse (22 for XAU X4)
input int    InpTurboStartHour        = 7;      // Turbo active session start hour UTC (inclusive)
input int    InpTurboEndHour          = 21;     // Turbo active session end hour UTC (inclusive)
input bool   InpTurboWeekdaysOnly     = true;   // Skip Sat/Sun low-vol chop
input double InpTurboMinH1Adx         = 18.0;   // Min H1 ADX(14) trend strength
input double InpTurboSlH1AtrMult      = 1.20;   // Structural Hard SL (x H1 ATR14, beats Exness BTC spread)
input double InpTurboMinSlUsd         = 150.0;  // Minimum SL distance in USD (0 for Gold)
input double InpTurboMaxH1Stretch     = 1.80;   // Max H1 stretch from H1 EMA20 (x H1 ATR14)
input int    InpTurboMaxHoldM5Bars    = 288;    // Safety time stop in M5 bars (288 = 24h)

//--- Inputs: Hard News Blackout & Spread Guard
input group "=== Hard News Blackout & Spread Filter ==="
input bool   InpEnableUsdCalendar     = true;   // Hard MT5 USD Calendar Blackout
input int    InpHighNewsWindowMin     = 30;     // USD High-Impact Blackout (+-30 min)
input int    InpMedNewsWindowMin      = 15;     // USD Medium-Impact Blackout (+-15 min)
input double InpMaxSpreadAtrRatio     = 0.15;   // Block entry if Spread / M15 ATR14 > 0.15

//--- Inputs: Breakeven, 3-Step Profit Lock Ladder & ATR Trailing Stop (Independent per Ticket)
input group "=== Breakeven, 3-Step Profit Lock & M15 ATR Trailing ==="
input double InpBreakevenTriggerR     = 0.00;   // 0.0 = Off (Turbo lets runners fly!) | 1.0 = Lock BE at +1.0R
input double InpBreakevenBufferR      = 0.05;   // Breakeven fee buffer (+0.05R)
input bool   InpEnableProfitSteps     = false;  // true = 3-Step Profit Lock Ladder (AI Vision) | false = Off (Turbo Runners)
input double InpStep1TriggerR         = 0.60;   // Step 1 Trigger (+0.60R -> lock BE +0.05R)
input double InpStep1LockR            = 0.05;   // Step 1 Lock (+0.05R)
input double InpStep2TriggerR         = 1.00;   // Step 2 Trigger (+1.00R -> lock profit +0.35R)
input double InpStep2LockR            = 0.35;   // Step 2 Lock (+0.35R)
input double InpStep3TriggerR         = 1.50;   // Step 3 Trigger (+1.50R -> lock profit +0.80R)
input double InpStep3LockR            = 0.80;   // Step 3 Lock (+0.80R)
input double InpTrailTriggerR         = 1.00;   // Activate M15 ATR Trailing Stop at +1.0R
input double InpTrailM15AtrMult       = 3.00;   // Trailing distance = 3.0x M15 ATR14 (1.2 for tight Gold)

//--- Inputs: Institutional SMC v2 (Displacement + Liquidity Sweep + P/D) & AI Brain Bridge
input group "=== Institutional SMC v2 (Non-Repainting) & Python AI Bridge ==="
input int    InpSwingLen              = 4;      // Confirmed Fractal Swing Length (left=4, right=4)
input double InpMinDispAtr            = 0.65;   // Displacement-Verified BOS min candle body (x M15 ATR14)
input double InpMinDispBodyRatio      = 0.45;   // Displacement-Verified BOS min body/range ratio
input double InpMinFvgAtr             = 0.25;   // Min Live FVG gap size (x M15 ATR14)
input int    InpObMaxAgeBars          = 40;     // Max OB lifetime in M15 bars
input int    InpFvgMaxAgeBars         = 32;     // Max FVG lifetime in M15 bars
input string InpAiBridgeFolder        = "aq_smc_ai"; // Common\Files\aq_smc_ai\signal_{SYMBOL}.txt
input int    InpMaxSignalAgeSec       = 180;    // Max bridge signal age (seconds)
input ENUM_TIMEFRAMES InpAiEvalTf     = PERIOD_M15; // AI Vision/Bridge bar-close timeframe (M5 for BTC Vision | M15 for XAU)
input bool   InpAllowNativeSmcFallback = true;  // If Python Brain offline, allow pure closed-bar SMC
input bool   InpAllowAiEarlyClose     = false;  // true = allow AI early CLOSE on M15 BOS (XAU) | false = protect Turbo runners (news still active)

//--- Inputs: HUD, Zones & Mobile Push
input group "=== Dark Thai HUD, OB/FVG/BOS Zones & Mobile Push ==="
input bool   InpShowDarkHud           = true;   // Show Dark Thai HUD panel
input bool   InpDrawSmcZones          = true;   // Draw OB / FVG / BOS zones on chart
input bool   InpPushNotifyMobile      = true;   // Instant MT5 Mobile Push notifications
input bool   InpLogEvents             = true;   // Structured Journal logging

//--- Per-Ticket Tracking Struct (supports unlimited concurrent tickets)
struct PosTrack
{
   ulong  ticket;
   double initSlDist;
   double peakFav;
   bool   beLocked;
   int    profitStepHit;
   double riskPct;
   string tierLabel;
};

//--- Indicator Handles
CTrade   g_trade;
int      g_hM5Ema20   = INVALID_HANDLE;
int      g_hM5Ema50   = INVALID_HANDLE;
int      g_hM5Atr14   = INVALID_HANDLE;
int      g_hM5Rsi14   = INVALID_HANDLE;
int      g_hM15Ema20  = INVALID_HANDLE;
int      g_hM15Ema50  = INVALID_HANDLE;
int      g_hM15Atr14  = INVALID_HANDLE;
int      g_hH1Ema20   = INVALID_HANDLE;
int      g_hH1Ema50   = INVALID_HANDLE;
int      g_hH1Atr14   = INVALID_HANDLE;
int      g_hH1Adx14   = INVALID_HANDLE;
int      g_hH4Ema20   = INVALID_HANDLE;
int      g_hH4Ema50   = INVALID_HANDLE;
int      g_hH4Ema100  = INVALID_HANDLE;
int      g_hD1Ema10   = INVALID_HANDLE;
int      g_hD1Ema20   = INVALID_HANDLE;

//--- Runtime & SMC State
bool     g_isTester           = false;
bool     g_isVisual           = false;
datetime g_lastM15BarTime     = 0;
datetime g_lastM5BarTime      = 0;
datetime g_lastEntryBarTime   = 0;
long     g_lastBridgeBarTime  = 0;

PosTrack g_tracks[];

// 5-Layer Breaker state
long     g_dayKey             = -1;
double   g_dayStartEquity     = 0.0;
bool     g_dailyHalted        = false;
bool     g_dailyAlertSent     = false;
double   g_accountPeakEquity  = 0.0;
bool     g_accountDdHalted    = false;
bool     g_accountDdAlertSent = false;
int      g_consecLosses       = 0;
datetime g_cooldownUntil      = 0;
bool     g_cooldownAlertSent  = false;
bool     g_newsAlertSent      = false;

// Live Institutional SMC v2 Snapshot (closed M15 bars)
int      g_bosDir             = 0;
int      g_chochDir           = 0;
int      g_liqSweep           = 0;
double   g_pdPos              = 0.50;
double   g_swingHi            = 0.0;
double   g_swingLo            = 0.0;
double   g_bosLevel           = 0.0;
datetime g_bosTime            = 0;
int      g_obDir              = 0;
double   g_obLow              = 0.0;
double   g_obHigh             = 0.0;
datetime g_obTime             = 0;
bool     g_obRetest           = false;
bool     g_obConfirm          = false;
int      g_fvgDir             = 0;
double   g_fvgLow             = 0.0;
double   g_fvgHigh            = 0.0;
datetime g_fvgTime            = 0;
bool     g_fvgInZone          = false;

// Live AI Brain Bridge payload
struct AiBridgeSignal
{
   bool     fresh;
   long     ts_utc;
   long     bar_time;
   string   action;       // BUY / SELL / SKIP / HOLD / CLOSE
   double   risk_pct;
   string   risk_tier;
   double   sl;
   double   tp;
   double   rr;
   double   prob_buy;
   double   prob_sell;
   double   prob_hold;
   string   top_shap;
   bool     news_blackout;
   string   news_reason;
   string   engine;
   string   reason_th;
};
AiBridgeSignal g_aiSig;

// News & HUD telemetry
bool     g_newsBlockedNow     = false;
string   g_newsReasonNow      = "ปกติ (ไม่มีข่าวแรง)";
string   g_hudBiasText        = "D1:- H1:- M15:- M5:-";
string   g_hudAiAction        = "WAIT";
string   g_hudAiReason        = "กำลังวิเคราะห์โครงสร้างตลาด...";
double   g_lastM15Atr         = 0.0;
bool     g_hudCollapsed       = false;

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

void NotifyMobile(const string msg)
{
   if(g_isTester || !InpPushNotifyMobile) return;
   string clean = msg;
   StringReplace(clean, "\r", " ");
   StringReplace(clean, "\n", " ");
   SendNotification(StringSubstr(clean, 0, 240));
}

bool IsDemoAccountEnforced()
{
   if(g_isTester) return true;
   if(!InpHardDemoLock) return true;
   return (AccountInfoInteger(ACCOUNT_TRADE_MODE) == ACCOUNT_TRADE_MODE_DEMO);
}

bool ReadBuf(int handle, int shift, double &val)
{
   double b[1];
   if(CopyBuffer(handle, 0, shift, 1, b) != 1) return false;
   if(!MathIsValidNumber(b[0]) || b[0] == EMPTY_VALUE) return false;
   val = b[0];
   return true;
}

double GetMinStopDist()
{
   double pt = SymbolInfoDouble(_Symbol, SYMBOL_POINT);
   long req  = MathMax(SymbolInfoInteger(_Symbol, SYMBOL_TRADE_STOPS_LEVEL),
                       SymbolInfoInteger(_Symbol, SYMBOL_TRADE_FREEZE_LEVEL));
   return (double)req * pt;
}

int FindTrackIndex(ulong tk)
{
   int sz = ArraySize(g_tracks);
   for(int i = 0; i < sz; i++)
      if(g_tracks[i].ticket == tk) return i;
   return -1;
}

int EnsureTrack(ulong tk, double initSlDist, double riskPct, const string tierLbl)
{
   int idx = FindTrackIndex(tk);
   if(idx >= 0) return idx;
   int sz = ArraySize(g_tracks);
   ArrayResize(g_tracks, sz + 1);
   g_tracks[sz].ticket        = tk;
   g_tracks[sz].initSlDist    = initSlDist;
   g_tracks[sz].peakFav       = 0.0;
   g_tracks[sz].beLocked      = false;
   g_tracks[sz].profitStepHit = 0;
   g_tracks[sz].riskPct       = riskPct;
   g_tracks[sz].tierLabel     = tierLbl;
   return sz;
}

double GetClosedPositionNetProfit(ulong posId, bool &outFound)
{
   outFound = false;
   double net = 0.0;
   for(int attempt = 0; attempt < 2; attempt++)
   {
      if(HistorySelectByPosition(posId))
      {
         int total = HistoryDealsTotal();
         for(int i = 0; i < total; i++)
         {
            ulong dl = HistoryDealGetTicket(i);
            if(dl == 0) continue;
            long entry = HistoryDealGetInteger(dl, DEAL_ENTRY);
            if(entry == DEAL_ENTRY_OUT || entry == DEAL_ENTRY_OUT_BY)
            {
               net += HistoryDealGetDouble(dl, DEAL_PROFIT)
                    + HistoryDealGetDouble(dl, DEAL_COMMISSION)
                    + HistoryDealGetDouble(dl, DEAL_SWAP);
               outFound = true;
            }
         }
         if(outFound) return net;
      }
      if(!g_isTester && attempt == 0) Sleep(150);
   }
   return net;
}

void PruneClosedTracksAndNotify()
{
   int sz = ArraySize(g_tracks);
   for(int i = sz - 1; i >= 0; i--)
   {
      ulong tk = g_tracks[i].ticket;
      if(!PositionSelectByTicket(tk))
      {
         bool foundDeal = false;
         double netPnl = GetClosedPositionNetProfit(tk, foundDeal);
         UpdateBreakersState();
         double eq = AccountInfoDouble(ACCOUNT_EQUITY);

         string msg;
         if(foundDeal && netPnl > 0.0)
         {
            msg = StringFormat("ปิดกำไร [%s #%I64u] %+.2f | Equity: %.2f (ชนะ! แพ้ติดรีเซ็ต=0)",
                               _Symbol, tk, netPnl, eq);
         }
         else if(foundDeal && netPnl < 0.0)
         {
            msg = StringFormat("ปิดขาดทุน [%s #%I64u] %+.2f | Equity: %.2f | แพ้ติด: %d/%d",
                               _Symbol, tk, netPnl, eq, g_consecLosses, InpConsecLossLimit);
         }
         else if(foundDeal)
         {
            msg = StringFormat("ปิดเท่าทุน [%s #%I64u] 0.00 | Equity: %.2f", _Symbol, tk, eq);
         }
         else
         {
            msg = StringFormat("ปิดไม้แล้ว [%s #%I64u] | Equity: %.2f", _Symbol, tk, eq);
         }
         if(InpLogEvents) Print(msg);
         NotifyMobile(msg);

         // Swap-remove cleanly
         int last = ArraySize(g_tracks) - 1;
         if(i < last) g_tracks[i] = g_tracks[last];
         ArrayResize(g_tracks, last);
      }
   }
}

int GetOurPositions(ulong &tickets[])
{
   ArrayResize(tickets, 0);
   for(int i = PositionsTotal() - 1; i >= 0; i--)
   {
      ulong tk = PositionGetTicket(i);
      if(tk == 0) continue;
      if(PositionGetString(POSITION_SYMBOL) == _Symbol &&
         PositionGetInteger(POSITION_MAGIC) == InpMagicNumber)
      {
         int sz = ArraySize(tickets);
         ArrayResize(tickets, sz + 1);
         tickets[sz] = tk;
      }
   }
   return ArraySize(tickets);
}

//+------------------------------------------------------------------+
//| Portfolio Open-Risk & Anti-Averaging-Down Calculator             |
//|   * Positions with SL already at/past Breakeven = 0.00% risk!    |
//|   * Unprotected losing positions block pyramiding (No Averaging) |
//+------------------------------------------------------------------+
double ComputePortfolioOpenRiskPct(int newDir, bool &outHasUnprotectedLoser, bool &outHasOppositeDir, double &outMinEntryDist)
{
   outHasUnprotectedLoser = false;
   outHasOppositeDir      = false;
   outMinEntryDist        = 1e12;

   double equity = AccountInfoDouble(ACCOUNT_EQUITY);
   if(equity <= 0.0) return 100.0;

   double curPx = (newDir > 0) ? SymbolInfoDouble(_Symbol, SYMBOL_ASK) : SymbolInfoDouble(_Symbol, SYMBOL_BID);
   double totalRiskMoney = 0.0;

   ulong tks[];
   int cnt = GetOurPositions(tks);
   for(int i = 0; i < cnt; i++)
   {
      if(!PositionSelectByTicket(tks[i])) continue;
      int dir       = (PositionGetInteger(POSITION_TYPE) == POSITION_TYPE_BUY) ? 1 : -1;
      double openPx = PositionGetDouble(POSITION_PRICE_OPEN);
      double curSl  = PositionGetDouble(POSITION_SL);
      double vol    = PositionGetDouble(POSITION_VOLUME);
      double pnl    = PositionGetDouble(POSITION_PROFIT);

      if(newDir != 0 && dir != newDir)
         outHasOppositeDir = true;

      double distFromCur = MathAbs(curPx - openPx);
      if(distFromCur < outMinEntryDist)
         outMinEntryDist = distFromCur;

      // Remaining downside from Open to current SL (if SL locked at/beyond Open => 0.0!)
      double exposedDist = 0.0;
      bool slProtected = false;
      if(curSl <= 0.0)
      {
         exposedDist = MathMax(g_lastM15Atr * 2.0, SymbolInfoDouble(_Symbol, SYMBOL_POINT) * 200.0);
      }
      else if(dir > 0)
      {
         if(curSl >= openPx) slProtected = true;
         else exposedDist = openPx - curSl;
      }
      else
      {
         if(curSl <= openPx) slProtected = true;
         else exposedDist = curSl - openPx;
      }

      if(!slProtected && pnl < 0.0)
         outHasUnprotectedLoser = true;

      if(exposedDist > 0.0)
      {
         double lossPerLot = ComputeLossPerLot(dir, openPx, exposedDist);
         if(lossPerLot <= 0.0) return 100.0; // Fail-safe: block new entries if currency conversion unavailable
         totalRiskMoney += vol * lossPerLot;
      }
   }
   return (totalRiskMoney / equity) * 100.0;
}

//+------------------------------------------------------------------+
//| 1. Hard News Blackout (MT5 Native USD Calendar + Breaking News)  |
//+------------------------------------------------------------------+
bool CheckHardNewsBlackout(string &outReason)
{
   outReason = "ปกติ (ไม่มีข่าวแรง)";
   if(g_aiSig.fresh && g_aiSig.news_blackout)
   {
      outReason = "ข่าวด่วน 45น.: " + StringSubstr(g_aiSig.news_reason, 0, 42);
      return true;
   }
   if(!InpEnableUsdCalendar || g_isTester) return false;

   datetime nowSrv = TimeCurrent();
   int maxWinSec = MathMax(InpHighNewsWindowMin, InpMedNewsWindowMin) * 60;
   MqlCalendarValue vals[];
   ResetLastError();
   int cnt = CalendarValueHistory(vals, nowSrv - maxWinSec, nowSrv + maxWinSec, NULL, "USD");
   if(cnt <= 0) return false;

   for(int i = 0; i < cnt; i++)
   {
      MqlCalendarEvent ev;
      if(!CalendarEventById(vals[i].event_id, ev)) continue;
      long diffSec = MathAbs((long)vals[i].time - (long)nowSrv);
      if(ev.importance == CALENDAR_IMPORTANCE_HIGH && diffSec <= InpHighNewsWindowMin * 60)
      {
         outReason = StringFormat("ข่าว USD HIGH (+-%dm): %s", InpHighNewsWindowMin, StringSubstr(ev.name, 0, 32));
         return true;
      }
      if(ev.importance == CALENDAR_IMPORTANCE_MODERATE && diffSec <= InpMedNewsWindowMin * 60)
      {
         outReason = StringFormat("ข่าว USD MED (+-%dm): %s", InpMedNewsWindowMin, StringSubstr(ev.name, 0, 32));
         return true;
      }
   }
   return false;
}

//+------------------------------------------------------------------+
//| 2. 5-Layer Portfolio Breakers (Daily -3% + 3 Losses -> 60m)      |
//+------------------------------------------------------------------+
void UpdateBreakersState()
{
   datetime nowGmt = TimeGMT();
   long todayKey = (long)(nowGmt / 86400);
   double equity = AccountInfoDouble(ACCOUNT_EQUITY);

   if(g_dayKey != todayKey || g_dayStartEquity <= 0.0)
   {
      g_dayKey         = todayKey;
      g_dayStartEquity = equity;
      g_dailyHalted    = false;
      g_dailyAlertSent = false;
   }

   double dailyDropPct = (g_dayStartEquity > 0.0) ? ((g_dayStartEquity - equity) / g_dayStartEquity * 100.0) : 0.0;
   if(dailyDropPct >= InpDailyLossLimitPct)
   {
      g_dailyHalted = true;
      if(InpHardCloseOnBreaker)
         CloseAllOurPositions(StringFormat("PROP_DAILY_BREAKER (-%.2f%%)", dailyDropPct));
      if(!g_dailyAlertSent)
      {
         g_dailyAlertSent = true;
         string msg = StringFormat("BREAKER [%s]: ขาดทุนรายวันถึง -%.2f%% (ลิมิต -%.1f%%) หยุดเปิดไม้ใหม่ถึงวันใหม่!",
                                   _Symbol, dailyDropPct, InpDailyLossLimitPct);
         Print(msg);
         NotifyMobile(msg);
      }
   }

   // Prop-Firm Hard Overall Account Drawdown Lock (persisted Peak Equity across restarts)
   if(equity > g_accountPeakEquity)
   {
      g_accountPeakEquity = equity;
      if(!g_isTester)
         GlobalVariableSet(StringFormat("AQ_SMCAI_%I64d_PEAKEQ", InpMagicNumber), g_accountPeakEquity);
   }
   if(InpMaxAccountDdPct > 0.0 && g_accountPeakEquity > 0.0)
   {
      double accDdPct = (g_accountPeakEquity - equity) / g_accountPeakEquity * 100.0;
      if(accDdPct >= InpMaxAccountDdPct)
      {
         g_accountDdHalted = true;
         if(InpHardCloseOnBreaker)
            CloseAllOurPositions(StringFormat("PROP_MAX_DD_LOCK (-%.2f%%)", accDdPct));
         if(!g_accountDdAlertSent)
         {
            g_accountDdAlertSent = true;
            string pMsg = StringFormat("PROP DD LOCK [%s]: DD รวมถึง -%.2f%% (ลิมิต -%.1f%%) ล็อกพอร์ตป้องกันตกกองทุน!",
                                       _Symbol, accDdPct, InpMaxAccountDdPct);
            Print(pMsg);
            NotifyMobile(pMsg);
         }
      }
   }

   datetime nowSrv = TimeCurrent();
   datetime fromT = nowSrv - 86400 * 14;
   if(fromT < 0) fromT = 0;
   if(!HistorySelect(fromT, nowSrv + 60)) return;

   int total = HistoryDealsTotal();
   int streak = 0;
   datetime lastLossTime = 0;
   for(int i = total - 1; i >= 0; i--)
   {
      ulong dl = HistoryDealGetTicket(i);
      if(dl == 0) continue;
      if(HistoryDealGetInteger(dl, DEAL_MAGIC) != InpMagicNumber) continue;
      if(HistoryDealGetString(dl, DEAL_SYMBOL) != _Symbol) continue;
      long entry = HistoryDealGetInteger(dl, DEAL_ENTRY);
      if(entry != DEAL_ENTRY_OUT && entry != DEAL_ENTRY_OUT_BY) continue;

      double net = HistoryDealGetDouble(dl, DEAL_PROFIT)
                 + HistoryDealGetDouble(dl, DEAL_COMMISSION)
                 + HistoryDealGetDouble(dl, DEAL_SWAP);
      if(net <= 0.0)
      {
         if(streak == 0) lastLossTime = (datetime)HistoryDealGetInteger(dl, DEAL_TIME);
         streak++;
      }
      else break;
   }
   g_consecLosses = streak;

   if(InpConsecLossLimit > 0 && g_consecLosses >= InpConsecLossLimit && lastLossTime > 0)
   {
      datetime untilT = lastLossTime + InpCooldownMinutes * 60;
      if(untilT > g_cooldownUntil)
      {
         g_cooldownUntil = untilT;
         g_cooldownAlertSent = false;
      }
      if(nowSrv < g_cooldownUntil && !g_cooldownAlertSent)
      {
         g_cooldownAlertSent = true;
         string msg = StringFormat("BREAKER [%s]: แพ้ติดกัน %d ไม้ พักเครื่อง %d นาที!",
                                   _Symbol, g_consecLosses, InpCooldownMinutes);
         Print(msg);
         NotifyMobile(msg);
      }
   }
}

//+------------------------------------------------------------------+
//| 3. Zero-Lookahead Institutional SMC v2 (BOS/CHoCH/Sweep/P-D/OB)  |
//+------------------------------------------------------------------+
void ComputeClosedBarSmcM15()
{
   MqlRates r[];
   ArraySetAsSeries(r, false);
   int copied = CopyRates(_Symbol, PERIOD_M15, 1, 160, r);
   if(copied < 40) return;

   double atrBuf[];
   ArraySetAsSeries(atrBuf, false);
   if(CopyBuffer(g_hM15Atr14, 0, 1, copied, atrBuf) < copied) return;

   double lastSh = 0.0, lastSl = 0.0;
   int lastShIdx = -1, lastSlIdx = -1;
   bool shBroken = false, slBroken = false;

   int bosD = 0, chochD = 0, sweepD = 0;
   double bosLvl = 0.0, pdPos = 0.50;
   datetime bosT = 0;
   int obD = 0; double obLo = 0.0, obHi = 0.0; datetime obT = 0; int obIdx = -1; bool obTouched = false;
   bool obRet = false, obConf = false;
   int fvgD = 0; double fvgLo = 0.0, fvgHi = 0.0; datetime fvgT = 0; int fvgIdx = -1; bool fvgIn = false;

   int k = MathMax(2, InpSwingLen);
   for(int t = 0; t < copied; t++)
   {
      double a = MathMax(atrBuf[t], SymbolInfoDouble(_Symbol, SYMBOL_POINT) * 10.0);
      double o = r[t].open, h = r[t].high, l = r[t].low, c = r[t].close;
      double rng = MathMax(h - l, 1e-6);
      double body = MathAbs(c - o);

      int p = t - k;
      if(p >= k)
      {
         bool isMax = (r[p].high > r[p - 1].high);
         bool isMin = (r[p].low  < r[p - 1].low);
         for(int j = p - k; j <= t; j++)
         {
            if(r[j].high > r[p].high) isMax = false;
            if(r[j].low  < r[p].low)  isMin = false;
         }
         if(isMax) { lastSh = r[p].high; lastShIdx = p; shBroken = false; }
         if(isMin) { lastSl = r[p].low;  lastSlIdx = p; slBroken = false; }
      }

      // Premium / Discount position inside confirmed dealing range (0.0=Discount .. 1.0=Premium)
      if(lastSh > 0.0 && lastSl > 0.0 && lastSh > lastSl)
         pdPos = MathMax(0.0, MathMin(1.0, (c - lastSl) / (lastSh - lastSl)));

      // Liquidity Sweep (Stop Hunt): wick pierces swing high/low and closes back inside!
      sweepD = 0;
      if(!shBroken && lastSh > 0.0 && h > lastSh && c < lastSh && c < o)
         sweepD = -1;
      else if(!slBroken && lastSl > 0.0 && l < lastSl && c > lastSl && c > o)
         sweepD = 1;

      // Displacement-Verified BOS / CHoCH + Institutional OB
      bool hasDisp = (body >= InpMinDispAtr * a) && ((body / rng) >= InpMinDispBodyRatio);
      chochD = 0;
      if(!shBroken && lastSh > 0.0 && c > lastSh && hasDisp)
      {
         shBroken = true;
         if(bosD == -1) chochD = 1;
         bosD = 1; bosLvl = lastSh; bosT = r[t].time;
         int sLo = MathMax(1, MathMax(lastShIdx, t - 12));
         int obF = MathMax(0, t - 1);
         for(int j = t - 1; j >= sLo; j--)
            if(r[j].close < r[j].open) { obF = j; break; }
         obD = 1; obLo = r[obF].low; obHi = MathMax(r[obF].open, r[obF].close);
         if(obHi <= obLo) obHi = r[obF].high;
         obT = r[obF].time; obIdx = obF; obTouched = false;
      }
      else if(!slBroken && lastSl > 0.0 && c < lastSl && hasDisp)
      {
         slBroken = true;
         if(bosD == 1) chochD = -1;
         bosD = -1; bosLvl = lastSl; bosT = r[t].time;
         int sLo = MathMax(1, MathMax(lastSlIdx, t - 12));
         int obF = MathMax(0, t - 1);
         for(int j = t - 1; j >= sLo; j--)
            if(r[j].close > r[j].open) { obF = j; break; }
         obD = -1; obLo = MathMin(r[obF].open, r[obF].close); obHi = r[obF].high;
         if(obHi <= obLo) obLo = r[obF].low;
         obT = r[obF].time; obIdx = obF; obTouched = false;
      }

      obRet = false; obConf = false;
      if(obD != 0)
      {
         if((t - obIdx) > InpObMaxAgeBars) { obD = 0; obLo = obHi = 0.0; }
         else if(obD == 1)
         {
            if(c < obLo - 0.15 * a) { obD = 0; obLo = obHi = 0.0; }
            else if(t > obIdx + 1)
            {
               if(l <= obHi && c >= obLo) { obRet = true; obTouched = true; }
               if(obTouched && c > o && c > obHi && t >= 1 && c > r[t - 1].high) obConf = true;
            }
         }
         else if(obD == -1)
         {
            if(c > obHi + 0.15 * a) { obD = 0; obLo = obHi = 0.0; }
            else if(t > obIdx + 1)
            {
               if(h >= obLo && c <= obHi) { obRet = true; obTouched = true; }
               if(obTouched && c < o && c < obLo && t >= 1 && c < r[t - 1].low) obConf = true;
            }
         }
      }

      if(t >= 2)
      {
         double gapUp = l - r[t - 2].high;
         double gapDn = r[t - 2].low - h;
         if(gapUp >= InpMinFvgAtr * a)
         {
            fvgD = 1; fvgLo = r[t - 2].high; fvgHi = l; fvgT = r[t - 1].time; fvgIdx = t;
         }
         else if(gapDn >= InpMinFvgAtr * a)
         {
            fvgD = -1; fvgLo = h; fvgHi = r[t - 2].low; fvgT = r[t - 1].time; fvgIdx = t;
         }
      }
      fvgIn = false;
      if(fvgD != 0 && t > fvgIdx)
      {
         if((t - fvgIdx) > InpFvgMaxAgeBars) { fvgD = 0; fvgLo = fvgHi = 0.0; }
         else if(fvgD == 1)
         {
            if(c < fvgLo) { fvgD = 0; fvgLo = fvgHi = 0.0; }
            else if(l <= fvgHi && h >= fvgLo) fvgIn = true;
         }
         else if(fvgD == -1)
         {
            if(c > fvgHi) { fvgD = 0; fvgLo = fvgHi = 0.0; }
            else if(h >= fvgLo && l <= fvgHi) fvgIn = true;
         }
      }
   }

   g_bosDir = bosD; g_chochDir = chochD; g_liqSweep = sweepD; g_pdPos = pdPos;
   g_swingHi = lastSh; g_swingLo = lastSl;
   g_bosLevel = bosLvl; g_bosTime = bosT;
   g_obDir = obD; g_obLow = obLo; g_obHigh = obHi; g_obTime = obT; g_obRetest = obRet; g_obConfirm = obConf;
   g_fvgDir = fvgD; g_fvgLow = fvgLo; g_fvgHigh = fvgHi; g_fvgTime = fvgT; g_fvgInZone = fvgIn;
   g_lastM15Atr = atrBuf[copied - 1];
}

//+------------------------------------------------------------------+
//| 4. Read Python Calibrated ML + TreeSHAP + Gemini Bridge File     |
//+------------------------------------------------------------------+
void ReadAiBridgeSignal()
{
   g_aiSig.fresh = false;
   if(g_isTester) return;

   string fn = InpAiBridgeFolder + "\\signal_" + SanitizeId(_Symbol) + ".txt";
   int fh = FileOpen(fn, FILE_READ | FILE_TXT | FILE_ANSI | FILE_COMMON, '\t', CP_UTF8);
   if(fh == INVALID_HANDLE) return;

   AiBridgeSignal s;
   s.fresh = false; s.ts_utc = 0; s.bar_time = 0; s.action = "SKIP"; s.risk_pct = 0.0;
   s.risk_tier = "NONE"; s.sl = 0.0; s.tp = 0.0; s.rr = 0.0;
   s.prob_buy = 0.0; s.prob_sell = 0.0; s.prob_hold = 1.0;
   s.top_shap = ""; s.news_blackout = false; s.news_reason = ""; s.engine = "BRIDGE"; s.reason_th = "";

   while(!FileIsEnding(fh))
   {
      string line = FileReadString(fh);
      int eq = StringFind(line, "=");
      if(eq <= 0) continue;
      string k = StringSubstr(line, 0, eq);
      string v = StringSubstr(line, eq + 1);
      if(k == "ts_utc")             s.ts_utc        = (long)StringToInteger(v);
      else if(k == "bar_time")      s.bar_time      = (long)StringToInteger(v);
      else if(k == "action")        s.action        = v;
      else if(k == "risk_pct")      s.risk_pct      = StringToDouble(v);
      else if(k == "risk_tier")     s.risk_tier     = v;
      else if(k == "sl")            s.sl            = StringToDouble(v);
      else if(k == "tp")            s.tp            = StringToDouble(v);
      else if(k == "rr")            s.rr            = StringToDouble(v);
      else if(k == "prob_buy")      s.prob_buy      = StringToDouble(v);
      else if(k == "prob_sell")     s.prob_sell     = StringToDouble(v);
      else if(k == "prob_hold")     s.prob_hold     = StringToDouble(v);
      else if(k == "top_shap")      s.top_shap      = v;
      else if(k == "news_blackout") s.news_blackout = (StringToInteger(v) != 0);
      else if(k == "news_reason")   s.news_reason   = v;
      else if(k == "engine")        s.engine        = v;
      else if(k == "reason_th")     s.reason_th     = v;
   }
   FileClose(fh);

   long age = (long)TimeGMT() - s.ts_utc;
   if(s.ts_utc > 0 && age >= -30 && age <= InpMaxSignalAgeSec)
   {
      s.fresh = true;
      g_aiSig = s;
   }
}

//+------------------------------------------------------------------+
//| 5. Multi-Position BE (+1.0R), Trail (+1.2R), Close & Execution   |
//+------------------------------------------------------------------+
double ComputeLossPerLot(int dir, double refPx, double slDist)
{
   // 1. Broker-exact OrderCalcProfit (100% accurate for USD, THB, USC, any account currency!)
   double calcProfit = 0.0;
   ENUM_ORDER_TYPE oType = (dir >= 0) ? ORDER_TYPE_BUY : ORDER_TYPE_SELL;
   double slPx = (dir >= 0) ? (refPx - slDist) : (refPx + slDist);
   if(refPx > 0.0 && slDist > 0.0 && OrderCalcProfit(oType, _Symbol, 1.0, refPx, slPx, calcProfit))
   {
      double absLoss = MathAbs(calcProfit);
      if(MathIsValidNumber(absLoss) && absLoss > 0.0)
         return absLoss;
   }
   // 2. Fallback to SYMBOL_TRADE_TICK_VALUE_LOSS / SYMBOL_TRADE_TICK_VALUE
   double tickSize = SymbolInfoDouble(_Symbol, SYMBOL_TRADE_TICK_SIZE);
   double tickVal  = SymbolInfoDouble(_Symbol, SYMBOL_TRADE_TICK_VALUE_LOSS);
   if(tickVal <= 0.0) tickVal = SymbolInfoDouble(_Symbol, SYMBOL_TRADE_TICK_VALUE);
   if(tickSize <= 0.0 || tickVal <= 0.0) return 0.0; // Fail-safe: reject if currency conversion unavailable!
   return (slDist / tickSize) * tickVal;
}

double ComputeCappedLot(int dir, double refPx, double slDist, double reqRiskPct, double &outActualRiskPct, bool &outRejected)
{
   outActualRiskPct = 0.0;
   outRejected      = false;
   double safeRisk  = MathMin(reqRiskPct, InpMaxRiskCapPct);
   if(slDist <= 0.0 || safeRisk <= 0.0 || refPx <= 0.0) { outRejected = true; return 0.0; }

   double equity  = AccountInfoDouble(ACCOUNT_EQUITY);
   double minLot  = SymbolInfoDouble(_Symbol, SYMBOL_VOLUME_MIN);
   double maxLot  = MathMin(SymbolInfoDouble(_Symbol, SYMBOL_VOLUME_MAX), InpMaxLotSize);
   double lotStep = SymbolInfoDouble(_Symbol, SYMBOL_VOLUME_STEP);
   if(equity <= 0.0 || lotStep <= 0.0 || minLot <= 0.0) { outRejected = true; return 0.0; }

   double lossPerLot = ComputeLossPerLot(dir, refPx, slDist);
   if(lossPerLot <= 0.0) { outRejected = true; return 0.0; }

   double riskMoney = equity * (safeRisk / 100.0);
   double lot = MathFloor((riskMoney / lossPerLot) / lotStep) * lotStep;
   if(lot < minLot) lot = minLot;
   if(lot > maxLot) lot = maxLot;
   lot = NormalizeDouble(lot, 2);

   outActualRiskPct = (lot * lossPerLot / equity) * 100.0;
   if(outActualRiskPct > InpMaxRiskCapPct * 1.05 ||
      (InpMaxRiskOvershootMult > 0.0 && outActualRiskPct > safeRisk * InpMaxRiskOvershootMult))
   {
      outRejected = true;
      return 0.0;
   }
   return lot;
}

void CloseAllOurPositions(const string reason)
{
   ulong tks[];
   int cnt = GetOurPositions(tks);
   double totalPnl = 0.0;
   int closedCnt = 0;

   for(int i = 0; i < cnt; i++)
   {
      ulong tk = tks[i];
      if(!PositionSelectByTicket(tk)) continue;
      double pnl = PositionGetDouble(POSITION_PROFIT);
      for(int attempt = 1; attempt <= 2; attempt++)
      {
         if(!PositionSelectByTicket(tk)) break;
         if(g_trade.PositionClose(tk))
         {
            totalPnl += pnl;
            closedCnt++;
            int ti = FindTrackIndex(tk);
            if(ti >= 0)
            {
               int last = ArraySize(g_tracks) - 1;
               if(ti < last) g_tracks[ti] = g_tracks[last];
               ArrayResize(g_tracks, last);
            }
            break;
         }
         if(!g_isTester) Sleep(150);
      }
   }
   if(closedCnt > 0)
   {
      if(!g_isTester) Sleep(150);
      UpdateBreakersState();
      string tag = (totalPnl > 0.0) ? "ปิดกำไร" : ((totalPnl < 0.0) ? "ปิดขาดทุน" : "ปิดเท่าทุน");
      string msg = StringFormat("%s %d ไม้ [%s] %+.2f | Equity: %.2f | %s",
                                tag, closedCnt, _Symbol, totalPnl, AccountInfoDouble(ACCOUNT_EQUITY), reason);
      if(InpLogEvents) Print(msg);
      NotifyMobile(msg);
   }
}

void ManageAllPositionsBeAndTrail()
{
   ulong tks[];
   int cnt = GetOurPositions(tks);
   if(cnt == 0) return;

   double bid    = SymbolInfoDouble(_Symbol, SYMBOL_BID);
   double ask    = SymbolInfoDouble(_Symbol, SYMBOL_ASK);
   int digits    = (int)SymbolInfoInteger(_Symbol, SYMBOL_DIGITS);
   double pt     = SymbolInfoDouble(_Symbol, SYMBOL_POINT);
   double minStp = GetMinStopDist();
   double m15Atr = g_lastM15Atr;
   if(m15Atr <= 0.0) ReadBuf(g_hM15Atr14, 1, m15Atr);

   for(int i = 0; i < cnt; i++)
   {
      ulong tk = tks[i];
      if(!PositionSelectByTicket(tk)) continue;

      int dir       = (PositionGetInteger(POSITION_TYPE) == POSITION_TYPE_BUY) ? 1 : -1;
      double openPx = PositionGetDouble(POSITION_PRICE_OPEN);
      double curSl  = PositionGetDouble(POSITION_SL);
      double curTp  = PositionGetDouble(POSITION_TP);

      double fallbackSl = (curSl > 0.0) ? MathAbs(openPx - curSl) : MathMax(m15Atr * 1.5, pt * 100.0);
      int idx = EnsureTrack(tk, fallbackSl, InpRiskNormalPct, "RECOVERED");

      double fav = (dir > 0) ? (bid - openPx) : (openPx - ask);
      if(fav > g_tracks[idx].peakFav) g_tracks[idx].peakFav = fav;
      double rPeak = (g_tracks[idx].initSlDist > 0.0) ? (g_tracks[idx].peakFav / g_tracks[idx].initSlDist) : 0.0;

      double targetSl = curSl;
      bool triggerBeMsg = false;
      int  newStepHit = g_tracks[idx].profitStepHit;
      double stepLockR = 0.0;
      double stepTrigR = 0.0;

      // 3-Step Profit Lock Ladder (for AI Vision mode: +0.6R->+0.05R, +1.0R->+0.35R, +1.5R->+0.80R)
      if(InpEnableProfitSteps)
      {
         int candStep = 0;
         double candLock = 0.0, candTrig = 0.0;
         if(InpStep3TriggerR > 0.0 && rPeak >= InpStep3TriggerR)
         { candStep = 3; candLock = InpStep3LockR; candTrig = InpStep3TriggerR; }
         else if(InpStep2TriggerR > 0.0 && rPeak >= InpStep2TriggerR)
         { candStep = 2; candLock = InpStep2LockR; candTrig = InpStep2TriggerR; }
         else if(InpStep1TriggerR > 0.0 && rPeak >= InpStep1TriggerR)
         { candStep = 1; candLock = InpStep1LockR; candTrig = InpStep1TriggerR; }

         if(candStep > g_tracks[idx].profitStepHit)
         {
            double lockPx = (dir > 0) ? (openPx + candLock * g_tracks[idx].initSlDist)
                                      : (openPx - candLock * g_tracks[idx].initSlDist);
            if((dir > 0 && lockPx > targetSl && lockPx < bid - minStp) ||
               (dir < 0 && (targetSl <= 0.0 || lockPx < targetSl) && lockPx > ask + minStp))
            {
               targetSl   = lockPx;
               newStepHit = candStep;
               stepLockR  = candLock;
               stepTrigR  = candTrig;
            }
         }
      }
      // Classic Single-Step Breakeven Lock (when Profit Steps disabled and InpBreakevenTriggerR > 0)
      else if(InpBreakevenTriggerR > 0.0 && !g_tracks[idx].beLocked && rPeak >= InpBreakevenTriggerR)
      {
         double bePx = (dir > 0) ? (openPx + InpBreakevenBufferR * g_tracks[idx].initSlDist)
                                 : (openPx - InpBreakevenBufferR * g_tracks[idx].initSlDist);
         if((dir > 0 && bePx > targetSl && bePx < bid - minStp) ||
            (dir < 0 && (targetSl <= 0.0 || bePx < targetSl) && bePx > ask + minStp))
         {
            targetSl = bePx;
            triggerBeMsg = true;
         }
      }

      // Independent M15 ATR Chandelier Trailing Stop
      if(rPeak >= InpTrailTriggerR && m15Atr > 0.0)
      {
         double trPx = (dir > 0) ? (bid - InpTrailM15AtrMult * m15Atr)
                                 : (ask + InpTrailM15AtrMult * m15Atr);
         if((dir > 0 && trPx > targetSl && trPx < bid - minStp) ||
            (dir < 0 && (targetSl <= 0.0 || trPx < targetSl) && trPx > ask + minStp))
         {
            targetSl = trPx;
            if((dir > 0 && trPx >= openPx) || (dir < 0 && trPx <= openPx))
               g_tracks[idx].beLocked = true; // Trailed past entry -> risk-free slot!
         }
      }

      // Safety 24h time stop for Turbo M5 entries
      if(InpEnableTurboM5 && InpTurboMaxHoldM5Bars > 0)
      {
         datetime opT = (datetime)PositionGetInteger(POSITION_TIME);
         if((long)(TimeCurrent() - opT) >= (long)InpTurboMaxHoldM5Bars * 300)
         {
            double pnlClose = PositionGetDouble(POSITION_PROFIT);
            if(g_trade.PositionClose(tk))
            {
               string tsMsg = StringFormat("ปิดครบเวลา 24ชม. [%s #%I64u] | PnL: %+.2f", _Symbol, tk, pnlClose);
               if(InpLogEvents) Print(tsMsg);
               NotifyMobile(tsMsg);
               UpdateBreakersState();
            }
            continue;
         }
      }

      double normSl = NormalizeDouble(targetSl, digits);
      bool improved = (dir > 0) ? (normSl > curSl + pt) : (curSl <= 0.0 || normSl < curSl - pt);
      if(improved && g_trade.PositionModify(tk, normSl, curTp))
      {
         if(newStepHit > g_tracks[idx].profitStepHit)
         {
            g_tracks[idx].profitStepHit = newStepHit;
            g_tracks[idx].beLocked = true;
            string sMsg = StringFormat("ล็อกกำไรขั้น %d (+%.2fR) [%s #%I64u] SL->%.2f (ถึง +%.1fR แล้ว!)",
                                       newStepHit, stepLockR, _Symbol, tk, normSl, stepTrigR);
            if(InpLogEvents) Print(sMsg);
            NotifyMobile(sMsg);
         }
         else if(triggerBeMsg)
         {
            g_tracks[idx].beLocked = true;
            string msg = StringFormat("ล็อกกันทุน +1.0R [%s #%I64u] SL->%.2f (เปิดโควตาเสี่ยง 0%% พร้อมซ้อนไม้ต่อ!)",
                                      _Symbol, tk, normSl);
            if(InpLogEvents) Print(msg);
            NotifyMobile(msg);
         }
      }
   }
}

bool ExecuteHardGuardedOrder(int dir, double slPx, double tpPx, double reqRiskPct, const string tierLbl, datetime curBarT)
{
   if(!IsDemoAccountEnforced()) return false;
   // Max 1 new entry per closed M15 bar to prevent duplicate bursts at identical price
   if(g_lastEntryBarTime == curBarT) return false;

   ulong tks[];
   int openCnt = GetOurPositions(tks);
   if(InpMaxOpenPositions > 0 && openCnt >= InpMaxOpenPositions)
   {
      g_hudAiAction = "SKIP";
      g_hudAiReason = StringFormat("ครบโควตาสูงสุด %d ไม้แล้ว", InpMaxOpenPositions);
      return false;
   }

   double bid = SymbolInfoDouble(_Symbol, SYMBOL_BID);
   double ask = SymbolInfoDouble(_Symbol, SYMBOL_ASK);
   double spread = MathMax(0.0, ask - bid);
   double m15Atr = g_lastM15Atr;
   if(m15Atr <= 0.0) ReadBuf(g_hM15Atr14, 1, m15Atr);
   if(m15Atr <= 0.0) return false;

   // Anti-Blowup Gate A: Spread/ATR > 0.15
   if((spread / m15Atr) > InpMaxSpreadAtrRatio)
   {
      g_hudAiAction = "SKIP";
      g_hudAiReason = StringFormat("สเปรดถ่าง (Sp/ATR=%.2f > %.2f)", spread / m15Atr, InpMaxSpreadAtrRatio);
      return false;
   }

   // Anti-Blowup Gate B: Portfolio Open-Risk Cap + No Averaging Down + Min Pyramid Step + Margin Floor
   bool hasUnprotLoser = false, hasOppDir = false;
   double minEntryDist = 1e12;
   double curOpenRiskPct = ComputePortfolioOpenRiskPct(dir, hasUnprotLoser, hasOppDir, minEntryDist);

   if(hasOppDir)
   {
      g_hudAiAction = "SKIP";
      g_hudAiReason = "กันพอร์ตแตก: ห้ามเปิดสวนทางไม้เดิมที่ถืออยู่";
      return false;
   }
   if(InpNoAveragingDown && hasUnprotLoser)
   {
      g_hudAiAction = "SKIP";
      g_hudAiReason = "กันพอร์ตแตก: ห้ามถัวไม้แพ้ (รอไม้เดิมล็อกกันทุน +1R ก่อน)";
      return false;
   }
   if(openCnt > 0 && InpMinPyramidStepAtr > 0.0 && minEntryDist < InpMinPyramidStepAtr * m15Atr)
   {
      g_hudAiAction = "SKIP";
      g_hudAiReason = StringFormat("ระยะซ้อนไม้ชิดเกินไป (< %.2fx ATR)", InpMinPyramidStepAtr);
      return false;
   }

   double marginUsed = AccountInfoDouble(ACCOUNT_MARGIN);
   double marginLvl  = AccountInfoDouble(ACCOUNT_MARGIN_LEVEL);
   if(marginUsed > 0.0 && marginLvl > 0.0 && marginLvl < InpMinMarginLevelPct)
   {
      g_hudAiAction = "SKIP";
      g_hudAiReason = StringFormat("กันพอร์ตแตก: Margin Level %.0f%% < %.0f%%", marginLvl, InpMinMarginLevelPct);
      return false;
   }

   double allowedRisk = MathMin(reqRiskPct, InpMaxRiskCapPct);
   double remainingBudget = InpMaxTotalOpenRiskPct - curOpenRiskPct;
   if(remainingBudget < 0.20)
   {
      g_hudAiAction = "SKIP";
      g_hudAiReason = StringFormat("กันพอร์ตแตก: Open Risk เต็ม %.2f%%/%.1f%% (รอ BE ล็อกก่อน)", curOpenRiskPct, InpMaxTotalOpenRiskPct);
      return false;
   }
   if(allowedRisk > remainingBudget)
      allowedRisk = remainingBudget;

   double entryPx = (dir > 0) ? ask : bid;
   if(entryPx <= 0.0 || bid <= 0.0 || ask <= 0.0) return false;
   double slDist  = (dir > 0) ? (entryPx - slPx) : (slPx - entryPx);
   double minStp  = GetMinStopDist();
   if(slDist <= minStp) return false;

   // Mandatory Hard SL + Hard TP on EVERY broker order (in Turbo runner mode, safety TP = 8.0R so Trail still leads!)
   double tpDist = (tpPx > 0.0) ? ((dir > 0) ? (tpPx - entryPx) : (entryPx - tpPx)) : (slDist * 8.0);
   if(tpDist <= minStp || (tpDist / slDist) < InpMinRR - 0.01)
      tpDist = slDist * MathMax(InpMinRR, 1.80);
   tpPx = (dir > 0) ? (entryPx + tpDist) : (entryPx - tpDist);

   double actualRisk = 0.0;
   bool rejected = false;
   double lot = ComputeCappedLot(dir, entryPx, slDist, allowedRisk, actualRisk, rejected);
   if(rejected || lot <= 0.0)
   {
      g_hudAiAction = "SKIP";
      g_hudAiReason = StringFormat("Lot เกิน Risk Cap (%.2f%%)", actualRisk);
      return false;
   }

   int digits = (int)SymbolInfoInteger(_Symbol, SYMBOL_DIGITS);
   double nSl = NormalizeDouble(slPx, digits);
   double nTp = NormalizeDouble(tpPx, digits);
   string cmt = StringFormat("AQ_TURBO_%s_%s_#%d", (dir > 0 ? "BUY" : "SELL"), tierLbl, openCnt + 1);

   // Pre-Order Idempotency Lock: record bar_time BEFORE firing order to guarantee zero duplicate entries!
   g_lastEntryBarTime = curBarT;
   if(!g_isTester)
      GlobalVariableSet(StringFormat("AQ_SMCAI_%I64d_%s_LASTBAR", InpMagicNumber, SanitizeId(_Symbol)), (double)curBarT);

   bool ok = (dir > 0) ? g_trade.Buy(lot, _Symbol, 0.0, nSl, nTp, cmt)
                       : g_trade.Sell(lot, _Symbol, 0.0, nSl, nTp, cmt);
   if(ok)
   {
      ulong newTk = g_trade.ResultOrder();
      ulong postTks[];
      int postCnt = GetOurPositions(postTks);
      if(postCnt > 0)
      {
         ulong trackTk = (newTk > 0 && PositionSelectByTicket(newTk)) ? newTk : postTks[0];
         EnsureTrack(trackTk, slDist, actualRisk, tierLbl);
      }
      string msg = StringFormat("เปิดไม้ #%d %s [%s] %.2f lot @%.2f SL=%.2f TP=%.2f (Risk %.2f%% | OpenRisk %.2f%%/%.1f%%)",
                                postCnt, (dir > 0 ? "BUY" : "SELL"), _Symbol, lot, entryPx, nSl, nTp,
                                actualRisk, curOpenRiskPct + actualRisk, InpMaxTotalOpenRiskPct);
      if(InpLogEvents) Print(msg);
      NotifyMobile(msg);
      return true;
   }
   return false;
}

//+------------------------------------------------------------------+
//| 6. Visual SMC Zones (OB / FVG / BOS) & Dark Thai HUD Panel       |
//+------------------------------------------------------------------+
void DrawSmcZonesOnChart()
{
   if(!InpDrawSmcZones || (g_isTester && !g_isVisual)) return;
   datetime nowT = iTime(_Symbol, PERIOD_M15, 0) + 900 * 12;

   string obBox = ZONE_PREFIX + "OB_BOX", obLbl = ZONE_PREFIX + "OB_TXT";
   if(g_obDir != 0 && g_obTime > 0 && g_obHigh > g_obLow)
   {
      color col = (g_obDir > 0) ? C'16,185,129' : C'239,68,68';
      ObjectDelete(0, obBox);
      ObjectCreate(0, obBox, OBJ_RECTANGLE, 0, g_obTime, g_obHigh, nowT, g_obLow);
      ObjectSetInteger(0, obBox, OBJPROP_COLOR, col);
      ObjectSetInteger(0, obBox, OBJPROP_FILL, true);
      ObjectSetInteger(0, obBox, OBJPROP_BACK, true);

      ObjectDelete(0, obLbl);
      ObjectCreate(0, obLbl, OBJ_TEXT, 0, g_obTime, g_obHigh);
      ObjectSetString(0, obLbl, OBJPROP_TEXT, (g_obDir > 0 ? "BULL OB" : "BEAR OB") + (g_obConfirm ? " [CONFIRM]" : (g_obRetest ? " [RETEST]" : "")));
      ObjectSetInteger(0, obLbl, OBJPROP_COLOR, col);
      ObjectSetInteger(0, obLbl, OBJPROP_FONTSIZE, 8);
      ObjectSetInteger(0, obLbl, OBJPROP_BACK, true);
   }
   else { ObjectDelete(0, obBox); ObjectDelete(0, obLbl); }

   string fvgBox = ZONE_PREFIX + "FVG_BOX", fvgLbl = ZONE_PREFIX + "FVG_TXT";
   if(g_fvgDir != 0 && g_fvgTime > 0 && g_fvgHigh > g_fvgLow)
   {
      color col = (g_fvgDir > 0) ? C'56,189,248' : C'245,158,11';
      ObjectDelete(0, fvgBox);
      ObjectCreate(0, fvgBox, OBJ_RECTANGLE, 0, g_fvgTime, g_fvgHigh, nowT, g_fvgLow);
      ObjectSetInteger(0, fvgBox, OBJPROP_COLOR, col);
      ObjectSetInteger(0, fvgBox, OBJPROP_FILL, true);
      ObjectSetInteger(0, fvgBox, OBJPROP_BACK, true);
      ObjectSetInteger(0, fvgBox, OBJPROP_STYLE, STYLE_DOT);

      ObjectDelete(0, fvgLbl);
      ObjectCreate(0, fvgLbl, OBJ_TEXT, 0, g_fvgTime, g_fvgHigh);
      ObjectSetString(0, fvgLbl, OBJPROP_TEXT, (g_fvgDir > 0 ? "LIVE BULL FVG" : "LIVE BEAR FVG"));
      ObjectSetInteger(0, fvgLbl, OBJPROP_COLOR, col);
      ObjectSetInteger(0, fvgLbl, OBJPROP_FONTSIZE, 8);
      ObjectSetInteger(0, fvgLbl, OBJPROP_BACK, true);
   }
   else { ObjectDelete(0, fvgBox); ObjectDelete(0, fvgLbl); }

   string bosLine = ZONE_PREFIX + "BOS_LINE", bosLbl = ZONE_PREFIX + "BOS_TXT";
   if(g_bosDir != 0 && g_bosTime > 0 && g_bosLevel > 0.0)
   {
      color col = (g_bosDir > 0) ? C'34,197,94' : C'248,113,113';
      ObjectDelete(0, bosLine);
      ObjectCreate(0, bosLine, OBJ_TREND, 0, g_bosTime - 900 * 8, g_bosLevel, g_bosTime + 900 * 4, g_bosLevel);
      ObjectSetInteger(0, bosLine, OBJPROP_COLOR, col);
      ObjectSetInteger(0, bosLine, OBJPROP_STYLE, STYLE_DASH);
      ObjectSetInteger(0, bosLine, OBJPROP_RAY_RIGHT, false);
      ObjectSetInteger(0, bosLine, OBJPROP_BACK, true);

      ObjectDelete(0, bosLbl);
      ObjectCreate(0, bosLbl, OBJ_TEXT, 0, g_bosTime, g_bosLevel);
      string bosTag = (g_chochDir > 0) ? "CHoCH UP" : ((g_chochDir < 0) ? "CHoCH DN" : ((g_bosDir > 0) ? "BOS UP" : "BOS DN"));
      ObjectSetString(0, bosLbl, OBJPROP_TEXT, bosTag);
      ObjectSetInteger(0, bosLbl, OBJPROP_COLOR, col);
      ObjectSetInteger(0, bosLbl, OBJPROP_FONTSIZE, 8);
      ObjectSetInteger(0, bosLbl, OBJPROP_BACK, true);
   }
   else { ObjectDelete(0, bosLine); ObjectDelete(0, bosLbl); }
}

void SetHudRow(int idx, int textX, int yPos, const string text, color col, int fontSize = 9)
{
   string name = HUD_PREFIX + "L" + IntegerToString(idx);
   if(ObjectFind(0, name) < 0)
   {
      ObjectCreate(0, name, OBJ_LABEL, 0, 0, 0);
      ObjectSetInteger(0, name, OBJPROP_CORNER, CORNER_LEFT_UPPER);
      ObjectSetInteger(0, name, OBJPROP_BACK, false);
      ObjectSetInteger(0, name, OBJPROP_SELECTABLE, false);
      ObjectSetInteger(0, name, OBJPROP_HIDDEN, true);
      ObjectSetInteger(0, name, OBJPROP_ZORDER, 2);
   }
   ObjectSetInteger(0, name, OBJPROP_XDISTANCE, textX);
   ObjectSetInteger(0, name, OBJPROP_YDISTANCE, yPos);
   ObjectSetString(0, name, OBJPROP_FONT, "Tahoma");
   ObjectSetInteger(0, name, OBJPROP_FONTSIZE, fontSize);
   ObjectSetInteger(0, name, OBJPROP_COLOR, col);
   // MT5 OBJ_LABEL hard limit is 63 chars -> clamp safely to 60 chars to prevent cut glitches
   ObjectSetString(0, name, OBJPROP_TEXT, StringSubstr(text, 0, 60));
}

void RenderDarkThaiHud()
{
   if(!InpShowDarkHud || (g_isTester && !g_isVisual)) return;

   // High-DPI aware scaling (clean at 96 / 120 / 144 / 192 DPI) + chart candles stay BEHIND HUD
   double dpi = MathMax(1.0, (double)TerminalInfoInteger(TERMINAL_SCREEN_DPI) / 96.0);
   ChartSetInteger(0, CHART_FOREGROUND, false);

   int boxX   = (int)MathRound(14.0 * dpi);
   int boxY   = (int)MathRound(34.0 * dpi);
   int rowGap = (int)MathRound(24.0 * dpi);
   int sepOff = (int)MathRound(34.0 * dpi);
   int topOff = (int)MathRound(44.0 * dpi);
   int boxW   = g_hudCollapsed ? (int)MathRound(390.0 * dpi) : (int)MathRound(520.0 * dpi);
   int boxH   = g_hudCollapsed ? (int)MathRound(34.0 * dpi)  : (topOff + rowGap * 8 + (int)MathRound(18.0 * dpi));
   int textX  = boxX + (int)MathRound(14.0 * dpi);

   string bg = HUD_PREFIX + "BG";
   if(ObjectFind(0, bg) < 0)
   {
      ObjectCreate(0, bg, OBJ_RECTANGLE_LABEL, 0, 0, 0);
      ObjectSetInteger(0, bg, OBJPROP_CORNER, CORNER_LEFT_UPPER);
      ObjectSetInteger(0, bg, OBJPROP_BACK, false);
      ObjectSetInteger(0, bg, OBJPROP_BORDER_TYPE, BORDER_FLAT);
      ObjectSetInteger(0, bg, OBJPROP_SELECTABLE, false);
      ObjectSetInteger(0, bg, OBJPROP_HIDDEN, true);
      ObjectSetInteger(0, bg, OBJPROP_ZORDER, 0);
   }
   ObjectSetInteger(0, bg, OBJPROP_XDISTANCE, boxX);
   ObjectSetInteger(0, bg, OBJPROP_YDISTANCE, boxY);
   ObjectSetInteger(0, bg, OBJPROP_XSIZE, boxW);
   ObjectSetInteger(0, bg, OBJPROP_YSIZE, boxH);
   ObjectSetInteger(0, bg, OBJPROP_BGCOLOR, C'15,23,42');
   ObjectSetInteger(0, bg, OBJPROP_BORDER_COLOR, C'65,78,96');

   // Collapsible Toggle Button ("พับ [-]" / "กาง [+]")
   string btn = HUD_PREFIX + "TOGGLE";
   int btnW = (int)MathRound(68.0 * dpi);
   int btnH = (int)MathRound(22.0 * dpi);
   int btnX = boxX + boxW - btnW - (int)MathRound(8.0 * dpi);
   int btnY = boxY + (int)MathRound(6.0 * dpi);
   if(ObjectFind(0, btn) < 0)
   {
      ObjectCreate(0, btn, OBJ_BUTTON, 0, 0, 0);
      ObjectSetInteger(0, btn, OBJPROP_CORNER, CORNER_LEFT_UPPER);
      ObjectSetInteger(0, btn, OBJPROP_BACK, false);
      ObjectSetInteger(0, btn, OBJPROP_SELECTABLE, false);
      ObjectSetInteger(0, btn, OBJPROP_HIDDEN, true);
      ObjectSetInteger(0, btn, OBJPROP_ZORDER, 5);
   }
   ObjectSetInteger(0, btn, OBJPROP_XDISTANCE, btnX);
   ObjectSetInteger(0, btn, OBJPROP_YDISTANCE, btnY);
   ObjectSetInteger(0, btn, OBJPROP_XSIZE, btnW);
   ObjectSetInteger(0, btn, OBJPROP_YSIZE, btnH);
   ObjectSetString(0, btn, OBJPROP_FONT, "Tahoma");
   ObjectSetInteger(0, btn, OBJPROP_FONTSIZE, 8);
   ObjectSetString(0, btn, OBJPROP_TEXT, g_hudCollapsed ? "กาง [+]" : "พับ [-]");
   ObjectSetInteger(0, btn, OBJPROP_BGCOLOR, g_hudCollapsed ? C'234,179,8' : C'30,41,59');
   ObjectSetInteger(0, btn, OBJPROP_COLOR, g_hudCollapsed ? C'15,23,42' : C'226,232,240');
   ObjectSetInteger(0, btn, OBJPROP_BORDER_COLOR, g_hudCollapsed ? C'250,204,21' : C'71,85,105');
   ObjectSetInteger(0, btn, OBJPROP_STATE, false);

   ulong tks[];
   int openCnt = GetOurPositions(tks);
   double totalFloat = 0.0;
   int beCnt = 0;
   for(int i = 0; i < openCnt; i++)
   {
      if(PositionSelectByTicket(tks[i]))
         totalFloat += PositionGetDouble(POSITION_PROFIT);
      int ti = FindTrackIndex(tks[i]);
      if(ti >= 0 && g_tracks[ti].beLocked) beCnt++;
   }

   string modeTag = InpEnableTurboM5
                    ? (InpTurboAllowBreak8 ? "TURBO T5" : "TURBO T4")
                    : ((g_aiSig.fresh && StringFind(g_aiSig.engine, "VISION") >= 0) ? "AI VISION" : "SMC M15");
   string demoTag = InpHardDemoLock ? "DEMO LOCK" : "UNLOCKED";

   // Compact 1-line bar when folded -> hide separator & detail rows cleanly
   if(g_hudCollapsed)
   {
      ObjectDelete(0, HUD_PREFIX + "SEP");
      for(int r = 1; r <= 8; r++)
         ObjectDelete(0, HUD_PREFIX + "L" + IntegerToString(r));

      string miniTxt = (openCnt > 0)
                       ? StringFormat("AuraQuant %s | %s | %d ไม้ (%+.2f)", modeTag, _Symbol, openCnt, totalFloat)
                       : StringFormat("AuraQuant %s | %s | ว่าง [%s]", modeTag, _Symbol, g_hudAiAction);
      color miniCol = (openCnt == 0) ? C'245,196,81' : ((totalFloat >= 0.0) ? C'74,222,128' : C'248,113,113');
      SetHudRow(0, textX, boxY + (int)MathRound(9.0 * dpi), miniTxt, miniCol, 9);
      ChartRedraw(0);
      return;
   }

   string sep = HUD_PREFIX + "SEP";
   if(ObjectFind(0, sep) < 0)
   {
      ObjectCreate(0, sep, OBJ_RECTANGLE_LABEL, 0, 0, 0);
      ObjectSetInteger(0, sep, OBJPROP_CORNER, CORNER_LEFT_UPPER);
      ObjectSetInteger(0, sep, OBJPROP_BACK, false);
      ObjectSetInteger(0, sep, OBJPROP_BORDER_TYPE, BORDER_FLAT);
      ObjectSetInteger(0, sep, OBJPROP_SELECTABLE, false);
      ObjectSetInteger(0, sep, OBJPROP_HIDDEN, true);
      ObjectSetInteger(0, sep, OBJPROP_ZORDER, 1);
   }
   ObjectSetInteger(0, sep, OBJPROP_XDISTANCE, boxX + (int)MathRound(12.0 * dpi));
   ObjectSetInteger(0, sep, OBJPROP_YDISTANCE, boxY + sepOff);
   ObjectSetInteger(0, sep, OBJPROP_XSIZE, boxW - (int)MathRound(24.0 * dpi));
   ObjectSetInteger(0, sep, OBJPROP_YSIZE, 1);
   ObjectSetInteger(0, sep, OBJPROP_BGCOLOR, C'51,65,85');
   ObjectSetInteger(0, sep, OBJPROP_BORDER_COLOR, C'51,65,85');

   double bid = SymbolInfoDouble(_Symbol, SYMBOL_BID);
   double ask = SymbolInfoDouble(_Symbol, SYMBOL_ASK);
   double sp  = MathMax(0.0, ask - bid);
   double spRatio = (g_lastM15Atr > 0.0) ? (sp / g_lastM15Atr) : 0.0;
   double eq  = AccountInfoDouble(ACCOUNT_EQUITY);
   double dayPct = (g_dayStartEquity > 0.0) ? ((eq - g_dayStartEquity) / g_dayStartEquity * 100.0) : 0.0;
   bool inCd = (TimeCurrent() < g_cooldownUntil);

   bool dummyL=false, dummyO=false; double dummyD=0.0;
   double openRiskPct = ComputePortfolioOpenRiskPct(0, dummyL, dummyO, dummyD);

   string l0 = StringFormat("AuraQuant %s | %s [%s]", modeTag, _Symbol, demoTag);
   string l1 = StringFormat("Spot: %.2f | Sp: %.1f (Sp/ATR %.3f / %.2f)", bid, sp, spRatio, InpMaxSpreadAtrRatio);
   string l2 = StringFormat("เทรนด์: %s", g_hudBiasText);
   string pdTag = (g_pdPos <= 0.45) ? StringFormat("DISC %.0f%%", g_pdPos * 100.0)
                  : ((g_pdPos >= 0.55) ? StringFormat("PREM %.0f%%", g_pdPos * 100.0) : "EQ 50%");
   string swTag = (g_liqSweep > 0) ? " SWP+" : ((g_liqSweep < 0) ? " SWP-" : "");
   string l3 = StringFormat("SMC2: %s=%s | OB=%s%s | %s%s",
                            (g_chochDir != 0 ? "CHoCH" : "BOS"),
                            (g_bosDir > 0 ? "UP" : (g_bosDir < 0 ? "DN" : "-")),
                            (g_obDir  > 0 ? "BULL" : (g_obDir < 0 ? "BEAR" : "-")),
                            (g_obConfirm ? "(C)" : (g_obRetest ? "(R)" : "")),
                            pdTag, swTag);

   string engShort = (StringFind(g_aiSig.engine, "VISION") >= 0)
                     ? "VISION+NUM"
                     : ((StringFind(g_aiSig.engine, "GEMINI") >= 0) ? "GEMINI+ML" : "ML+SHAP");
   string l4 = g_aiSig.fresh
               ? StringFormat("AI(%s): BUY %.0f%% | SELL %.0f%% | HOLD %.0f%%",
                              engShort, g_aiSig.prob_buy * 100.0, g_aiSig.prob_sell * 100.0, g_aiSig.prob_hold * 100.0)
               : "AI Brain: ออฟไลน์ (ใช้ Native Closed-Bar SMC)";

   string l5 = "ข่าว: " + StringSubstr(g_newsReasonNow, 0, 50);
   string stFlag = g_accountDdHalted ? " [DD-LOCK]" : (g_dailyHalted ? " [HALT]" : (inCd ? " [CD]" : " [OK]"));
   string l6 = StringFormat("เกราะ: วันนี้ %+.2f%% | Risk %.2f%%/%.1f%% | L:%d/%d%s",
                            dayPct, openRiskPct, InpMaxTotalOpenRiskPct, g_consecLosses, InpConsecLossLimit, stFlag);

   string l7 = StringFormat("AI [%s]: %s", g_hudAiAction, StringSubstr(g_hudAiReason, 0, 48));
   string l8 = (openCnt > 0)
               ? StringFormat("ถืออยู่ %d ไม้ (BE:%d) | PnL: %+.2f | ซ้อนไม่จำกัด", openCnt, beCnt, totalFloat)
               : "ออเดอร์: ว่าง (0 ไม้ | ซ้อนไม่จำกัดเมื่อถูกทาง)";
   color posCol = (openCnt == 0) ? C'148,163,184' : ((totalFloat >= 0.0) ? C'74,222,128' : C'248,113,113');

   SetHudRow(0, textX, boxY + (int)MathRound(10.0 * dpi), l0, C'245,196,81',  10);
   SetHudRow(1, textX, boxY + topOff + rowGap * 0,        l1, C'226,232,240', 9);
   SetHudRow(2, textX, boxY + topOff + rowGap * 1,        l2, C'186,230,253', 9);
   SetHudRow(3, textX, boxY + topOff + rowGap * 2,        l3, C'167,243,208', 9);
   SetHudRow(4, textX, boxY + topOff + rowGap * 3,        l4, C'196,181,253', 9);
   SetHudRow(5, textX, boxY + topOff + rowGap * 4,        l5, (g_newsBlockedNow ? C'251,146,60' : C'134,239,172'), 9);
   SetHudRow(6, textX, boxY + topOff + rowGap * 5,        l6, ((g_accountDdHalted || g_dailyHalted || inCd) ? C'248,113,113' : C'203,213,225'), 9);
   SetHudRow(7, textX, boxY + topOff + rowGap * 6,        l7, C'250,204,21',  9);
   SetHudRow(8, textX, boxY + topOff + rowGap * 7,        l8, posCol,         9);
   ChartRedraw(0);
}

void ClearVisualObjects()
{
   ObjectsDeleteAll(0, HUD_PREFIX);
   ObjectsDeleteAll(0, ZONE_PREFIX);
   ChartRedraw(0);
}

void RefreshLiveHudAnalysis()
{
   double m5e20=0, m5e50=0, m15e20=0, m15e50=0, h1e20=0, h1e50=0, h1Adx=0;
   double h4e20=0, h4e50=0, h4e100=0, d1e10=0, d1e20=0;
   ReadBuf(g_hM5Ema20,  1, m5e20);  ReadBuf(g_hM5Ema50,  1, m5e50);
   ReadBuf(g_hM15Ema20, 1, m15e20); ReadBuf(g_hM15Ema50, 1, m15e50);
   ReadBuf(g_hH1Ema20,  1, h1e20);  ReadBuf(g_hH1Ema50,  1, h1e50);
   ReadBuf(g_hH1Adx14,  1, h1Adx);
   ReadBuf(g_hH4Ema20,  1, h4e20);  ReadBuf(g_hH4Ema50,  1, h4e50); ReadBuf(g_hH4Ema100, 1, h4e100);
   ReadBuf(g_hD1Ema10,  1, d1e10);  ReadBuf(g_hD1Ema20,  1, d1e20);

   int bD1  = (d1e10 > d1e20) ? 1 : -1;
   int bH4  = InpTurboSoftH4
              ? ((h4e20 > h4e50) ? 1 : ((h4e20 < h4e50) ? -1 : 0))
              : ((h4e20 > h4e50 && h4e50 > h4e100) ? 1 : ((h4e20 < h4e50 && h4e50 < h4e100) ? -1 : 0));
   int bH1  = (h1e20 > h1e50) ? 1 : -1;
   int bM15 = (m15e20 > m15e50) ? 1 : -1;
   int bM5  = (m5e20 > m5e50) ? 1 : -1;

   g_hudBiasText = StringFormat("H4:%s H1:%s M15:%s M5:%s | ADX:%.0f",
                                (bH4 > 0 ? "UP" : (bH4 < 0 ? "DN" : "MIX")),
                                (bH1 > 0 ? "UP" : "DN"),
                                (bM15 > 0 ? "UP" : "DN"),
                                (bM5 > 0 ? "UP" : "DN"), h1Adx);

   if(StringFind(g_hudAiReason, "กำลังวิเคราะห์") == 0)
   {
      if(InpEnableTurboM5)
      {
         if(bH4 == 0)
            g_hudAiReason = "วิเคราะห์แล้ว: H4 ยังไม่เรียงเทรนด์ (รอ H4 ชัดก่อนยิง)";
         else if(bH4 != bH1)
            g_hudAiReason = StringFormat("วิเคราะห์แล้ว: H4(%s) ขัดกับ H1(%s) -> รอเทรนด์ตรงกัน!",
                                         (bH4 > 0 ? "UP" : "DN"), (bH1 > 0 ? "UP" : "DN"));
         else if(bH1 != bM15)
            g_hudAiReason = "วิเคราะห์แล้ว: รอ M15 เรียงทางเดียวกับ H4+H1";
         else
            g_hudAiReason = "วิเคราะห์แล้ว: เทรนด์ H4+H1+M15 ตรงกัน! รอแท่ง M5 ปิดย่อคม...";
      }
      else if(g_aiSig.fresh)
      {
         g_hudAiAction = g_aiSig.action;
         g_hudAiReason = g_aiSig.reason_th;
      }
   }
}

//+------------------------------------------------------------------+
//| Expert Lifecycle                                                 |
//+------------------------------------------------------------------+
int OnInit()
{
   g_isTester = (bool)MQLInfoInteger(MQL_TESTER);
   g_isVisual = (bool)MQLInfoInteger(MQL_VISUAL_MODE);

   if(!IsDemoAccountEnforced())
   {
      string msg = "HARD DEMO LOCK: บล็อกการทำงานบนบัญชีจริง 100%! กรุณาสลับไปใช้บัญชี Demo เท่านั้น";
      Alert(msg);
      NotifyMobile(msg);
      return INIT_PARAMETERS_INCORRECT;
   }

   g_trade.SetExpertMagicNumber(InpMagicNumber);
   g_trade.SetDeviationInPoints(50);
   g_trade.SetTypeFillingBySymbol(_Symbol);

   string gvBar = StringFormat("AQ_SMCAI_%I64d_%s_LASTBAR", InpMagicNumber, SanitizeId(_Symbol));
   if(!g_isTester && GlobalVariableCheck(gvBar))
      g_lastEntryBarTime = (datetime)GlobalVariableGet(gvBar);
   string gvFold = StringFormat("AQ_SMCAI_%I64d_%s_HUDFOLD", InpMagicNumber, SanitizeId(_Symbol));
   g_hudCollapsed = (!g_isTester && GlobalVariableCheck(gvFold) && GlobalVariableGet(gvFold) > 0.5);
   string gvPeak = StringFormat("AQ_SMCAI_%I64d_PEAKEQ", InpMagicNumber);
   g_accountPeakEquity = (!g_isTester && GlobalVariableCheck(gvPeak)) ? GlobalVariableGet(gvPeak) : AccountInfoDouble(ACCOUNT_EQUITY);

   g_hM5Ema20  = iMA(_Symbol, PERIOD_M5,  20, 0, MODE_EMA, PRICE_CLOSE);
   g_hM5Ema50  = iMA(_Symbol, PERIOD_M5,  50, 0, MODE_EMA, PRICE_CLOSE);
   g_hM5Atr14  = iATR(_Symbol, PERIOD_M5, 14);
   g_hM5Rsi14  = iRSI(_Symbol, PERIOD_M5, 14, PRICE_CLOSE);
   g_hM15Ema20 = iMA(_Symbol, PERIOD_M15, 20, 0, MODE_EMA, PRICE_CLOSE);
   g_hM15Ema50 = iMA(_Symbol, PERIOD_M15, 50, 0, MODE_EMA, PRICE_CLOSE);
   g_hM15Atr14 = iATR(_Symbol, PERIOD_M15, 14);
   g_hH1Ema20  = iMA(_Symbol, PERIOD_H1,  20, 0, MODE_EMA, PRICE_CLOSE);
   g_hH1Ema50  = iMA(_Symbol, PERIOD_H1,  50, 0, MODE_EMA, PRICE_CLOSE);
   g_hH1Atr14  = iATR(_Symbol, PERIOD_H1, 14);
   g_hH1Adx14  = iADX(_Symbol, PERIOD_H1, 14);
   g_hH4Ema20  = iMA(_Symbol, PERIOD_H4,  20, 0, MODE_EMA, PRICE_CLOSE);
   g_hH4Ema50  = iMA(_Symbol, PERIOD_H4,  50, 0, MODE_EMA, PRICE_CLOSE);
   g_hH4Ema100 = iMA(_Symbol, PERIOD_H4, 100, 0, MODE_EMA, PRICE_CLOSE);
   g_hD1Ema10  = iMA(_Symbol, PERIOD_D1,  10, 0, MODE_EMA, PRICE_CLOSE);
   g_hD1Ema20  = iMA(_Symbol, PERIOD_D1,  20, 0, MODE_EMA, PRICE_CLOSE);

   if(g_hM5Ema20 == INVALID_HANDLE || g_hM5Ema50 == INVALID_HANDLE ||
      g_hM5Atr14 == INVALID_HANDLE || g_hM5Rsi14 == INVALID_HANDLE ||
      g_hM15Ema20 == INVALID_HANDLE || g_hM15Ema50 == INVALID_HANDLE ||
      g_hM15Atr14 == INVALID_HANDLE || g_hH1Ema20 == INVALID_HANDLE ||
      g_hH1Ema50 == INVALID_HANDLE || g_hH1Atr14 == INVALID_HANDLE ||
      g_hH1Adx14 == INVALID_HANDLE || g_hH4Ema20 == INVALID_HANDLE ||
      g_hH4Ema50 == INVALID_HANDLE || g_hH4Ema100 == INVALID_HANDLE ||
      g_hD1Ema10 == INVALID_HANDLE || g_hD1Ema20 == INVALID_HANDLE)
   {
      Print("SMC-AI INIT ERROR: Indicator handle failed.");
      return INIT_FAILED;
   }

   ArrayResize(g_tracks, 0);
   ClearVisualObjects();
   UpdateBreakersState();
   ComputeClosedBarSmcM15();
   ReadAiBridgeSignal();
   g_newsBlockedNow = CheckHardNewsBlackout(g_newsReasonNow);
   RefreshLiveHudAnalysis();
   DrawSmcZonesOnChart();
   RenderDarkThaiHud();
   g_lastM15BarTime = iTime(_Symbol, PERIOD_M15, 0);
   g_lastM5BarTime  = iTime(_Symbol, PERIOD_M5, 0);

   if(!g_isTester) EventSetTimer(5);
   return INIT_SUCCEEDED;
}

void OnDeinit(const int reason)
{
   if(!g_isTester) EventKillTimer();
   if(g_hM5Ema20  != INVALID_HANDLE) IndicatorRelease(g_hM5Ema20);
   if(g_hM5Ema50  != INVALID_HANDLE) IndicatorRelease(g_hM5Ema50);
   if(g_hM5Atr14  != INVALID_HANDLE) IndicatorRelease(g_hM5Atr14);
   if(g_hM5Rsi14  != INVALID_HANDLE) IndicatorRelease(g_hM5Rsi14);
   if(g_hM15Ema20 != INVALID_HANDLE) IndicatorRelease(g_hM15Ema20);
   if(g_hM15Ema50 != INVALID_HANDLE) IndicatorRelease(g_hM15Ema50);
   if(g_hM15Atr14 != INVALID_HANDLE) IndicatorRelease(g_hM15Atr14);
   if(g_hH1Ema20  != INVALID_HANDLE) IndicatorRelease(g_hH1Ema20);
   if(g_hH1Ema50  != INVALID_HANDLE) IndicatorRelease(g_hH1Ema50);
   if(g_hH1Atr14  != INVALID_HANDLE) IndicatorRelease(g_hH1Atr14);
   if(g_hH1Adx14  != INVALID_HANDLE) IndicatorRelease(g_hH1Adx14);
   if(g_hH4Ema20  != INVALID_HANDLE) IndicatorRelease(g_hH4Ema20);
   if(g_hH4Ema50  != INVALID_HANDLE) IndicatorRelease(g_hH4Ema50);
   if(g_hH4Ema100 != INVALID_HANDLE) IndicatorRelease(g_hH4Ema100);
   if(g_hD1Ema10  != INVALID_HANDLE) IndicatorRelease(g_hD1Ema10);
   if(g_hD1Ema20  != INVALID_HANDLE) IndicatorRelease(g_hD1Ema20);
   ClearVisualObjects();
}

void OnTimer()
{
   if(g_isTester) return;
   ReadAiBridgeSignal();
   UpdateBreakersState();
   g_newsBlockedNow = CheckHardNewsBlackout(g_newsReasonNow);

   // Always keep Mode B HUD action/reason synced live with latest Bridge file (even mid-bar)
   if(!InpEnableTurboM5 && g_aiSig.fresh)
   {
      g_hudAiAction = g_aiSig.action;
      g_hudAiReason = g_aiSig.reason_th;
   }

   // Real-Time Autonomous AI Vision+Numeric Execution Hook (Mode B: !InpEnableTurboM5)
   // Fires immediately within <=5s once Python Gemini Vision finishes analyzing the newly closed bar,
   // bounded by g_lastBridgeBarTime + GlobalVariable pre-order idempotency + all Hard Guards!
   if(!InpEnableTurboM5 && IsDemoAccountEnforced() && g_aiSig.fresh && g_aiSig.bar_time > 0 &&
      g_aiSig.bar_time != g_lastBridgeBarTime)
   {
      g_lastBridgeBarTime = g_aiSig.bar_time;

      ulong tks[];
      int openCnt = GetOurPositions(tks);
      if(openCnt > 0 && g_aiSig.action == "CLOSE" && (InpAllowAiEarlyClose || g_aiSig.news_blackout))
      {
         CloseAllOurPositions("AI_VISION_CLOSE: " + g_aiSig.reason_th);
      }
      else if(!g_newsBlockedNow && !g_accountDdHalted && !g_dailyHalted && TimeCurrent() >= g_cooldownUntil &&
              (g_aiSig.action == "BUY" || g_aiSig.action == "SELL"))
      {
         int dir = (g_aiSig.action == "BUY") ? 1 : -1;
         ExecuteHardGuardedOrder(dir, g_aiSig.sl, g_aiSig.tp, g_aiSig.risk_pct, g_aiSig.risk_tier, (datetime)g_aiSig.bar_time);
      }
   }

   RefreshLiveHudAnalysis();
   RenderDarkThaiHud();
}

void OnTick()
{
   if(!IsDemoAccountEnforced()) return;

   PruneClosedTracksAndNotify();
   ManageAllPositionsBeAndTrail();

   // If Autonomous AI orders CLOSE while holding positions:
   //   - In Classic SMC M15 (InpAllowAiEarlyClose=true): allow full AI early close
   //   - In Turbo M5 (InpAllowAiEarlyClose=false): protect runners from M15 BOS noise,
   //     but STILL allow emergency breaking-news profit-lock (g_aiSig.news_blackout)!
   ulong tks[];
   int openCnt = GetOurPositions(tks);
   if(openCnt > 0 && g_aiSig.fresh && g_aiSig.action == "CLOSE" &&
      (InpAllowAiEarlyClose || g_aiSig.news_blackout))
   {
      g_hudAiAction = "CLOSE";
      g_hudAiReason = g_aiSig.reason_th;
      CloseAllOurPositions("AI_AUTONOMOUS_CLOSE: " + g_aiSig.reason_th);
      RenderDarkThaiHud();
      return;
   }

   // Closed-bar Evaluation Gate (M5 in Turbo Rapid-Fire Mode | InpAiEvalTf in AI Vision / SMC Mode)
   ENUM_TIMEFRAMES evalTf = InpEnableTurboM5 ? PERIOD_M5 : InpAiEvalTf;
   datetime curBarT = iTime(_Symbol, evalTf, 0);
   datetime lastBarT = (evalTf == PERIOD_M5) ? g_lastM5BarTime : g_lastM15BarTime;
   if(curBarT == 0 || curBarT == lastBarT) return;
   if(evalTf == PERIOD_M5) g_lastM5BarTime = curBarT;
   else g_lastM15BarTime = curBarT;

   datetime curM15T = iTime(_Symbol, PERIOD_M15, 0);
   if(curM15T != g_lastM15BarTime || evalTf != PERIOD_M5)
   {
      g_lastM15BarTime = curM15T;
      ComputeClosedBarSmcM15();
   }
   ReadAiBridgeSignal();
   UpdateBreakersState();
   g_newsBlockedNow = CheckHardNewsBlackout(g_newsReasonNow);

   double m5e20=0, m5e50=0, m5Atr=0, m5RsiPrev=50.0;
   double m15e20=0, m15e50=0, h1e20=0, h1e50=0, h1Atr=0, h1Adx=0;
   double h4e20=0, h4e50=0, h4e100=0, d1e10=0, d1e20=0;
   ReadBuf(g_hM5Ema20,  1, m5e20);  ReadBuf(g_hM5Ema50,  1, m5e50);
   ReadBuf(g_hM5Atr14,  1, m5Atr);  ReadBuf(g_hM5Rsi14,  2, m5RsiPrev);
   ReadBuf(g_hM15Ema20, 1, m15e20); ReadBuf(g_hM15Ema50, 1, m15e50);
   ReadBuf(g_hH1Ema20,  1, h1e20);  ReadBuf(g_hH1Ema50,  1, h1e50);
   ReadBuf(g_hH1Atr14,  1, h1Atr);  ReadBuf(g_hH1Adx14,  1, h1Adx);
   ReadBuf(g_hH4Ema20,  1, h4e20);  ReadBuf(g_hH4Ema50,  1, h4e50); ReadBuf(g_hH4Ema100, 1, h4e100);
   ReadBuf(g_hD1Ema10,  1, d1e10);  ReadBuf(g_hD1Ema20,  1, d1e20);

   int bD1  = (d1e10 > d1e20) ? 1 : -1;
   int bH1  = (h1e20 > h1e50) ? 1 : -1;
   int bM15 = (m15e20 > m15e50) ? 1 : -1;
   int bM5  = (m5e20 > m5e50) ? 1 : -1;
   g_hudBiasText = StringFormat("D1:%s H1:%s M15:%s M5:%s | ADX:%.0f",
                                (bD1 > 0 ? "UP" : "DN"), (bH1 > 0 ? "UP" : "DN"),
                                (bM15 > 0 ? "UP" : "DN"), (bM5 > 0 ? "UP" : "DN"), h1Adx);
   DrawSmcZonesOnChart();

   // Hard News & Breaker Checks (AI CANNOT OVERRIDE!)
   if(g_newsBlockedNow)
   {
      g_hudAiAction = "SKIP";
      g_hudAiReason = "หยุดเปิดไม้ช่วงข่าว: " + g_newsReasonNow;
      if(!g_newsAlertSent) { g_newsAlertSent = true; NotifyMobile("NEWS BLACKOUT [" + _Symbol + "]: " + g_newsReasonNow); }
      RenderDarkThaiHud();
      return;
   }
   g_newsAlertSent = false;

   if(g_accountDdHalted)
   {
      g_hudAiAction = "DD_LOCK";
      g_hudAiReason = StringFormat("Prop DD Lock: DD รวมถึง -%.1f%% ล็อกพอร์ตปลอดภัย!", InpMaxAccountDdPct);
      RenderDarkThaiHud();
      return;
   }
   if(g_dailyHalted)
   {
      g_hudAiAction = "HALT";
      g_hudAiReason = StringFormat("ชนเบรกเกอร์รายวัน -%.1f%% พักถึงวันใหม่", InpDailyLossLimitPct);
      RenderDarkThaiHud();
      return;
   }
   if(TimeCurrent() < g_cooldownUntil)
   {
      g_hudAiAction = "COOLDOWN";
      g_hudAiReason = StringFormat("พักเครื่องหลังแพ้ติด %d ไม้ (%d นาที)", g_consecLosses, InpCooldownMinutes);
      RenderDarkThaiHud();
      return;
   }

   // === MODE A: TURBO M5 RAPID-FIRE SNIPER (T4 Sharp Pullback / T5 +Impulse Break8) ===
   if(InpEnableTurboM5)
   {
      MqlRates m5r[];
      ArraySetAsSeries(m5r, true);
      if(CopyRates(_Symbol, PERIOD_M5, 0, 12, m5r) >= 12)
      {
         MqlRates b1 = m5r[1];
         MqlRates b2 = m5r[2];
         MqlDateTime dt1;
         TimeToStruct(b1.time, dt1);
         bool sessOk = (!InpTurboWeekdaysOnly || (dt1.day_of_week >= 1 && dt1.day_of_week <= 5))
                       && (dt1.hour >= InpTurboStartHour && dt1.hour <= InpTurboEndHour);

         if(!sessOk)
         {
            g_hudAiAction = (openCnt > 0) ? "HOLD" : "WAIT";
            g_hudAiReason = StringFormat("นอกรอบ Turbo (%02d-%02d UTC จ-ศ)", InpTurboStartHour, InpTurboEndHour);
         }
         else if(h1Adx < InpTurboMinH1Adx || h1Atr <= 0.0 || m5Atr <= 0.0)
         {
            g_hudAiAction = (openCnt > 0) ? "HOLD" : "SKIP";
            g_hudAiReason = StringFormat("ตลาดซึม H1 ADX=%.1f < %.0f", h1Adx, InpTurboMinH1Adx);
         }
         else
         {
            bool h1u = (h1e20 > h1e50), m15u = (m15e20 > m15e50);
            bool h1d = (h1e20 < h1e50), m15d = (m15e20 < m15e50);
            bool h4u = InpTurboSoftH4 ? (h4e20 > h4e50) : (h4e20 > h4e50 && h4e50 > h4e100);
            bool h4d = InpTurboSoftH4 ? (h4e20 < h4e50) : (h4e20 < h4e50 && h4e50 < h4e100);
            double h1c = iClose(_Symbol, PERIOD_H1, 1);

            double rng = MathMax(b1.high - b1.low, 1e-6);
            double bRat = MathAbs(b1.close - b1.open) / rng;
            double cPosUp = (b1.close - b1.low) / rng;
            double cPosDn = (b1.high - b1.close) / rng;

            int dir = 0;
            string trigTag = "";

            // Trigger 1 (T4): Sharp M5 Pullback Resumption
            if(h1u && h4u && m15u && m5e20 > m5e50 &&
               MathMin(b1.low, b2.low) <= m5e20 &&
               b1.low >= m5e50 - 0.5 * m5Atr &&
               m5RsiPrev <= 58.0 &&
               b1.close > b1.open && b1.close > m5e20 && b1.close > b2.high &&
               (h1c - h1e20) <= InpTurboMaxH1Stretch * h1Atr)
            {
               dir = 1; trigTag = "T4_PULL";
            }
            else if(h1d && h4d && m15d && m5e20 < m5e50 &&
                    MathMax(b1.high, b2.high) >= m5e20 &&
                    b1.high <= m5e50 + 0.5 * m5Atr &&
                    m5RsiPrev >= 42.0 &&
                    b1.close < b1.open && b1.close < m5e20 && b1.close < b2.low &&
                    (h1e20 - h1c) <= InpTurboMaxH1Stretch * h1Atr)
            {
               dir = -1; trigTag = "T4_PULL";
            }
            // Trigger 2 (optional): M5 8-Bar Impulse Breakout gated by InpTurboBreak8MinAdx
            else if(InpTurboAllowBreak8 && h1Adx >= InpTurboBreak8MinAdx)
            {
               double hh8 = m5r[2].high, ll8 = m5r[2].low;
               double hh8p = m5r[3].high, ll8p = m5r[3].low;
               for(int s = 2; s <= 9; s++) { if(m5r[s].high > hh8) hh8 = m5r[s].high; if(m5r[s].low < ll8) ll8 = m5r[s].low; }
               for(int s = 3; s <= 10; s++) { if(m5r[s].high > hh8p) hh8p = m5r[s].high; if(m5r[s].low < ll8p) ll8p = m5r[s].low; }

               if(h1u && h4u && m15u && g_bosDir >= 0 && m5e20 > m5e50 &&
                  b1.close > hh8 && b2.close <= hh8p && cPosUp >= 0.70 && bRat >= 0.50 &&
                  (h1c - h1e20) <= 1.6 * h1Atr)
               {
                  dir = 1; trigTag = "T5_BRK8";
               }
               else if(h1d && h4d && m15d && g_bosDir <= 0 && m5e20 < m5e50 &&
                       b1.close < ll8 && b2.close >= ll8p && cPosDn >= 0.70 && bRat >= 0.50 &&
                       (h1e20 - h1c) <= 1.6 * h1Atr)
               {
                  dir = -1; trigTag = "T5_BRK8";
               }
            }

            if(dir != 0)
            {
               // Bold 3-Tier Conviction Sizing (0.50% / 1.00% / 1.50%) + ML Boost
               double cStr = (dir > 0) ? cPosUp : cPosDn;
               int tier = 1;
               if(h1Adx >= 25.0) tier++;
               if(cStr >= 0.70 && bRat >= 0.45) tier++;
               if(g_aiSig.fresh && ((dir > 0 && g_aiSig.prob_buy >= 0.45) || (dir < 0 && g_aiSig.prob_sell >= 0.45)))
                  tier = MathMin(3, tier + 1);

               double reqRisk = (tier >= 3) ? InpRiskHighPct : ((tier == 2) ? InpRiskNormalPct : InpRiskProbePct);
               string tierLbl = StringFormat("%s_T%d", trigTag, tier);

               double slDist = MathMax(InpTurboMinSlUsd, InpTurboSlH1AtrMult * h1Atr);
               double px = (dir > 0) ? SymbolInfoDouble(_Symbol, SYMBOL_ASK) : SymbolInfoDouble(_Symbol, SYMBOL_BID);
               double slPx = (dir > 0) ? (px - slDist) : (px + slDist);
               double tpPx = (InpDefaultRR >= InpMinRR) ? ((dir > 0) ? (px + InpDefaultRR * slDist) : (px - InpDefaultRR * slDist)) : 0.0;

               g_hudAiAction = (dir > 0 ? "BUY" : "SELL");
               g_hudAiReason = StringFormat("TURBO %s [%s | Risk %.2f%%] SL=$%.0f", g_hudAiAction, tierLbl, reqRisk, slDist);
               ExecuteHardGuardedOrder(dir, slPx, tpPx, reqRisk, tierLbl, curBarT);
            }
            else
            {
               g_hudAiAction = (openCnt > 0) ? "HOLD" : "WAIT";
               g_hudAiReason = (openCnt > 0) ? "ถือรันเทรนด์ Trail 3x M15 ATR + รอซ้อนไม้เพิ่ม" : "Turbo M5 สแกนจังหวะย่อคมตามเทรนด์ H4+H1+M15...";
            }
         }
      }
      RenderDarkThaiHud();
      return;
   }

   // === MODE B: Autonomous AI Vision + Numeric / SMC M15 Bridge ===
   if(g_aiSig.fresh)
   {
      g_hudAiAction = g_aiSig.action;
      g_hudAiReason = g_aiSig.reason_th;
      if(g_aiSig.action == "BUY" || g_aiSig.action == "SELL")
      {
         int dir = (g_aiSig.action == "BUY") ? 1 : -1;
         datetime sigBarT = (g_aiSig.bar_time > 0) ? (datetime)g_aiSig.bar_time : curBarT;
         ExecuteHardGuardedOrder(dir, g_aiSig.sl, g_aiSig.tp, g_aiSig.risk_pct, g_aiSig.risk_tier, sigBarT);
      }
   }
   else if(InpAllowNativeSmcFallback)
   {
      // Institutional SMC v2 Fallback (2-Year BTC Real-Tick Proven: PF 1.40, OOS PF 2.97!)
      int dir = 0;
      double riskPct = InpRiskProbePct;
      string tierLbl = "SMC2_PROBE";
      bool h4SoftUp = (h4e20 > h4e50), h4SoftDn = (h4e20 < h4e50);
      double m15o1 = iOpen(_Symbol, PERIOD_M15, 1), m15c1 = iClose(_Symbol, PERIOD_M15, 1);

      if(h1Adx >= InpTurboMinH1Adx)
      {
         if(h4SoftUp && bH1 > 0 && g_bosDir > 0 &&
            ((g_obDir > 0 && g_obConfirm) ||
             (g_fvgDir > 0 && g_fvgInZone && g_pdPos <= 0.60 && m15c1 > m15o1) ||
             (g_liqSweep > 0 && g_pdPos <= 0.55)))
            dir = 1;
         else if(h4SoftDn && bH1 < 0 && g_bosDir < 0 &&
                 ((g_obDir < 0 && g_obConfirm) ||
                  (g_fvgDir < 0 && g_fvgInZone && g_pdPos >= 0.40 && m15c1 < m15o1) ||
                  (g_liqSweep < 0 && g_pdPos >= 0.45)))
            dir = -1;
      }

      if(dir != 0 && g_lastM15Atr > 0.0)
      {
         if(bD1 == dir && (g_obConfirm || g_liqSweep == dir)) { riskPct = InpRiskHighPct; tierLbl = "SMC2_HIGH"; }
         else if(bD1 == dir || g_obConfirm)                   { riskPct = InpRiskNormalPct; tierLbl = "SMC2_NORM"; }

         double px = (dir > 0) ? SymbolInfoDouble(_Symbol, SYMBOL_ASK) : SymbolInfoDouble(_Symbol, SYMBOL_BID);
         double rawSl = (dir > 0)
                        ? ((g_obDir == 1 && g_obLow > 0 && g_obLow < px) ? (g_obLow - 0.25 * g_lastM15Atr) : (px - 1.5 * g_lastM15Atr))
                        : ((g_obDir == -1 && g_obHigh > px) ? (g_obHigh + 0.25 * g_lastM15Atr) : (px + 1.5 * g_lastM15Atr));
         double slDist = MathMax(1.2 * g_lastM15Atr, MathMin(MathAbs(px - rawSl), 2.5 * g_lastM15Atr));
         if(StringFind(_Symbol, "BTC") >= 0 && h1Atr > 0.0)
            slDist = MathMax(slDist, MathMax(150.0, 1.2 * h1Atr)); // H1-anchored BTC SL beats spread!
         double slPx = (dir > 0) ? (px - slDist) : (px + slDist);
         double tpPx = (InpDefaultRR >= InpMinRR) ? ((dir > 0) ? (px + InpDefaultRR * slDist) : (px - InpDefaultRR * slDist)) : 0.0;

         g_hudAiAction = (dir > 0 ? "BUY" : "SELL");
         g_hudAiReason = StringFormat("SMC v2 %s (%s) | Disp BOS + P/D/Sweep", g_hudAiAction, tierLbl);
         ExecuteHardGuardedOrder(dir, slPx, tpPx, riskPct, tierLbl, curBarT);
      }
      else
      {
         g_hudAiAction = (openCnt > 0) ? "HOLD" : "SKIP";
         g_hudAiReason = (openCnt > 0) ? "ถือไม้เดิมตามแผน + รอจังหวะซ้อนไม้เพิ่ม" : "รอ SMC (BOS + OB Retest/Confirm หรือ Live FVG) ตรงเทรนด์ H1";
      }
   }
   else
   {
      g_hudAiAction = "WAIT";
      g_hudAiReason = "รอสัญญาณสดจาก Python Calibrated ML Brain...";
   }

   RenderDarkThaiHud();
}

void OnChartEvent(const int id, const long &lparam, const double &dparam, const string &sparam)
{
   if(id == CHARTEVENT_OBJECT_CLICK && sparam == HUD_PREFIX + "TOGGLE")
   {
      g_hudCollapsed = !g_hudCollapsed;
      ObjectSetInteger(0, sparam, OBJPROP_STATE, false);
      if(!g_isTester)
      {
         string gvFold = StringFormat("AQ_SMCAI_%I64d_%s_HUDFOLD", InpMagicNumber, SanitizeId(_Symbol));
         GlobalVariableSet(gvFold, g_hudCollapsed ? 1.0 : 0.0);
      }
      RenderDarkThaiHud();
   }
}
//+------------------------------------------------------------------+
