//+------------------------------------------------------------------+
//|                                       AuraQuant_PatternAI_M15Test.mq5    |
//| v5.17 Hard-Reject Lot + Cost-BE + Portfolio Risk + API Breaker   |
//| MT5 LightGBM + Strict PA + Gemini Critic + Heartbeat Watchdog    |
//+------------------------------------------------------------------+
#property copyright "AuraQuant MT5"
#property version   "5.17"
#property strict

#include <Trade\Trade.mqh>
#include "AuraQuant_TrainedAI_GoldM15_DateCut.mqh"
#include "AuraQuant_LLMClient.mqh"
#include "AuraQuant_NewsFilter.mqh"
#include "AuraQuant_HourlyChat.mqh"
#include "AuraQuant_PriceAction.mqh"
#include "AuraQuant_Reliability.mqh"
#include "AuraQuant_RiskManager.mqh"

//--- Input Parameters
input group "=== คุมขาดทุนต่ำพิเศษ (5-Layer Low-Loss Protection) ==="
input double InpBaseRiskPercent       = 0.35;  // ความเสี่ยงพื้นฐาน (% Equity — ลดขาดทุนต่อไม้)
input bool   InpAutoDecideEntries     = true;  // ให้ AI เลือกจำนวนไม้เอง (1, 2 หรือ 3 ไม้)
input int    InpMaxPositionsPerSymbol = 0;     // เพดานไม้สูงสุดต่อ 1 คู่เงิน (0 = ไม่จำกัด)
input int    InpMaxTotalPortfolioPos  = 0;     // เพดานรวมทั้งพอร์ต (0 = ไม่จำกัด)
input double InpMaxLotSize            = 0.50;  // Lot สูงสุดต่อ 1 ไม้ (กันขาดทุนก้อนใหญ่)
input double InpMaxRiskOvershootMult  = 1.25;  // ยกเลิกไม้ทันทีหาก MinLot ดัน Risk จริงเกิน N เท่า (0=ปิด)
input double InpMaxPortfolioOpenRiskPct = 2.00;// เพดาน Risk รวมทั้งพอร์ตของไม้ที่ยังไม่กันทุน (%)
input int    InpMaxSameCurrencyDir    = 2;     // จำกัดไม้ที่ยังไม่กันทุนทิศทางสกุลเงินเดียวกัน (0=ปิด)
input double InpMaxDailyLossPct       = 1.50;  // หยุดเทรดทันทีเมื่อขาดทุนรายวันถึง (%)
input double InpMaxDrawdownPct        = 5.00;  // หยุดเทรดทันทีเมื่อ Drawdown รวมถึง (%)
input double InpMaxSpreadAtrRatio     = 0.25;  // กรอง Spread ไม่เกินสัดส่วน ATR
input int    InpCooldownBars          = 3;     // เว้นกี่แท่งหลังปิดแพ้ (เพิ่ม 2x เมื่อแพ้ติดกัน)
input bool   InpLossStreakHalveRisk   = true;  // ลด Lot ครึ่งหนึ่งอัตโนมัติหลังไม้ล่าสุดแพ้
input int    InpMaxHoldBarsNoProgress = 12;    // ปิดตัดขาดทุนเล็กเมื่อถือครบ N แท่งแล้วยังติดลบ (0=ปิด)

input group "=== สมองกล 5-Seed LightGBM v5.00 & ตัวกรองความแม่นยำสูงสุด ==="
input double InpMinMlWinProb          = 0.0;   // ขั้นต่ำ LightGBM (0.0 = ใช้เกณฑ์ OOS อัตโนมัติจากโมเดล)
input double InpMinPatternConf        = 0.58;  // Pattern Confidence ขั้นต่ำ (0.0-1.0)
input double InpMinGradeBScore        = 0.50;  // Grade B ขั้นต่ำ -> ลง 1 ไม้ (ส่วนใหญ่)
input double InpGradeAScore           = 0.60;  // Grade A ขั้นต่ำ -> ลง 2 ไม้ (สัญญาณดีมาก)
input double InpGradeAPlusScore       = 0.64;  // Grade A+ ขั้นต่ำ -> ลง 3 ไม้ (เฉพาะท็อป ~5%)
input bool   InpUseHtfFilter          = true;  // กรองด้วยเทรนด์ Timeframe ใหญ่กว่า
input bool   InpRequireTripleTfAlign  = true;  // บังคับตรงเทรนด์ 3 ไทม์เฟรม (กราฟ+HTF1+HTF2)
input bool   InpRequireD1Align        = true;  // บังคับตรงทิศทางกราฟ Day (D1 Macro Bias)
input bool   InpBlockRolloverHours    = true;  // บล็อกช่วงเปลี่ยนวันอันตราย (Srv 00:00, 03:00)
input double InpMinHtf1Adx            = 20.0;  // แรงเทรนด์ HTF กลางขั้นต่ำ (คัดตลาดไซด์เวย์)
input double InpMinHtf2Adx            = 18.0;  // แรงเทรนด์ Macro HTF ขั้นต่ำ (คัดตลาดไร้ทิศทาง)
input double InpMaxEntryBodyAtr       = 1.45;  // ห้ามเข้าหลังแท่งเทียนพุ่งสุดแรงเกิน N x ATR
input double InpMaxRet3Atr            = 2.20;  // ห้ามไล่ราคาเมื่อ 3 แท่งวิ่งเกิน N x ATR
input double InpMinAtrRegime          = 0.62;  // บล็อกตลาดซึมเมื่อ ATR14/ATR50 ต่ำกว่าเกณฑ์
input double InpMaxChaseZScore        = 2.65;  // ห้ามไล่ราคาเมื่อวิ่งเกินกรอบ Bollinger SD
input bool   InpUseSrObstacleGuard    = true;  // บล็อกเมื่อชนแนวรับ/แนวต้านขวางหน้า
input bool   InpUseVolumeFilter       = true;  // กรอง Volume และแรงปิดแท่งเทียน
input bool   InpUsePriceActionZones   = true;  // กรองตำแหน่งราคา (ลดน้ำหนักกลางทาง / เช็กพื้นที่ RR ถึงแนวรับ-ต้าน)
input bool   InpPythonSyncMode        = false; // โหมด Sync 100% ตรงกับ Python Walk-Forward (ข้ามด่าน hardcoded ที่ไม่มีใน Python)

enum ENUM_EXIT_MGMT_MODE
{
   EXIT_MODE_5STEP_LOCK = 0, // 5-Step Profit-Trap Ladder + AI Exit
   EXIT_MODE_SIMPLE_BE  = 1, // Simple BE ที่ 1.0R (+0.05R) แล้วปล่อยวิ่ง (ค่าเริ่มต้นจากผล A/B)
   EXIT_MODE_BASELINE   = 2  // Baseline: SL/TP คงที่ ไม่เลื่อน SL ไม่ปิดก่อน
};

input group "=== จุดตัดขาดทุนแบบหายใจได้และเก็บกำไรแม่นยำ (Sniper SL/TP & Shields) ==="
input ENUM_EXIT_MGMT_MODE InpExitMgmtMode = EXIT_MODE_SIMPLE_BE; // โหมดจัดการ SL/TP (ใช้ A/B Test ใน Tester ได้)
input double InpMinRR                 = 1.50;  // Risk : Reward ขั้นต่ำ (Senior Price Action >= 1:1.5)
input double InpMinSlAtr              = 1.15;  // ระยะ SL ขั้นต่ำ (x ATR — กันไส้สะบัด)
input double InpSlAtrMult             = 1.35;  // ระยะ SL มาตรฐาน (x ATR)
input double InpMaxSlAtr              = 1.75;  // ระยะ SL สูงสุด (x ATR)
input double InpHalfRiskR             = 0.65;  // ขยับ SL ลดขาดทุนครึ่งหนึ่งเมื่อบวกถึงกี่ R
input double InpBreakevenR            = 0.90;  // เลื่อน SL กันทุนที่กำไรกี่ R
input double InpTrailingStartR        = 1.10;  // เริ่ม Trailing Stop ที่กำไรกี่ R
input double InpTrailingAtrMult       = 0.75;  // ระยะ Trailing Stop (x ATR)
input bool   InpUseProfitTrapLadder   = true;  // ดักล็อกกำไรด้วย SL แบบขั้นบันไดเมื่อบวกเยอะ/ใกล้ TP

input group "=== AI ตัดสินใจปิดออเดอร์อัตโนมัติ (AI Autonomous Exit) ==="
input bool   InpUseAIAutoExit         = true;  // ให้ AI ตัดสินใจปิดออเดอร์เองตามกราฟและกำไร
input int    InpMinBarsBeforeAiCut    = 3;     // รอกี่แท่งก่อนให้ AI ตัดขาดทุนไว (กันสวิงแท่งแรก)
input double InpProfitLockStartR      = 1.15;  // เริ่มติดตามจุดสูงสุดเพื่อล็อกกำไรเมื่อถึงกี่ R
input double InpProfitGivebackPct     = 35.0;  // ปิดล็อกกำไรทันทีหากย่อจากจุดสูงสุดเกิน (%)
input double InpAiExitProbCut         = 0.43;  // เกณฑ์ LightGBM โอกาสชนะต่ำกว่านี้เมื่อเสียทรงให้ปิดไว

input group "=== AI API ช่วยตัดสินใจ (Gemini / Groq ฟรี) ==="
input ENUM_AI_API_PROVIDER InpApiProvider = API_GEMINI; // เลือกผู้ให้บริการ API ฟรี (แนะนำ Gemini ฟรี)
input string InpApiKey               = "";     // เว้นว่าง = อ่านอัตโนมัติจากไฟล์ auraquant_api_key.txt
input string InpApiModel             = "auto"; // auto = ค้นหาโมเดลฟรีที่เก่งสุดให้อัตโนมัติ
input bool   InpApiCheckEntry        = true;   // ให้ API ช่วยกลั่นกรองก่อนเปิดออเดอร์และจัดจำนวนไม้
input int    InpApiMinConfidence     = 60;     // ความมั่นใจขั้นต่ำของ API (%) เพื่ออนุญาตเข้าเทรด
input bool   InpApiCheckExit         = true;   // ให้ API ช่วยตัดสินใจปิดออเดอร์ตอนจบแท่งเทียน
input int    InpApiTimeoutMs         = 4500;   // เวลารอ API สูงสุด (มิลลิวินาที)
input int    InpApiMinCooldownSec    = 8;      // ระยะห่างขั้นต่ำระหว่างการเรียก API (วินาที)
input int    InpMaxApiLatencyMs      = 5000;   // ยกเลิกออเดอร์ทันทีหาก API ตอบช้าเกิน (มิลลิวินาที)
input double InpMaxDriftSlPct        = 20.0;   // ยกเลิกหากราคาวิ่งหนีหลังรอ API เกิน (% ของระยะ SL)
input int    InpApiCbFailLimit       = 3;      // พักเรียก API อัตโนมัติหลัง error/timeout ติดกันกี่ครั้ง
input int    InpApiCbCooldownMin     = 20;     // ระยะเวลาพัก API Circuit Breaker (นาที)
input bool   InpLogGeminiAB          = true;   // บันทึกผล Gemini APPROVE/REJECT ลง CSV เพื่อทำ A/B Test

enum ENUM_HUD_MODE
{
   HUD_AUTO    = 0, // ปรับขนาดอัตโนมัติตามความกว้างจอ (แนะนำ)
   HUD_COMPACT = 1, // ย่อกะทัดรัดตลอดเวลา (ไม่บังแท่งเทียน)
   HUD_FULL    = 2  // แสดงรายละเอียดครบทุกบรรทัด
};

input group "=== กรองข่าวเศรษฐกิจอัตโนมัติ (MT5 Economic Calendar + Gemini News) ==="
input bool InpUseNewsFilter         = true;  // กรองข่าวแรงจากปฏิทิน MT5 และส่งข่าวให้ Gemini วิเคราะห์
input int  InpNewsBlockBeforeMin    = 30;    // ห้ามเปิดไม้ใหม่ก่อนข่าวแรง (High Impact) กี่นาที
input int  InpNewsBlockAfterMin     = 20;    // รอตลาดนิ่งหลังข่าวแรงออกแล้วกี่นาที
input bool InpNewsProtectOpenPos    = true;  // เลื่อน SL กันทุนอัตโนมัติก่อนข่าวแรง 10 นาที (เมื่อบวก >= 0.40R)
input bool InpUseWeekendGapGuard    = true;  // บล็อกไม้ใหม่และปิดไม้ค้างก่อนตลาดปิดวันศุกร์ (กัน Gap จันทร์)
input int  InpFridayBlockHourSrv    = 19;    // หยุดเปิดไม้ใหม่วันศุกร์ตั้งแต่กี่โมง (เวลา UTC ผ่าน TimeGMT, 19:00)
input int  InpFridayCloseHourSrv    = 20;    // ปิดไม้ค้างทั้งหมดวันศุกร์เวลา (ชั่วโมง UTC ผ่าน TimeGMT, 20:45)
input int  InpFridayCloseMinSrv     = 45;    // ปิดไม้ค้างทั้งหมดวันศุกร์เวลา (นาที UTC, 0-59)

input group "=== ความปลอดภัยและการแสดงผลกราฟ (Safety & Chart) ==="
input bool          InpAllowLiveAccount = false; // อนุญาตเทรดบัญชีจริง (Live) — ปิดไว้สำหรับ Demo
input bool          InpAutoStyleChart   = true;  // ปรับกราฟแท่งเทียนให้ดูง่ายอัตโนมัติ
input ENUM_HUD_MODE InpHudMode          = HUD_AUTO; // โหมดขนาดกล่อง HUD บนกราฟ
input bool   InpNotifyOnTrade         = true;  // แจ้งเตือน Alert บนหน้าจอคอมเมื่อบอทเปิดออเดอร์
input bool   InpPushNotifyMobile      = true;  // ส่งแจ้งเตือนเข้ามือถือผ่านแอพ MT5 (เปิด/ปิดออเดอร์)
input bool   InpHourlyNoTradeChat     = true;  // ส่งแชท MT5 สรุปเหตุผลที่ยังไม่ซื้อทุกๆ N นาที
input int    InpHourlyNoTradeMin      = 60;    // ความถี่ส่งแชทสรุปเมื่อยังไม่ซื้อ (นาที, 60 = 1 ชม.)
input bool   InpEnableHeartbeat       = true;  // เขียนไฟล์ Heartbeat ทุก 1 นาทีให้ Watchdog เฝ้าระวัง
input long   InpMagicNumber           = 202605;// Magic Number ประจำบอท

//--- Structs
struct CausalPivot
{
   int      idx;
   int      confirm_idx;
   datetime time;
   double   price;
   int      kind; // 1 = High, -1 = Low
};

struct PatternSignal
{
   bool     valid;
   int      direction; // 1 = BUY, -1 = SELL, 0 = NONE
   bool     is_major_reversal;
   string   name;
   double   confidence;
   double   invalidation;
   double   target;
   bool     has_line1;
   datetime l1_t1;
   double   l1_p1;
   datetime l1_t2;
   double   l1_p2;
   bool     has_line2;
   datetime l2_t1;
   double   l2_p1;
   datetime l2_t2;
   double   l2_p2;
};

struct SRContext
{
   double nearest_support;
   int    support_touches;
   double nearest_resistance;
   int    resistance_touches;
};

struct TranchePlan
{
   int    count;        // 0, 1, 2, or 3
   string grade;        // "C", "B", "A", "A+"
   double total_risk_pct;
   double weights[3];
   double r_targets[3];
};

struct PosPeak
{
   ulong    ticket;
   double   max_r;
   double   saved_max_r;
   double   init_risk;
   datetime last_sl_fail_ts;
};

//--- Globals
CTrade           g_trade;
ENUM_TIMEFRAMES  g_htfPeriod  = PERIOD_H1;
ENUM_TIMEFRAMES  g_htf2Period = PERIOD_H4;

int      g_hAtr       = INVALID_HANDLE;
int      g_hAtr50     = INVALID_HANDLE;
int      g_hEma20     = INVALID_HANDLE;
int      g_hEma50     = INVALID_HANDLE;
int      g_hEma200    = INVALID_HANDLE;
int      g_hRsi       = INVALID_HANDLE;
int      g_hMacd      = INVALID_HANDLE;
int      g_hAdx       = INVALID_HANDLE;
int      g_hHtfEma20  = INVALID_HANDLE;
int      g_hHtfEma50  = INVALID_HANDLE;
int      g_hHtfEma200 = INVALID_HANDLE;
int      g_hHtfAtr    = INVALID_HANDLE;
int      g_hHtfAdx    = INVALID_HANDLE;
int      g_hHtf2Ema20 = INVALID_HANDLE;
int      g_hHtf2Ema50 = INVALID_HANDLE;
int      g_hHtf2Atr   = INVALID_HANDLE;
int      g_hHtf2Adx   = INVALID_HANDLE;
int      g_hD1Ema20   = INVALID_HANDLE;
int      g_hD1Ema50   = INVALID_HANDLE;
int      g_hD1Atr     = INVALID_HANDLE;
int      g_hD1Adx     = INVALID_HANDLE;

datetime g_lastBarTime       = 0;
datetime g_lastLossBarTime   = 0;
int      g_consecutiveLosses = 0;
string   g_dayKey            = "";
string   g_riskAlertDayKey   = "";
double   g_dayStartEquity    = 0.0;
double   g_peakEquity        = 0.0;

string   g_lastPatternDesc   = "รอวิเคราะห์แท่งเทียนล่าสุด...";
string   g_lastAiGradeDesc   = "Grade - | รอ LightGBM";
string   g_lastFilterDesc    = "กำลังเตรียมข้อมูล";
string   g_lastTradeNote     = "ยังไม่มีออเดอร์ใหม่ในรอบนี้";
string   g_lastHtfDesc       = "HTF: -";
string   g_lastChartPatKey   = "";
int      g_lastPatDir        = 0;
double   g_lastMlWinProb     = 0.50;
double   g_lastAiScore       = 0.0;
PosPeak  g_peaks[];
string   g_effectiveApiKey   = "";
string   g_resolvedApiModel  = "";
datetime g_lastApiCallTime   = 0;
datetime g_lastHeartbeatTs   = 0;
string   g_lastApiStatus     = "รอเชื่อม API (อ่านจากไฟล์อัตโนมัติ)";
bool     g_hudCollapsed      = false;
NewsSnapshot         g_news;
HourlyNoTradeTracker g_hourlyChat;
ApiCircuitBreaker    g_apiCb;

//+------------------------------------------------------------------+
//| Higher Timeframe Helper                                          |
//+------------------------------------------------------------------+
ENUM_TIMEFRAMES GetHigherTimeframe(ENUM_TIMEFRAMES cur)
{
   switch(cur)
   {
      case PERIOD_M1:  return PERIOD_M15;
      case PERIOD_M2:  return PERIOD_M15;
      case PERIOD_M3:  return PERIOD_M15;
      case PERIOD_M4:  return PERIOD_M15;
      case PERIOD_M5:  return PERIOD_M15;
      case PERIOD_M6:  return PERIOD_M30;
      case PERIOD_M10: return PERIOD_M30;
      case PERIOD_M12: return PERIOD_H1;
      case PERIOD_M15: return PERIOD_H1;
      case PERIOD_M20: return PERIOD_H1;
      case PERIOD_M30: return PERIOD_H4;
      case PERIOD_H1:  return PERIOD_H4;
      case PERIOD_H2:  return PERIOD_H4;
      case PERIOD_H3:  return PERIOD_D1;
      case PERIOD_H4:  return PERIOD_D1;
      case PERIOD_H6:  return PERIOD_D1;
      case PERIOD_H8:  return PERIOD_D1;
      case PERIOD_H12: return PERIOD_D1;
      case PERIOD_D1:  return PERIOD_W1;
      default:         return PERIOD_H4;
   }
}

ENUM_TIMEFRAMES GetMacroTimeframe(ENUM_TIMEFRAMES cur)
{
   switch(cur)
   {
      case PERIOD_M1:
      case PERIOD_M2:
      case PERIOD_M3:
      case PERIOD_M4:  return PERIOD_M15;
      case PERIOD_M5:
      case PERIOD_M6:
      case PERIOD_M10: return PERIOD_H1;
      case PERIOD_M12:
      case PERIOD_M15:
      case PERIOD_M20:
      case PERIOD_M30: return PERIOD_H4;
      case PERIOD_H1:
      case PERIOD_H2:
      case PERIOD_H3:  return PERIOD_D1;
      case PERIOD_H4:
      case PERIOD_H6:
      case PERIOD_H8:
      case PERIOD_H12: return PERIOD_W1;
      default:         return PERIOD_D1;
   }
}

string FormatTfName(ENUM_TIMEFRAMES tf)
{
   string s = EnumToString(tf);
   StringReplace(s, "PERIOD_", "");
   return s;
}

//+------------------------------------------------------------------+
//| Clean Candlestick Chart Styling                                  |
//+------------------------------------------------------------------+
void ApplyCleanChartStyle()
{
   long cid = ChartID();
   ChartSetInteger(cid, CHART_MODE, CHART_CANDLES);
   ChartSetInteger(cid, CHART_SHOW_GRID, false);
   ChartSetInteger(cid, CHART_SHIFT, true);
   ChartSetInteger(cid, CHART_AUTOSCROLL, true);
   ChartSetInteger(cid, CHART_SCALE, 3);
   ChartSetInteger(cid, CHART_SHOW_VOLUMES, CHART_VOLUME_HIDE);
   ChartSetInteger(cid, CHART_COLOR_BACKGROUND, C'11,12,14');
   ChartSetInteger(cid, CHART_COLOR_FOREGROUND, C'203,213,225');
   ChartSetInteger(cid, CHART_COLOR_CHART_UP, C'34,197,94');
   ChartSetInteger(cid, CHART_COLOR_CHART_DOWN, C'244,63,94');
   ChartSetInteger(cid, CHART_COLOR_CANDLE_BULL, C'34,197,94');
   ChartSetInteger(cid, CHART_COLOR_CANDLE_BEAR, C'244,63,94');
   ChartSetInteger(cid, CHART_COLOR_CHART_LINE, C'56,189,248');
   ChartSetInteger(cid, CHART_COLOR_STOP_LEVEL, C'245,158,11');
   ChartRedraw(cid);
}

//+------------------------------------------------------------------+
//| Chart Objects Cleanup & Drawing                                  |
//+------------------------------------------------------------------+
void ClearPatternObjects()
{
   long cid = ChartID();
   ObjectDelete(cid, "AQ_LINE1");
   ObjectDelete(cid, "AQ_LINE2");
   ObjectDelete(cid, "AQ_LABEL");
   ObjectDelete(cid, "AQ_ARROW");
   ObjectDelete(cid, "AQ_SUP");
   ObjectDelete(cid, "AQ_RES");
}

void ClearChartObjects()
{
   long cid = ChartID();
   int total = ObjectsTotal(cid, 0, -1);
   for(int i = total - 1; i >= 0; i--)
   {
      string objName = ObjectName(cid, i, 0, -1);
      if(StringFind(objName, "AQ_") == 0)
         ObjectDelete(cid, objName);
   }
}

void DrawTrendSeg(const string objName, datetime t1, double p1, datetime t2, double p2, color col, ENUM_LINE_STYLE style)
{
   if(t1 <= 0 || t2 <= 0 || t1 == t2)
      return;
   long cid = ChartID();
   ObjectDelete(cid, objName);
   if(ObjectCreate(cid, objName, OBJ_TREND, 0, t1, p1, t2, p2))
   {
      ObjectSetInteger(cid, objName, OBJPROP_COLOR, col);
      ObjectSetInteger(cid, objName, OBJPROP_STYLE, style);
      ObjectSetInteger(cid, objName, OBJPROP_WIDTH, 2);
      ObjectSetInteger(cid, objName, OBJPROP_RAY_RIGHT, false);
      ObjectSetInteger(cid, objName, OBJPROP_SELECTABLE, false);
      ObjectSetInteger(cid, objName, OBJPROP_BACK, false);
   }
}

void DrawPatternOnChart(const PatternSignal &sig, const SRContext &sr, datetime barTime, double barLow, double barHigh, double atrVal)
{
   ClearPatternObjects();
   long cid = ChartID();

   if(sr.nearest_support > 0.0 && ObjectCreate(cid, "AQ_SUP", OBJ_HLINE, 0, 0, sr.nearest_support))
   {
      ObjectSetInteger(cid, "AQ_SUP", OBJPROP_COLOR, C'34,139,78');
      ObjectSetInteger(cid, "AQ_SUP", OBJPROP_STYLE, STYLE_DOT);
      ObjectSetInteger(cid, "AQ_SUP", OBJPROP_BACK, true);
      ObjectSetInteger(cid, "AQ_SUP", OBJPROP_SELECTABLE, false);
   }
   if(sr.nearest_resistance > 0.0 && ObjectCreate(cid, "AQ_RES", OBJ_HLINE, 0, 0, sr.nearest_resistance))
   {
      ObjectSetInteger(cid, "AQ_RES", OBJPROP_COLOR, C'214,51,95');
      ObjectSetInteger(cid, "AQ_RES", OBJPROP_STYLE, STYLE_DOT);
      ObjectSetInteger(cid, "AQ_RES", OBJPROP_BACK, true);
      ObjectSetInteger(cid, "AQ_RES", OBJPROP_SELECTABLE, false);
   }

   if(!sig.valid || sig.direction == 0)
   {
      ChartRedraw(cid);
      return;
   }

   color dirCol = (sig.direction > 0) ? C'34,197,94' : C'244,63,94';
   if(sig.has_line1)
      DrawTrendSeg("AQ_LINE1", sig.l1_t1, sig.l1_p1, sig.l1_t2, sig.l1_p2, C'56,189,248', STYLE_SOLID);
   if(sig.has_line2)
      DrawTrendSeg("AQ_LINE2", sig.l2_t1, sig.l2_p1, sig.l2_t2, sig.l2_p2, dirCol, STYLE_DASH);

   ENUM_OBJECT arrowType = (sig.direction > 0) ? OBJ_ARROW_UP : OBJ_ARROW_DOWN;
   double arrowPrice = (sig.direction > 0) ? (barLow - 0.15 * atrVal) : (barHigh + 0.15 * atrVal);
   if(ObjectCreate(cid, "AQ_ARROW", arrowType, 0, barTime, arrowPrice))
   {
      ObjectSetInteger(cid, "AQ_ARROW", OBJPROP_COLOR, dirCol);
      ObjectSetInteger(cid, "AQ_ARROW", OBJPROP_WIDTH, 2);
      ObjectSetInteger(cid, "AQ_ARROW", OBJPROP_ANCHOR, (sig.direction > 0) ? ANCHOR_TOP : ANCHOR_BOTTOM);
      ObjectSetInteger(cid, "AQ_ARROW", OBJPROP_SELECTABLE, false);
   }

   double minP = ChartGetDouble(cid, CHART_PRICE_MIN, 0);
   double maxP = ChartGetDouble(cid, CHART_PRICE_MAX, 0);
   double span = maxP - minP;
   double labelPrice = (sig.direction > 0) ? (barLow - 0.65 * atrVal) : (barHigh + 0.65 * atrVal);
   ENUM_ANCHOR_POINT anchor = (sig.direction > 0) ? ANCHOR_RIGHT_UPPER : ANCHOR_RIGHT_LOWER;

   if(span > 0.0)
   {
      double padLow  = minP + 0.08 * span;
      double padHigh = maxP - 0.08 * span;
      if(labelPrice < padLow)
      {
         labelPrice = MathMin(padHigh, barHigh + 0.35 * atrVal);
         anchor = ANCHOR_RIGHT_LOWER;
      }
      else if(labelPrice > padHigh)
      {
         labelPrice = MathMax(padLow, barLow - 0.35 * atrVal);
         anchor = ANCHOR_RIGHT_UPPER;
      }
   }

   if(ObjectCreate(cid, "AQ_LABEL", OBJ_TEXT, 0, barTime, labelPrice))
   {
      string txt = StringFormat("%s (%s %d%%)", sig.name, (sig.direction > 0) ? "BUY" : "SELL", (int)MathRound(sig.confidence * 100.0));
      ObjectSetString(cid, "AQ_LABEL", OBJPROP_TEXT, txt);
      ObjectSetString(cid, "AQ_LABEL", OBJPROP_FONT, "Tahoma");
      ObjectSetInteger(cid, "AQ_LABEL", OBJPROP_COLOR, dirCol);
      ObjectSetInteger(cid, "AQ_LABEL", OBJPROP_FONTSIZE, 9);
      ObjectSetInteger(cid, "AQ_LABEL", OBJPROP_ANCHOR, anchor);
      ObjectSetInteger(cid, "AQ_LABEL", OBJPROP_SELECTABLE, false);
   }
   ChartRedraw(cid);
}

//+------------------------------------------------------------------+
//| Risk & Equity Helpers                                            |
//+------------------------------------------------------------------+
string GetUtcDayKey()
{
   MqlDateTime dt;
   TimeToStruct(TimeGMT(), dt);
   return StringFormat("%04d-%02d-%02d", dt.year, dt.mon, dt.day);
}

void UpdateEquityTrackers()
{
   double eq = AccountInfoDouble(ACCOUNT_EQUITY);
   if(eq <= 0.0) return;
   bool changed = false;
   string today = GetUtcDayKey();
   if(g_dayKey != today || g_dayStartEquity <= 0.0)
   {
      g_dayKey = today;
      g_dayStartEquity = eq;
      changed = true;
   }
   if(g_peakEquity <= 0.0 || eq > g_peakEquity)
   {
      g_peakEquity = eq;
      changed = true;
   }
   if(changed)
   {
      AQ_SaveBotRuntimeState(AccountInfoInteger(ACCOUNT_LOGIN), _Symbol, FormatTfName(Period()), InpMagicNumber,
                             g_consecutiveLosses, g_lastLossBarTime, g_dayKey, g_dayStartEquity, g_peakEquity);
   }
}

double GetDailyPnlPct()
{
   return AQ_ComputeRealDailyPnlPct(InpMagicNumber, g_dayStartEquity);
}

double GetDrawdownPct()
{
   if(g_peakEquity <= 0.0) return 0.0;
   double dd = ((g_peakEquity - AccountInfoDouble(ACCOUNT_EQUITY)) / g_peakEquity) * 100.0;
   return (dd > 0.0) ? dd : 0.0;
}

int CountOpenBotPositions(const string symFilter = "")
{
   int count = 0;
   int total = PositionsTotal();
   for(int i = 0; i < total; i++)
   {
      ulong ticket = PositionGetTicket(i);
      if(ticket == 0) continue;
      if(symFilter != "" && PositionGetString(POSITION_SYMBOL) != symFilter) continue;
      count++;
   }
   return count;
}

bool HasUnprotectedSymbolPosition(const string sym)
{
   int total = PositionsTotal();
   for(int i = 0; i < total; i++)
   {
      ulong ticket = PositionGetTicket(i);
      if(ticket == 0) continue;
      if(PositionGetString(POSITION_SYMBOL) != sym) continue;
      if(PositionGetInteger(POSITION_MAGIC) != InpMagicNumber) continue;

      long pType = PositionGetInteger(POSITION_TYPE);
      double openPx = PositionGetDouble(POSITION_PRICE_OPEN);
      double sl = PositionGetDouble(POSITION_SL);
      bool atBreakeven = (pType == POSITION_TYPE_BUY) ? (sl >= openPx) : (sl > 0.0 && sl <= openPx);
      if(!atBreakeven)
         return true;
   }
   return false;
}

//+------------------------------------------------------------------+
//| Causal Pivots & Support/Resistance Clustering                    |
//+------------------------------------------------------------------+
void AppendZigZagPivot(CausalPivot &pivots[], const CausalPivot &np)
{
   int sz = ArraySize(pivots);
   if(sz == 0 || pivots[sz - 1].kind != np.kind)
   {
      ArrayResize(pivots, sz + 1);
      pivots[sz] = np;
   }
   else
   {
      if(np.kind == 1 && np.price >= pivots[sz - 1].price)
         pivots[sz - 1] = np;
      else if(np.kind == -1 && np.price <= pivots[sz - 1].price)
         pivots[sz - 1] = np;
   }
}

void DetectCausalPivots(const MqlRates &rates[], int n, int left, int right, CausalPivot &pivots[])
{
   ArrayResize(pivots, 0);
   if(n <= left + right) return;

   int maxI = n - 1 - right;
   for(int i = left; i <= maxI; i++)
   {
      double hi = rates[i].high, lo = rates[i].low;
      double winMax = hi, winMin = lo;
      for(int j = i - left; j <= i + right; j++)
      {
         if(rates[j].high > winMax) winMax = rates[j].high;
         if(rates[j].low  < winMin) winMin = rates[j].low;
      }

      bool isHigh = (hi >= winMax && hi > winMin && hi > rates[i - 1].high && hi >= rates[i + 1].high);
      bool isLow  = (lo <= winMin && lo < winMax && lo < rates[i - 1].low  && lo <= rates[i + 1].low);

      if(isHigh && !isLow)
      {
         CausalPivot p;
         p.idx = i; p.confirm_idx = i + right; p.time = rates[i].time; p.price = hi; p.kind = 1;
         AppendZigZagPivot(pivots, p);
      }
      else if(isLow && !isHigh)
      {
         CausalPivot p;
         p.idx = i; p.confirm_idx = i + right; p.time = rates[i].time; p.price = lo; p.kind = -1;
         AppendZigZagPivot(pivots, p);
      }
   }
}

SRContext ComputeSRContext(const CausalPivot &pivots[], double curPrice, double atrVal)
{
   SRContext sr;
   sr.nearest_support = 0.0;
   sr.support_touches = 0;
   sr.nearest_resistance = 0.0;
   sr.resistance_touches = 0;

   int np = ArraySize(pivots);
   if(np < 4) return sr;

   double tol = MathMax(0.45 * atrVal, curPrice * 0.0005);
   int start = MathMax(0, np - 28);
   double bestSupDist = 1e12, bestResDist = 1e12;

   for(int i = start; i < np; i++)
   {
      double sumP = pivots[i].price;
      int touches = 1;
      for(int j = start; j < np; j++)
      {
         if(i == j) continue;
         if(MathAbs(pivots[j].price - pivots[i].price) <= tol)
         {
            sumP += pivots[j].price;
            touches++;
         }
      }
      if(touches < 2) continue;

      double level = sumP / (double)touches;
      double dist = MathAbs(curPrice - level);
      if(level <= curPrice + 0.10 * atrVal)
      {
         if(dist < bestSupDist) { bestSupDist = dist; sr.nearest_support = level; sr.support_touches = touches; }
      }
      else
      {
         if(dist < bestResDist) { bestResDist = dist; sr.nearest_resistance = level; sr.resistance_touches = touches; }
      }
   }
   return sr;
}

void FitTrendLine(const CausalPivot &pts[], int count, double &slope, double &intercept)
{
   if(count < 2)
   {
      slope = 0.0;
      intercept = (count == 1) ? pts[0].price : 0.0;
      return;
   }
   double sx = 0.0, sy = 0.0, sxx = 0.0, sxy = 0.0;
   for(int i = 0; i < count; i++)
   {
      double x = (double)pts[i].idx, y = pts[i].price;
      sx += x; sy += y; sxx += x * x; sxy += x * y;
   }
   double denom = (double)count * sxx - sx * sx;
   if(MathAbs(denom) < 1e-12) { slope = 0.0; intercept = sy / (double)count; return; }
   slope = ((double)count * sxy - sx * sy) / denom;
   intercept = (sy - slope * sx) / (double)count;
}

//+------------------------------------------------------------------+
//| Dual-Channel Pattern Recognition (Geometric Chart + Candlestick) |
//+------------------------------------------------------------------+
void InitEmptySignal(PatternSignal &sig)
{
   sig.valid = false;
   sig.direction = 0;
   sig.is_major_reversal = false;
   sig.name = "None";
   sig.confidence = 0.0;
   sig.invalidation = 0.0;
   sig.target = 0.0;
   sig.has_line1 = false;
   sig.has_line2 = false;
}

void ScanAllPatternsOnClosedBars(const MqlRates &rates[], int n, const CausalPivot &pivots[], double atrVal,
                                 double nearestSupport, double nearestResistance,
                                 PatternSignal &bestChart, PatternSignal &bestCandle,
                                 bool &outIndecision, string &outIndecisionName, bool &outCandleIsReversal)
{
   InitEmptySignal(bestChart);
   InitEmptySignal(bestCandle);
   outIndecision       = false;
   outIndecisionName   = "";
   outCandleIsReversal = false;
   if(n < 30 || atrVal <= 0.0) return;

   int endIdx = n - 1;
   double closeNow = rates[endIdx].close;
   double prevClose = rates[endIdx - 1].close;
   datetime tNow = rates[endIdx].time;
   int np = ArraySize(pivots);

   //--- A. GEOMETRIC CHART PATTERNS
   // 1. Double Top / Double Bottom
   for(int k = MathMax(0, np - 10); k <= np - 3; k++)
   {
      CausalPivot p1 = pivots[k], mid = pivots[k + 1], p2 = pivots[k + 2];
      int sep = p2.idx - p1.idx;
      if(sep < 4 || sep > 50 || (endIdx - p2.idx) > 14) continue;

      if(p1.kind == 1 && mid.kind == -1 && p2.kind == 1)
      {
         double topDiff = MathAbs(p1.price - p2.price);
         double peak = MathMax(p1.price, p2.price);
         double height = peak - mid.price;
         if(topDiff <= MathMax(0.75 * atrVal, 0.005 * p1.price) && height >= 1.15 * atrVal)
         {
            double neck = mid.price;
            bool broke = (closeNow <= neck + 0.15 * atrVal && prevClose >= neck - 0.15 * atrVal);
            bool dropping = ((endIdx - p2.idx) <= 8 && closeNow < p2.price - 0.35 * height && closeNow < rates[MathMax(0, endIdx - 2)].close);
            if(broke || dropping)
            {
               double conf = MathMin(0.95, 0.58 + 0.16 * MathMax(0.0, 1.0 - topDiff / atrVal) + (closeNow < neck ? 0.12 : 0.04));
               if(conf > bestChart.confidence)
               {
                  bestChart.valid = true; bestChart.direction = -1; bestChart.is_major_reversal = true;
                  bestChart.name = "Double Top"; bestChart.confidence = conf;
                  bestChart.invalidation = peak + 0.35 * atrVal; bestChart.target = neck - height;
                  bestChart.has_line1 = true; bestChart.l1_t1 = p1.time; bestChart.l1_p1 = p1.price; bestChart.l1_t2 = p2.time; bestChart.l1_p2 = p2.price;
                  bestChart.has_line2 = true; bestChart.l2_t1 = p1.time; bestChart.l2_p1 = neck; bestChart.l2_t2 = tNow; bestChart.l2_p2 = neck;
               }
            }
         }
      }
      else if(p1.kind == -1 && mid.kind == 1 && p2.kind == -1)
      {
         double botDiff = MathAbs(p1.price - p2.price);
         double trough = MathMin(p1.price, p2.price);
         double height = mid.price - trough;
         if(botDiff <= MathMax(0.75 * atrVal, 0.005 * p1.price) && height >= 1.15 * atrVal)
         {
            double neck = mid.price;
            bool broke = (closeNow >= neck - 0.15 * atrVal && prevClose <= neck + 0.15 * atrVal);
            bool bouncing = ((endIdx - p2.idx) <= 8 && closeNow > p2.price + 0.35 * height && closeNow > rates[MathMax(0, endIdx - 2)].close);
            if(broke || bouncing)
            {
               double conf = MathMin(0.95, 0.58 + 0.16 * MathMax(0.0, 1.0 - botDiff / atrVal) + (closeNow > neck ? 0.12 : 0.04));
               if(conf > bestChart.confidence)
               {
                  bestChart.valid = true; bestChart.direction = 1; bestChart.is_major_reversal = true;
                  bestChart.name = "Double Bottom"; bestChart.confidence = conf;
                  bestChart.invalidation = trough - 0.35 * atrVal; bestChart.target = neck + height;
                  bestChart.has_line1 = true; bestChart.l1_t1 = p1.time; bestChart.l1_p1 = p1.price; bestChart.l1_t2 = p2.time; bestChart.l1_p2 = p2.price;
                  bestChart.has_line2 = true; bestChart.l2_t1 = p1.time; bestChart.l2_p1 = neck; bestChart.l2_t2 = tNow; bestChart.l2_p2 = neck;
               }
            }
         }
      }
   }

   // 2. Head & Shoulders / Inverse H&S
   for(int k = MathMax(0, np - 12); k <= np - 5; k++)
   {
      CausalPivot p1 = pivots[k], p2 = pivots[k+1], p3 = pivots[k+2], p4 = pivots[k+3], p5 = pivots[k+4];
      if((endIdx - p5.idx) > 14 || (endIdx - p1.idx) > 110) continue;

      if(p1.kind == 1 && p2.kind == -1 && p3.kind == 1 && p4.kind == -1 && p5.kind == 1)
      {
         if(p3.price > p1.price + 0.45 * atrVal && p3.price > p5.price + 0.45 * atrVal &&
            MathAbs(p1.price - p5.price) <= MathMax(0.95 * atrVal, 0.007 * p3.price))
         {
            CausalPivot neckPts[2]; neckPts[0] = p2; neckPts[1] = p4;
            double slp, icp; FitTrendLine(neckPts, 2, slp, icp);
            double neckNow = slp * (double)endIdx + icp;
            double hHeight = p3.price - 0.5 * (p2.price + p4.price);
            if(hHeight >= 1.2 * atrVal && closeNow <= neckNow + 0.25 * atrVal)
            {
               double conf = (closeNow < neckNow) ? 0.80 : 0.68;
               if(conf > bestChart.confidence)
               {
                  bestChart.valid = true; bestChart.direction = -1; bestChart.is_major_reversal = true;
                  bestChart.name = "Head & Shoulders"; bestChart.confidence = conf;
                  bestChart.invalidation = MathMax(p5.price, 0.5 * (p3.price + p5.price)) + 0.35 * atrVal;
                  bestChart.target = neckNow - hHeight;
                  bestChart.has_line1 = true; bestChart.l1_t1 = p1.time; bestChart.l1_p1 = p1.price; bestChart.l1_t2 = p5.time; bestChart.l1_p2 = p5.price;
                  bestChart.has_line2 = true; bestChart.l2_t1 = p2.time; bestChart.l2_p1 = p2.price; bestChart.l2_t2 = tNow; bestChart.l2_p2 = neckNow;
               }
            }
         }
      }
      else if(p1.kind == -1 && p2.kind == 1 && p3.kind == -1 && p4.kind == 1 && p5.kind == -1)
      {
         if(p3.price < p1.price - 0.45 * atrVal && p3.price < p5.price - 0.45 * atrVal &&
            MathAbs(p1.price - p5.price) <= MathMax(0.95 * atrVal, 0.007 * p3.price))
         {
            CausalPivot neckPts[2]; neckPts[0] = p2; neckPts[1] = p4;
            double slp, icp; FitTrendLine(neckPts, 2, slp, icp);
            double neckNow = slp * (double)endIdx + icp;
            double hHeight = 0.5 * (p2.price + p4.price) - p3.price;
            if(hHeight >= 1.2 * atrVal && closeNow >= neckNow - 0.25 * atrVal)
            {
               double conf = (closeNow > neckNow) ? 0.80 : 0.68;
               if(conf > bestChart.confidence)
               {
                  bestChart.valid = true; bestChart.direction = 1; bestChart.is_major_reversal = true;
                  bestChart.name = "Inverse H&S"; bestChart.confidence = conf;
                  bestChart.invalidation = MathMin(p5.price, 0.5 * (p3.price + p5.price)) - 0.35 * atrVal;
                  bestChart.target = neckNow + hHeight;
                  bestChart.has_line1 = true; bestChart.l1_t1 = p1.time; bestChart.l1_p1 = p1.price; bestChart.l1_t2 = p5.time; bestChart.l1_p2 = p5.price;
                  bestChart.has_line2 = true; bestChart.l2_t1 = p2.time; bestChart.l2_p1 = p2.price; bestChart.l2_t2 = tNow; bestChart.l2_p2 = neckNow;
               }
            }
         }
      }
   }

   // 3. Triangles & Wedges
   CausalPivot highPts[3], lowPts[3];
   int hc = 0, lc = 0;
   for(int k = np - 1; k >= 0; k--)
   {
      if((endIdx - pivots[k].idx) > 80) break;
      if(pivots[k].kind == 1 && hc < 3) highPts[hc++] = pivots[k];
      else if(pivots[k].kind == -1 && lc < 3) lowPts[lc++] = pivots[k];
      if(hc == 3 && lc == 3) break;
   }
   if(hc >= 2 && lc >= 2)
   {
      int startIdx = MathMin(highPts[hc - 1].idx, lowPts[lc - 1].idx);
      if(endIdx - startIdx >= 10)
      {
         double su, iu, sl, il;
         FitTrendLine(highPts, hc, su, iu);
         FitTrendLine(lowPts, lc, sl, il);
         double uStart = su * (double)startIdx + iu, lStart = sl * (double)startIdx + il;
         double uNow = su * (double)endIdx + iu, lNow = sl * (double)endIdx + il;
         double wStart = uStart - lStart, wNow = uNow - lNow;
         if(wStart > 0.8 * atrVal && wNow < wStart * 0.92 && wNow > -0.5 * atrVal)
         {
            double flatTol = 0.035 * atrVal;
            bool brokeUp = (closeNow > uNow && prevClose <= (su * (double)(endIdx - 1) + iu + 0.25 * atrVal));
            bool brokeDn = (closeNow < lNow && prevClose >= (sl * (double)(endIdx - 1) + il - 0.25 * atrVal));
            datetime tStart = rates[startIdx].time;

            if(MathAbs(su) <= flatTol && sl > flatTol * 0.7 && brokeUp && 0.73 > bestChart.confidence)
            {
               bestChart.valid = true; bestChart.direction = 1; bestChart.is_major_reversal = false;
               bestChart.name = "Ascending Triangle"; bestChart.confidence = 0.73;
               bestChart.invalidation = MathMin(lNow, lowPts[0].price) - 0.3 * atrVal; bestChart.target = uNow + wStart * 0.85;
               bestChart.has_line1 = true; bestChart.l1_t1 = tStart; bestChart.l1_p1 = uStart; bestChart.l1_t2 = tNow; bestChart.l1_p2 = uNow;
               bestChart.has_line2 = true; bestChart.l2_t1 = tStart; bestChart.l2_p1 = lStart; bestChart.l2_t2 = tNow; bestChart.l2_p2 = lNow;
            }
            else if(MathAbs(sl) <= flatTol && su < -flatTol * 0.7 && brokeDn && 0.73 > bestChart.confidence)
            {
               bestChart.valid = true; bestChart.direction = -1; bestChart.is_major_reversal = false;
               bestChart.name = "Descending Triangle"; bestChart.confidence = 0.73;
               bestChart.invalidation = MathMax(uNow, highPts[0].price) + 0.3 * atrVal; bestChart.target = lNow - wStart * 0.85;
               bestChart.has_line1 = true; bestChart.l1_t1 = tStart; bestChart.l1_p1 = uStart; bestChart.l1_t2 = tNow; bestChart.l1_p2 = uNow;
               bestChart.has_line2 = true; bestChart.l2_t1 = tStart; bestChart.l2_p1 = lStart; bestChart.l2_t2 = tNow; bestChart.l2_p2 = lNow;
            }
            else if(su > flatTol * 0.5 && sl > su * 1.12 && brokeDn && 0.71 > bestChart.confidence)
            {
               bestChart.valid = true; bestChart.direction = -1; bestChart.is_major_reversal = true;
               bestChart.name = "Rising Wedge"; bestChart.confidence = 0.71;
               bestChart.invalidation = MathMax(uNow, highPts[0].price) + 0.3 * atrVal; bestChart.target = lNow - wStart * 0.85;
               bestChart.has_line1 = true; bestChart.l1_t1 = tStart; bestChart.l1_p1 = uStart; bestChart.l1_t2 = tNow; bestChart.l1_p2 = uNow;
               bestChart.has_line2 = true; bestChart.l2_t1 = tStart; bestChart.l2_p1 = lStart; bestChart.l2_t2 = tNow; bestChart.l2_p2 = lNow;
            }
            else if(sl < -flatTol * 0.5 && su < sl * 1.12 && brokeUp && 0.71 > bestChart.confidence)
            {
               bestChart.valid = true; bestChart.direction = 1; bestChart.is_major_reversal = true;
               bestChart.name = "Falling Wedge"; bestChart.confidence = 0.71;
               bestChart.invalidation = MathMin(lNow, lowPts[0].price) - 0.3 * atrVal; bestChart.target = uNow + wStart * 0.85;
               bestChart.has_line1 = true; bestChart.l1_t1 = tStart; bestChart.l1_p1 = uStart; bestChart.l1_t2 = tNow; bestChart.l1_p2 = uNow;
               bestChart.has_line2 = true; bestChart.l2_t1 = tStart; bestChart.l2_p1 = lStart; bestChart.l2_t2 = tNow; bestChart.l2_p2 = lNow;
            }
            else if(su < -flatTol * 0.6 && sl > flatTol * 0.6 && (brokeUp || brokeDn) && 0.68 > bestChart.confidence)
            {
               bestChart.valid = true; bestChart.direction = brokeUp ? 1 : -1; bestChart.is_major_reversal = false;
               bestChart.name = "Symmetrical Triangle"; bestChart.confidence = 0.68;
               bestChart.invalidation = brokeUp ? (lNow - 0.35 * atrVal) : (uNow + 0.35 * atrVal);
               bestChart.target = brokeUp ? (uNow + wStart * 0.8) : (lNow - wStart * 0.8);
               bestChart.has_line1 = true; bestChart.l1_t1 = tStart; bestChart.l1_p1 = uStart; bestChart.l1_t2 = tNow; bestChart.l1_p2 = uNow;
               bestChart.has_line2 = true; bestChart.l2_t1 = tStart; bestChart.l2_p1 = lStart; bestChart.l2_t2 = tNow; bestChart.l2_p2 = lNow;
            }
         }
      }
   }

   // 4. Bullish / Bearish Flag
   int flagLens[3] = {7, 11, 15};
   for(int fl = 0; fl < 3; fl++)
   {
      int fLen = flagLens[fl];
      int poleEnd = endIdx - fLen;
      if(poleEnd < 12) continue;
      int poleStart = MathMax(0, poleEnd - 10);
      double poleMove = rates[poleEnd].close - rates[poleStart].close;
      if(MathAbs(poleMove) < 2.2 * atrVal) continue;

      double chanH = rates[poleEnd].high, chanL = rates[poleEnd].low;
      for(int j = poleEnd + 1; j < endIdx; j++)
      {
         if(rates[j].high > chanH) chanH = rates[j].high;
         if(rates[j].low  < chanL) chanL = rates[j].low;
      }
      double chanHeight = chanH - chanL;

      if(poleMove > 0.0)
      {
         double retrace = (rates[poleEnd].high - chanL) / MathMax(poleMove, 1e-9);
         if(retrace >= 0.12 && retrace <= 0.62 && chanHeight <= 0.65 * poleMove &&
            closeNow > chanH * 0.999 && closeNow > rates[endIdx].open && 0.72 > bestChart.confidence)
         {
            bestChart.valid = true; bestChart.direction = 1; bestChart.is_major_reversal = false;
            bestChart.name = "Bullish Flag"; bestChart.confidence = 0.72;
            bestChart.invalidation = chanL - 0.35 * atrVal; bestChart.target = closeNow + 0.85 * poleMove;
            bestChart.has_line1 = true; bestChart.l1_t1 = rates[poleStart].time; bestChart.l1_p1 = rates[poleStart].close; bestChart.l1_t2 = rates[poleEnd].time; bestChart.l1_p2 = rates[poleEnd].close;
            bestChart.has_line2 = true; bestChart.l2_t1 = rates[poleEnd].time; bestChart.l2_p1 = chanH; bestChart.l2_t2 = tNow; bestChart.l2_p2 = closeNow;
         }
      }
      else
      {
         double absPole = MathAbs(poleMove);
         double retrace = (chanH - rates[poleEnd].low) / MathMax(absPole, 1e-9);
         if(retrace >= 0.12 && retrace <= 0.62 && chanHeight <= 0.65 * absPole &&
            closeNow < chanL * 1.001 && closeNow < rates[endIdx].open && 0.72 > bestChart.confidence)
         {
            bestChart.valid = true; bestChart.direction = -1; bestChart.is_major_reversal = false;
            bestChart.name = "Bearish Flag"; bestChart.confidence = 0.72;
            bestChart.invalidation = chanH + 0.35 * atrVal; bestChart.target = closeNow - 0.85 * absPole;
            bestChart.has_line1 = true; bestChart.l1_t1 = rates[poleStart].time; bestChart.l1_p1 = rates[poleStart].close; bestChart.l1_t2 = rates[poleEnd].time; bestChart.l1_p2 = rates[poleEnd].close;
            bestChart.has_line2 = true; bestChart.l2_t1 = rates[poleEnd].time; bestChart.l2_p1 = chanL; bestChart.l2_t2 = tNow; bestChart.l2_p2 = closeNow;
         }
      }
   }

   //--- B. STRICT SENIOR PRICE ACTION CANDLESTICK PATTERNS
   CandlePAVerdict cpa;
   AQ_ScanStrictCandlesticks(rates, endIdx, atrVal, nearestSupport, nearestResistance, cpa);
   outIndecision       = cpa.is_indecision;
   outIndecisionName   = cpa.indecision_name;
   outCandleIsReversal = cpa.is_reversal;
   if(cpa.valid)
   {
      bestCandle.valid             = true;
      bestCandle.direction         = cpa.direction;
      bestCandle.is_major_reversal = cpa.is_reversal;
      bestCandle.name              = cpa.name;
      bestCandle.confidence        = cpa.confidence;
      bestCandle.invalidation      = cpa.invalidation;
      bestCandle.target            = cpa.target;
   }
}

//+------------------------------------------------------------------+
//| Efficiency Ratio & Volume Ratio                                  |
//+------------------------------------------------------------------+
double ComputeEfficiencyRatio(const MqlRates &rates[], int endIdx, int period = 14)
{
   if(endIdx < period) return 1.0;
   double netChange = MathAbs(rates[endIdx].close - rates[endIdx - period].close);
   double sumDiff = 0.0;
   for(int i = endIdx - period + 1; i <= endIdx; i++)
      sumDiff += MathAbs(rates[i].close - rates[i - 1].close);
   if(sumDiff <= 1e-12) return 0.0;
   return netChange / sumDiff;
}

double ComputeVolumeRatio(const MqlRates &rates[], int endIdx, int lookback = 20)
{
   if(endIdx < lookback) return 1.0;
   double sumVol = 0.0;
   for(int i = endIdx - lookback; i < endIdx; i++)
      sumVol += (double)rates[i].tick_volume;
   double avg = sumVol / (double)lookback;
   if(avg <= 1.0) return 1.0;
   return (double)rates[endIdx].tick_volume / avg;
}

//+------------------------------------------------------------------+
//| Autonomous Tranche Decision Engine (Low-Loss Scaled Entries)     |
//+------------------------------------------------------------------+
void GetEffectiveMlThresholds(double &thrB, double &thrA, double &thrAp)
{
   if(InpMinMlWinProb > 0.0)
   {
      thrB  = InpMinMlWinProb;
      thrA  = InpMinMlWinProb + 0.020;
      thrAp = InpMinMlWinProb + 0.040;
   }
   else
   {
      thrB  = AQ_AI_THR_GRADE_B;
      thrA  = AQ_AI_THR_GRADE_A;
      thrAp = AQ_AI_THR_GRADE_AP;
   }
}

void ApplyTrancheLayout(TranchePlan &plan, int count, double effectiveMult)
{
   plan.count = count;
   for(int i = 0; i < 3; i++) { plan.weights[i] = 0.0; plan.r_targets[i] = InpMinRR; }
   if(count >= 3)
   {
      plan.count = 3;
      plan.total_risk_pct = (InpBaseRiskPercent * 1.70) * effectiveMult;
      plan.weights[0] = 0.40; plan.r_targets[0] = MathMax(InpMinRR, 1.45);
      plan.weights[1] = 0.35; plan.r_targets[1] = MathMax(InpMinRR + 0.30, 1.80);
      plan.weights[2] = 0.25; plan.r_targets[2] = MathMax(InpMinRR + 0.70, 2.20);
   }
   else if(count == 2)
   {
      plan.total_risk_pct = (InpBaseRiskPercent * 1.30) * effectiveMult;
      plan.weights[0] = 0.55; plan.r_targets[0] = MathMax(InpMinRR, 1.45);
      plan.weights[1] = 0.45; plan.r_targets[1] = MathMax(InpMinRR + 0.40, 1.90);
   }
   else if(count == 1)
   {
      plan.total_risk_pct = InpBaseRiskPercent * effectiveMult;
      plan.weights[0] = 1.00; plan.r_targets[0] = InpMinRR;
   }
   else
   {
      plan.count = 0;
      plan.total_risk_pct = 0.0;
   }
}

TranchePlan BuildTranchePlan(double aiScore, double mlProb, int remainingSlots, double streakMult, bool eliteConfluence)
{
   TranchePlan plan;
   plan.count = 0;
   plan.grade = "C";
   plan.total_risk_pct = 0.0;
   for(int i = 0; i < 3; i++) { plan.weights[i] = 0.0; plan.r_targets[i] = InpMinRR; }

   double thrB = 0.0, thrA = 0.0, thrAp = 0.0;
   GetEffectiveMlThresholds(thrB, thrA, thrAp);

   if(remainingSlots <= 0 || aiScore < InpMinGradeBScore || mlProb < thrB)
      return plan;

   if(!InpAutoDecideEntries)
   {
      plan.grade = (eliteConfluence && aiScore >= InpGradeAPlusScore && mlProb >= thrAp)
                   ? "A+"
                   : ((aiScore >= InpGradeAScore && mlProb >= thrA) ? "A" : "B");
      ApplyTrancheLayout(plan, 1, streakMult);
      return plan;
   }

   if(eliteConfluence && aiScore >= InpGradeAPlusScore && mlProb >= thrAp && remainingSlots >= 3)
   {
      plan.grade = "A+";
      ApplyTrancheLayout(plan, 3, streakMult);
   }
   else if(aiScore >= InpGradeAScore && mlProb >= thrA && remainingSlots >= 2)
   {
      plan.grade = "A";
      ApplyTrancheLayout(plan, 2, streakMult);
   }
   else
   {
      plan.grade = (eliteConfluence && aiScore >= InpGradeAPlusScore && mlProb >= thrAp)
                   ? "A+"
                   : ((aiScore >= InpGradeAScore && mlProb >= thrA) ? "A" : "B");
      ApplyTrancheLayout(plan, 1, streakMult);
   }
   return plan;
}

//+------------------------------------------------------------------+
//| Peak-Profit & True Initial-Risk Tracker                          |
//+------------------------------------------------------------------+
int GetOrInitPeakIdx(ulong ticket, double fallbackRisk)
{
   int sz = ArraySize(g_peaks);
   for(int i = 0; i < sz; i++)
   {
      if(g_peaks[i].ticket == ticket)
         return i;
   }
   double savedRisk = 0.0, savedMaxR = 0.0;
   bool loaded = AQ_LoadTicketPeak(ticket, savedRisk, savedMaxR);
   double initRisk = loaded ? MathMax(savedRisk, 10.0 * _Point) : MathMax(fallbackRisk, 10.0 * _Point);
   double initMaxR = loaded ? savedMaxR : 0.0;

   ArrayResize(g_peaks, sz + 1);
   g_peaks[sz].ticket          = ticket;
   g_peaks[sz].max_r           = initMaxR;
   g_peaks[sz].saved_max_r     = initMaxR;
   g_peaks[sz].init_risk       = initRisk;
   g_peaks[sz].last_sl_fail_ts = 0;
   if(!loaded)
      AQ_SaveTicketPeak(ticket, initRisk, initMaxR);
   return sz;
}

void RegisterOpenedTicketRisk(ulong orderTicket, double initRisk)
{
   if(orderTicket == 0 || initRisk <= 0.0)
      return;
   if(!PositionSelectByTicket(orderTicket))
      return;
   int idx = GetOrInitPeakIdx(orderTicket, initRisk);
   g_peaks[idx].init_risk       = MathMax(initRisk, 10.0 * _Point);
   g_peaks[idx].max_r           = 0.0;
   g_peaks[idx].saved_max_r     = 0.0;
   g_peaks[idx].last_sl_fail_ts = 0;
   AQ_SaveTicketPeak(orderTicket, g_peaks[idx].init_risk, 0.0);
}

void RecoverOpenPositionsOnInit()
{
   double atrBuf[]; ArraySetAsSeries(atrBuf, true);
   double initAtr = (CopyBuffer(g_hAtr, 0, 1, 1, atrBuf) == 1 && atrBuf[0] > 0.0) ? atrBuf[0] : 0.0;
   int recoveredCnt = 0;
   int total = PositionsTotal();

   for(int i = 0; i < total; i++)
   {
      ulong ticket = PositionGetTicket(i);
      if(ticket == 0) continue;
      if(PositionGetString(POSITION_SYMBOL) != _Symbol) continue;
      if(PositionGetInteger(POSITION_MAGIC) != InpMagicNumber) continue;

      long   pType  = PositionGetInteger(POSITION_TYPE);
      int    posDir = (pType == POSITION_TYPE_BUY) ? 1 : -1;
      double openPx = PositionGetDouble(POSITION_PRICE_OPEN);
      double curSl  = PositionGetDouble(POSITION_SL);

      double savedRisk = 0.0, savedMaxR = 0.0;
      bool hasSaved = AQ_LoadTicketPeak(ticket, savedRisk, savedMaxR);
      double slSpan = (curSl > 0.0) ? MathAbs(openPx - curSl) : 0.0;
      double atrRisk = (initAtr > 0.0) ? (InpSlAtrMult * initAtr) : MathMax(slSpan, 20.0 * _Point);
      bool slAlreadyProtected = (curSl > 0.0) && ((posDir > 0) ? (curSl >= openPx) : (curSl <= openPx));

      double initRisk = hasSaved
                        ? MathMax(savedRisk, 10.0 * _Point)
                        : ((!slAlreadyProtected && slSpan >= 0.60 * atrRisk) ? slSpan : atrRisk);
      double inferredMaxR = AQ_InferRecoveredMaxR(posDir, openPx, curSl, initRisk);
      double finalMaxR = hasSaved ? MathMax(savedMaxR, inferredMaxR) : inferredMaxR;

      int sz = ArraySize(g_peaks);
      ArrayResize(g_peaks, sz + 1);
      g_peaks[sz].ticket          = ticket;
      g_peaks[sz].init_risk       = MathMax(initRisk, 10.0 * _Point);
      g_peaks[sz].max_r           = finalMaxR;
      g_peaks[sz].saved_max_r     = finalMaxR;
      g_peaks[sz].last_sl_fail_ts = 0;
      AQ_SaveTicketPeak(ticket, g_peaks[sz].init_risk, finalMaxR);
      recoveredCnt++;
   }

   if(recoveredCnt > 0 || g_consecutiveLosses > 0)
   {
      PrintFormat("AuraQuant v5.17 CrashRecovery [%s %s]: positions=%d | lossStreak=%d | dayStartEq=%.2f | peakEq=%.2f",
                  _Symbol, FormatTfName(Period()), recoveredCnt, g_consecutiveLosses, g_dayStartEquity, g_peakEquity);
   }
}

void PruneClosedPeaks()
{
   int sz = ArraySize(g_peaks);
   for(int i = sz - 1; i >= 0; i--)
   {
      if(!PositionSelectByTicket(g_peaks[i].ticket))
      {
         AQ_DeleteTicketPeak(g_peaks[i].ticket);
         for(int j = i; j < sz - 1; j++)
            g_peaks[j] = g_peaks[j + 1];
         sz--;
         ArrayResize(g_peaks, sz);
      }
   }
}

void ClosePositionWithNote(ulong ticket, const string reasonTag, double profit)
{
   if(g_trade.PositionClose(ticket))
   {
      g_lastTradeNote = StringSubstr(StringFormat("%s #%I64u (%+.2f$)", reasonTag, ticket, profit), 0, 52);
      g_lastFilterDesc = reasonTag;
      Print("AuraQuant v3.1 ", reasonTag, " | ticket=", ticket, " profit=", DoubleToString(profit, 2));
      if(InpNotifyOnTrade)
         Alert(StringFormat("AuraQuant %s %s (%+.2f USD)", _Symbol, reasonTag, profit));
   }
}

//+------------------------------------------------------------------+
//| 5-Layer Low-Loss Active Position Protection + Peak Giveback Lock |
//+------------------------------------------------------------------+
void ManageOpenPositions(double atrVal)
{
   PruneClosedPeaks();
   if(atrVal <= 0.0) return;
   int tfSec = PeriodSeconds(PERIOD_CURRENT);
   int total = PositionsTotal();

   for(int i = total - 1; i >= 0; i--)
   {
      ulong ticket = PositionGetTicket(i);
      if(ticket == 0) continue;
      if(PositionGetString(POSITION_SYMBOL) != _Symbol) continue;
      if(PositionGetInteger(POSITION_MAGIC) != InpMagicNumber) continue;

      long pType = PositionGetInteger(POSITION_TYPE);
      double openPx = PositionGetDouble(POSITION_PRICE_OPEN);
      double curSl  = PositionGetDouble(POSITION_SL);
      double curTp  = PositionGetDouble(POSITION_TP);
      double vol    = PositionGetDouble(POSITION_VOLUME);
      double swapV  = PositionGetDouble(POSITION_SWAP);
      double profit = PositionGetDouble(POSITION_PROFIT);
      datetime openTime = (datetime)PositionGetInteger(POSITION_TIME);

      double fallbackRisk = (curSl > 0.0) ? MathAbs(openPx - curSl) : (InpSlAtrMult * atrVal);
      int pIdx = GetOrInitPeakIdx(ticket, fallbackRisk);
      double trueRisk = g_peaks[pIdx].init_risk;

      double bid = SymbolInfoDouble(_Symbol, SYMBOL_BID);
      double ask = SymbolInfoDouble(_Symbol, SYMBOL_ASK);
      double rNow = ((pType == POSITION_TYPE_BUY) ? (bid - openPx) : (openPx - ask)) / trueRisk;
      if(rNow > g_peaks[pIdx].max_r)
      {
         g_peaks[pIdx].max_r = rNow;
         if((g_peaks[pIdx].max_r - g_peaks[pIdx].saved_max_r) >= 0.05)
         {
            g_peaks[pIdx].saved_max_r = g_peaks[pIdx].max_r;
            AQ_SaveTicketPeak(ticket, trueRisk, g_peaks[pIdx].max_r);
         }
      }
      double maxR = g_peaks[pIdx].max_r;

      // Friday Pre-Close Flatten: prevent holding FX/Gold across weekend into Monday open gap
      if(AQ_IsWeekendForceCloseTime(InpUseWeekendGapGuard, InpFridayCloseHourSrv, InpFridayCloseMinSrv))
      {
         ClosePositionWithNote(ticket, "ปิดไม้ก่อนตลาดปิดวันศุกร์ (กัน Gap)", profit);
         continue;
      }

      // A/B Exit Mode 2: Pure Baseline (fixed initial SL/TP, no SL movement or early closes)
      if(InpExitMgmtMode == EXIT_MODE_BASELINE)
         continue;

      // A/B Exit Mode 1: Cost-Adjusted Simple Breakeven at 1.0R (+Commission/Swap or +0.05R), then let run
      if(InpExitMgmtMode == EXIT_MODE_SIMPLE_BE)
      {
         if(curSl > 0.0 && rNow >= 1.00)
         {
            bool   isBuyBe    = (pType == POSITION_TYPE_BUY);
            double dirBe      = isBuyBe ? 1.0 : -1.0;
            double costOffBe  = AQ_ComputePositionCostOffsetPrice(ticket, _Symbol, vol, swapV);
            double beSl       = NormalizeDouble(openPx + dirBe * MathMax(costOffBe, 0.05 * trueRisk), _Digits);
            bool   needsBeMod = isBuyBe ? (beSl > curSl + 2.0 * _Point) : (beSl < curSl - 2.0 * _Point);
            if(needsBeMod && (g_peaks[pIdx].last_sl_fail_ts == 0 || (TimeCurrent() - g_peaks[pIdx].last_sl_fail_ts) >= 5))
            {
               if(AQ_SafeModifyPositionSL(g_trade, ticket, _Symbol, pType, beSl, curSl, curTp, 2))
                  g_peaks[pIdx].last_sl_fail_ts = 0;
               else
                  g_peaks[pIdx].last_sl_fail_ts = TimeCurrent();
            }
         }
         continue;
      }

      // AI Exit #4: Peak-Profit Giveback Lock (only arms above Breakeven so winners breathe to 1.15R+)
      double effLockStartR = MathMax(InpProfitLockStartR, InpBreakevenR + 0.25);
      if(InpUseAIAutoExit && maxR >= effLockStartR)
      {
         double givebackRatio = (maxR >= 1.60) ? 0.25 : (InpProfitGivebackPct / 100.0);
         if(rNow >= 0.60 && (maxR - rNow) >= maxR * givebackRatio)
         {
            ClosePositionWithNote(ticket, "AI ปิดล็อกกำไรจากจุดสูงสุด", profit);
            continue;
         }
      }

      // Stagnation Exit: cut small loss early if held >= N bars with no progress to BE
      if(InpMaxHoldBarsNoProgress > 0 && tfSec > 0)
      {
         int heldBars = (int)((TimeCurrent() - openTime) / tfSec);
         bool atBE = (pType == POSITION_TYPE_BUY) ? (curSl >= openPx) : (curSl > 0.0 && curSl <= openPx);
         if(heldBars >= InpMaxHoldBarsNoProgress && !atBE && profit < 0.0)
         {
            ClosePositionWithNote(ticket, "ตัดขาดทุนเล็ก (ไม่วิ่ง 12 แท่ง)", profit);
            continue;
         }
      }

      if(curSl <= 0.0) continue;

      bool   isBuy        = (pType == POSITION_TYPE_BUY);
      double dir          = isBuy ? 1.0 : -1.0;
      double exitPx       = isBuy ? bid : ask;
      double curMove      = isBuy ? (bid - openPx) : (openPx - ask);
      double tpDist       = (isBuy && curTp > openPx) ? (curTp - openPx)
                            : ((!isBuy && curTp > 0.0 && curTp < openPx) ? (openPx - curTp) : 0.0);
      double minStopBuf   = MathMax(((double)SymbolInfoInteger(_Symbol, SYMBOL_TRADE_STOPS_LEVEL) + 3.0) * _Point, 5.0 * _Point);
      double slLimit      = NormalizeDouble(exitPx - dir * minStopBuf, _Digits);
      double halfRiskTrig = InpUseProfitTrapLadder ? MathMin(InpHalfRiskR, 0.55) : InpHalfRiskR;
      double beTrig       = InpUseProfitTrapLadder ? MathMin(InpBreakevenR, 0.75) : InpBreakevenR;
      bool   preNewsTrig  = (InpUseNewsFilter && InpNewsProtectOpenPos && g_news.pre_news_protect && rNow >= 0.40);
      double costOffPx    = (preNewsTrig || rNow >= beTrig) ? AQ_ComputePositionCostOffsetPrice(ticket, _Symbol, vol, swapV) : (3.0 * _Point);

      double bestSl = curSl;
      double cands[6];
      cands[0] = preNewsTrig ? NormalizeDouble(openPx + dir * costOffPx, _Digits) : 0.0;
      cands[1] = (rNow >= halfRiskTrig)
                 ? NormalizeDouble(openPx - dir * (InpUseProfitTrapLadder ? 0.45 : 0.50) * trueRisk, _Digits) : 0.0;
      cands[2] = (rNow >= beTrig)
                 ? NormalizeDouble(openPx + dir * (InpUseProfitTrapLadder ? MathMax(costOffPx, 0.08 * trueRisk) : costOffPx), _Digits) : 0.0;
      cands[3] = (InpUseProfitTrapLadder && rNow >= 0.90)
                 ? NormalizeDouble(openPx + dir * 0.50 * trueRisk, _Digits) : 0.0;
      cands[4] = (InpUseProfitTrapLadder && (rNow >= 1.05 || (tpDist > 0.0 && curMove >= 0.85 * tpDist && rNow >= 0.75)))
                 ? NormalizeDouble(openPx + dir * MathMax(0.65 * trueRisk, 0.65 * curMove), _Digits) : 0.0;
      cands[5] = (rNow >= InpTrailingStartR)
                 ? NormalizeDouble(exitPx - dir * InpTrailingAtrMult * atrVal, _Digits) : 0.0;

      for(int c = 0; c < 6; c++)
      {
         double cand = cands[c];
         if(cand <= 0.0) continue;
         bool tighter = isBuy ? (cand > bestSl + 2.0 * _Point && cand <= slLimit)
                              : (cand < bestSl - 2.0 * _Point && cand >= slLimit);
         if(tighter)
            bestSl = cand;
      }
      if((isBuy && bestSl > curSl + 2.0 * _Point) || (!isBuy && bestSl < curSl - 2.0 * _Point))
      {
         if(g_peaks[pIdx].last_sl_fail_ts == 0 || (TimeCurrent() - g_peaks[pIdx].last_sl_fail_ts) >= 5)
         {
            if(AQ_SafeModifyPositionSL(g_trade, ticket, _Symbol, pType, bestSl, curSl, curTp, 2))
               g_peaks[pIdx].last_sl_fail_ts = 0;
            else
               g_peaks[pIdx].last_sl_fail_ts = TimeCurrent();
         }
      }
   }
}

//+------------------------------------------------------------------+
//| On-Chart DPI-Aware Quantitative HUD Panel (Collapsed/Compact/Full)|
//+------------------------------------------------------------------+
void SetHudRow(const string name, int xPos, int yPos, const string text, color col, int fontSize = 9)
{
   long cid = ChartID();
   if(ObjectFind(cid, name) < 0)
   {
      ObjectCreate(cid, name, OBJ_LABEL, 0, 0, 0);
      ObjectSetInteger(cid, name, OBJPROP_CORNER, CORNER_LEFT_UPPER);
      ObjectSetInteger(cid, name, OBJPROP_ANCHOR, ANCHOR_LEFT_UPPER);
      ObjectSetInteger(cid, name, OBJPROP_SELECTABLE, false);
      ObjectSetInteger(cid, name, OBJPROP_BACK, false);
   }
   ObjectSetInteger(cid, name, OBJPROP_XDISTANCE, xPos);
   ObjectSetInteger(cid, name, OBJPROP_YDISTANCE, yPos);
   ObjectSetString(cid, name, OBJPROP_FONT, "Tahoma");
   ObjectSetInteger(cid, name, OBJPROP_FONTSIZE, fontSize);
   ObjectSetInteger(cid, name, OBJPROP_COLOR, col);
   ObjectSetString(cid, name, OBJPROP_TEXT, text);
}

void DeleteHudRowsFrom(int startIdx)
{
   long cid = ChartID();
   for(int k = startIdx; k <= 8; k++)
   {
      string nm = StringFormat("AQ_HUD_L%d", k);
      if(ObjectFind(cid, nm) >= 0)
         ObjectDelete(cid, nm);
   }
}

string FormatNextCandleCountdown()
{
   datetime barStart = iTime(_Symbol, PERIOD_CURRENT, 0);
   int tfSec = PeriodSeconds(PERIOD_CURRENT);
   if(barStart <= 0 || tfSec <= 0) return "--:--";
   int rem = (int)((barStart + tfSec) - TimeCurrent());
   if(rem < 0) rem = 0;
   return StringFormat("%02d:%02d", rem / 60, rem % 60);
}

string FormatShortApiStatus(const string rawStatus)
{
   if(StringFind(rawStatus, "Gemini:") == 0)
      return "Gemini OK";
   if(StringFind(rawStatus, "Groq:") == 0)
      return "Groq OK";
   return StringSubstr(rawStatus, 0, 20);
}

void UpdateChartHUD()
{
   long cid = ChartID();
   double dpi = MathMax(1.0, (double)TerminalInfoInteger(TERMINAL_SCREEN_DPI) / 96.0);
   long chartW = ChartGetInteger(cid, CHART_WIDTH_IN_PIXELS);
   long chartH = ChartGetInteger(cid, CHART_HEIGHT_IN_PIXELS);
   bool isCompact = (InpHudMode == HUD_COMPACT)
                 || (InpHudMode == HUD_AUTO && ((chartW > 0 && chartW < (long)MathRound(1020.0 * dpi))
                                             || (chartH > 0 && chartH < (long)MathRound(480.0 * dpi))));

   bool isDemo = (AccountInfoInteger(ACCOUNT_TRADE_MODE) != ACCOUNT_TRADE_MODE_REAL);
   bool algoOk = (TerminalInfoInteger(TERMINAL_TRADE_ALLOWED) != 0 && MQLInfoInteger(MQL_TRADE_ALLOWED) != 0);
   int symOpenCnt  = CountOpenBotPositions(_Symbol);
   int portOpenCnt = CountOpenBotPositions("");
   string symStr   = (InpMaxPositionsPerSymbol > 0) ? StringFormat("%d/%d", symOpenCnt, InpMaxPositionsPerSymbol) : IntegerToString(symOpenCnt);
   string portStr  = (InpMaxTotalPortfolioPos > 0)  ? StringFormat("%d/%d", portOpenCnt, InpMaxTotalPortfolioPos)  : IntegerToString(portOpenCnt);
   string posStr   = StringFormat("%s(รวม%s)", symStr, portStr);
   double riskScale = (InpLossStreakHalveRisk && g_consecutiveLosses > 0) ? 0.5 : 1.0;

   // Semantic 3-tier status accent strip
   color accentCol = C'75,85,99';
   if(!algoOk || (InpUseNewsFilter && g_news.block_entry)) accentCol = C'245,158,11';
   else if(symOpenCnt > 0)                                 accentCol = C'34,197,94';
   else if(g_lastPatDir != 0)                              accentCol = C'56,189,248';

   color patCol    = (g_lastPatDir > 0) ? C'34,197,94' : ((g_lastPatDir < 0) ? C'244,63,94' : C'156,163,175');
   color statusCol = (symOpenCnt > 0) ? C'34,197,94' : ((!algoOk || (InpUseNewsFilter && g_news.block_entry)) ? C'245,158,11' : C'250,204,21');

   int boxX    = (int)MathRound(10.0 * dpi);
   int boxY    = (int)MathRound(30.0 * dpi);
   int padTop  = (int)MathRound(8.0 * dpi);
   int rowH    = (int)MathRound(22.0 * dpi);
   int textX   = boxX + (int)MathRound(11.0 * dpi);
   int accentW = (int)MathRound(4.0 * dpi);
   int toggleW = (int)MathRound(20.0 * dpi);
   int toggleH = (int)MathRound(18.0 * dpi);

   int hudW = (int)MathRound(465.0 * dpi);
   int hudH = padTop * 2 + rowH * 7;
   if(g_hudCollapsed)
   {
      hudW = (int)MathRound(290.0 * dpi);
      hudH = (int)MathRound(28.0 * dpi);
   }
   else if(isCompact)
   {
      hudW = (int)MathRound(360.0 * dpi);
      hudH = padTop * 2 + rowH * 5;
   }
   if(chartW > 220)
      hudW = MathMin(hudW, (int)chartW - boxX - 10);

   if(ObjectFind(cid, "AQ_HUD_BG") < 0)
   {
      ObjectCreate(cid, "AQ_HUD_BG", OBJ_RECTANGLE_LABEL, 0, 0, 0);
      ObjectSetInteger(cid, "AQ_HUD_BG", OBJPROP_CORNER, CORNER_LEFT_UPPER);
      ObjectSetInteger(cid, "AQ_HUD_BG", OBJPROP_BORDER_TYPE, BORDER_FLAT);
      ObjectSetInteger(cid, "AQ_HUD_BG", OBJPROP_SELECTABLE, false);
      ObjectSetInteger(cid, "AQ_HUD_BG", OBJPROP_BACK, false);
   }
   ObjectSetInteger(cid, "AQ_HUD_BG", OBJPROP_XDISTANCE, boxX);
   ObjectSetInteger(cid, "AQ_HUD_BG", OBJPROP_YDISTANCE, boxY);
   ObjectSetInteger(cid, "AQ_HUD_BG", OBJPROP_XSIZE, hudW);
   ObjectSetInteger(cid, "AQ_HUD_BG", OBJPROP_YSIZE, hudH);
   ObjectSetInteger(cid, "AQ_HUD_BG", OBJPROP_BGCOLOR, C'15,17,22');
   ObjectSetInteger(cid, "AQ_HUD_BG", OBJPROP_COLOR, C'42,48,60');

   if(ObjectFind(cid, "AQ_HUD_ACCENT") < 0)
   {
      ObjectCreate(cid, "AQ_HUD_ACCENT", OBJ_RECTANGLE_LABEL, 0, 0, 0);
      ObjectSetInteger(cid, "AQ_HUD_ACCENT", OBJPROP_CORNER, CORNER_LEFT_UPPER);
      ObjectSetInteger(cid, "AQ_HUD_ACCENT", OBJPROP_BORDER_TYPE, BORDER_FLAT);
      ObjectSetInteger(cid, "AQ_HUD_ACCENT", OBJPROP_SELECTABLE, false);
      ObjectSetInteger(cid, "AQ_HUD_ACCENT", OBJPROP_BACK, false);
   }
   ObjectSetInteger(cid, "AQ_HUD_ACCENT", OBJPROP_XDISTANCE, boxX);
   ObjectSetInteger(cid, "AQ_HUD_ACCENT", OBJPROP_YDISTANCE, boxY);
   ObjectSetInteger(cid, "AQ_HUD_ACCENT", OBJPROP_XSIZE, accentW);
   ObjectSetInteger(cid, "AQ_HUD_ACCENT", OBJPROP_YSIZE, hudH);
   ObjectSetInteger(cid, "AQ_HUD_ACCENT", OBJPROP_BGCOLOR, accentCol);
   ObjectSetInteger(cid, "AQ_HUD_ACCENT", OBJPROP_COLOR, accentCol);

   if(ObjectFind(cid, "AQ_HUD_TOGGLE") < 0)
   {
      ObjectCreate(cid, "AQ_HUD_TOGGLE", OBJ_BUTTON, 0, 0, 0);
      ObjectSetInteger(cid, "AQ_HUD_TOGGLE", OBJPROP_CORNER, CORNER_LEFT_UPPER);
      ObjectSetInteger(cid, "AQ_HUD_TOGGLE", OBJPROP_SELECTABLE, false);
      ObjectSetInteger(cid, "AQ_HUD_TOGGLE", OBJPROP_BACK, false);
   }
   ObjectSetInteger(cid, "AQ_HUD_TOGGLE", OBJPROP_XDISTANCE, boxX + hudW - toggleW - (int)MathRound(5.0 * dpi));
   ObjectSetInteger(cid, "AQ_HUD_TOGGLE", OBJPROP_YDISTANCE, boxY + (int)MathRound(4.0 * dpi));
   ObjectSetInteger(cid, "AQ_HUD_TOGGLE", OBJPROP_XSIZE, toggleW);
   ObjectSetInteger(cid, "AQ_HUD_TOGGLE", OBJPROP_YSIZE, toggleH);
   ObjectSetString(cid,  "AQ_HUD_TOGGLE", OBJPROP_FONT, "Consolas");
   ObjectSetInteger(cid, "AQ_HUD_TOGGLE", OBJPROP_FONTSIZE, 9);
   ObjectSetInteger(cid, "AQ_HUD_TOGGLE", OBJPROP_BGCOLOR, C'26,30,38');
   ObjectSetInteger(cid, "AQ_HUD_TOGGLE", OBJPROP_BORDER_COLOR, C'60,68,82');
   ObjectSetInteger(cid, "AQ_HUD_TOGGLE", OBJPROP_COLOR, C'203,213,225');
   ObjectSetString(cid,  "AQ_HUD_TOGGLE", OBJPROP_TEXT, g_hudCollapsed ? "+" : "-");

   string shortApi = FormatShortApiStatus(g_lastApiStatus);
   if(g_hudCollapsed)
   {
      string c0 = StringSubstr(StringFormat("v5.17 %s %s | %s | ไม้ %s",
                               _Symbol, FormatTfName(Period()), FormatNextCandleCountdown(), posStr), 0, 32);
      SetHudRow("AQ_HUD_L0", textX, boxY + (int)MathRound(6.0 * dpi), c0, C'243,244,246', 9);
      DeleteHudRowsFrom(1);
   }
   else if(isCompact)
   {
      string k0 = StringSubstr(StringFormat("v5.17 %s %s | %s | ไม้ %s",
                               _Symbol, FormatTfName(Period()), FormatNextCandleCountdown(), posStr), 0, 38);
      string k1 = StringSubstr(StringFormat("%s | %s | ML %.1f%%",
                               algoOk ? "ON" : "OFF!", g_lastHtfDesc, g_lastMlWinProb * 100.0), 0, 42);
      string k2 = StringSubstr(g_lastPatternDesc, 0, 42);
      string k3 = StringSubstr(g_lastFilterDesc, 0, 42);
      string k4 = StringSubstr(StringFormat("Day %+.2f%% | %s | %s", GetDailyPnlPct(), shortApi, g_news.hud_summary), 0, 44);

      SetHudRow("AQ_HUD_L0", textX, boxY + padTop + rowH * 0, k0, C'243,244,246', 9);
      SetHudRow("AQ_HUD_L1", textX, boxY + padTop + rowH * 1, k1, algoOk ? C'156,163,175' : C'245,158,11', 9);
      SetHudRow("AQ_HUD_L2", textX, boxY + padTop + rowH * 2, k2, patCol, 9);
      SetHudRow("AQ_HUD_L3", textX, boxY + padTop + rowH * 3, k3, statusCol, 9);
      SetHudRow("AQ_HUD_L4", textX, boxY + padTop + rowH * 4, k4, (InpUseNewsFilter && g_news.block_entry) ? C'245,158,11' : C'139,147,161', 8);
      DeleteHudRowsFrom(5);
   }
   else
   {
      string l0 = StringSubstr(StringFormat("AuraQuant v5.17 | %s %s | %s",
                               _Symbol, FormatTfName(Period()), FormatNextCandleCountdown()), 0, 42);
      string l1 = StringSubstr(StringFormat("%s #%I64d | Eq $%.2f | Risk %.2f%%(x%.1f)",
                               isDemo ? "DEMO" : "LIVE",
                               AccountInfoInteger(ACCOUNT_LOGIN),
                               AccountInfoDouble(ACCOUNT_EQUITY),
                               InpBaseRiskPercent, riskScale), 0, 50);
      string l2 = StringSubstr(StringFormat("Day %+.2f%% | DD %.2f%% | ไม้ %s",
                               GetDailyPnlPct(), GetDrawdownPct(), posStr), 0, 50);
      string l3 = StringSubstr(StringFormat("Algo: %s | %s",
                               algoOk ? "ON พร้อมเทรด" : "OFF (กดAlgoสีเขียว)", g_lastHtfDesc), 0, 50);
      string l4 = StringSubstr(StringFormat("Pattern: %s", g_lastPatternDesc), 0, 50);
      string l5 = StringSubstr(StringFormat("ML %.1f%% | %s | %s",
                               g_lastMlWinProb * 100.0, g_lastAiGradeDesc, shortApi), 0, 50);
      string l6 = StringSubstr(StringFormat("สถานะ: %s | %s", g_lastFilterDesc, g_news.hud_summary), 0, 50);

      SetHudRow("AQ_HUD_L0", textX, boxY + padTop + rowH * 0, l0, C'243,244,246', 9);
      SetHudRow("AQ_HUD_L1", textX, boxY + padTop + rowH * 1, l1, C'156,163,175', 9);
      SetHudRow("AQ_HUD_L2", textX, boxY + padTop + rowH * 2, l2, C'203,213,225', 9);
      SetHudRow("AQ_HUD_L3", textX, boxY + padTop + rowH * 3, l3, algoOk ? C'34,197,94' : C'245,158,11', 9);
      SetHudRow("AQ_HUD_L4", textX, boxY + padTop + rowH * 4, l4, patCol, 9);
      SetHudRow("AQ_HUD_L5", textX, boxY + padTop + rowH * 5, l5, C'229,231,235', 9);
      SetHudRow("AQ_HUD_L6", textX, boxY + padTop + rowH * 6, l6, statusCol, 9);
      DeleteHudRowsFrom(7);
   }

   Comment("");
   ChartRedraw(cid);
}

//+------------------------------------------------------------------+
//| Lifecycle                                                        |
//+------------------------------------------------------------------+
int OnInit()
{
   g_trade.SetExpertMagicNumber(InpMagicNumber);
   g_trade.SetDeviationInPoints(25);
   g_htfPeriod  = GetHigherTimeframe(Period());
   g_htf2Period = GetMacroTimeframe(Period());

   g_hAtr    = iATR(_Symbol, PERIOD_CURRENT, 14);
   g_hAtr50  = iATR(_Symbol, PERIOD_CURRENT, 50);
   g_hEma20  = iMA(_Symbol, PERIOD_CURRENT, 20, 0, MODE_EMA, PRICE_CLOSE);
   g_hEma50  = iMA(_Symbol, PERIOD_CURRENT, 50, 0, MODE_EMA, PRICE_CLOSE);
   g_hEma200 = iMA(_Symbol, PERIOD_CURRENT, 200, 0, MODE_EMA, PRICE_CLOSE);
   g_hRsi    = iRSI(_Symbol, PERIOD_CURRENT, 14, PRICE_CLOSE);
   g_hMacd   = iMACD(_Symbol, PERIOD_CURRENT, 12, 26, 9, PRICE_CLOSE);
   g_hAdx    = iADX(_Symbol, PERIOD_CURRENT, 14);

   g_hHtfEma20  = iMA(_Symbol, g_htfPeriod, 20, 0, MODE_EMA, PRICE_CLOSE);
   g_hHtfEma50  = iMA(_Symbol, g_htfPeriod, 50, 0, MODE_EMA, PRICE_CLOSE);
   g_hHtfEma200 = iMA(_Symbol, g_htfPeriod, 200, 0, MODE_EMA, PRICE_CLOSE);
   g_hHtfAtr    = iATR(_Symbol, g_htfPeriod, 14);
   g_hHtfAdx    = iADX(_Symbol, g_htfPeriod, 14);

   g_hHtf2Ema20 = iMA(_Symbol, g_htf2Period, 20, 0, MODE_EMA, PRICE_CLOSE);
   g_hHtf2Ema50 = iMA(_Symbol, g_htf2Period, 50, 0, MODE_EMA, PRICE_CLOSE);
   g_hHtf2Atr   = iATR(_Symbol, g_htf2Period, 14);
   g_hHtf2Adx   = iADX(_Symbol, g_htf2Period, 14);

   g_hD1Ema20   = iMA(_Symbol, PERIOD_D1, 20, 0, MODE_EMA, PRICE_CLOSE);
   g_hD1Ema50   = iMA(_Symbol, PERIOD_D1, 50, 0, MODE_EMA, PRICE_CLOSE);
   g_hD1Atr     = iATR(_Symbol, PERIOD_D1, 14);
   g_hD1Adx     = iADX(_Symbol, PERIOD_D1, 14);

   if(g_hAtr == INVALID_HANDLE || g_hAtr50 == INVALID_HANDLE || g_hEma20 == INVALID_HANDLE ||
      g_hEma50 == INVALID_HANDLE || g_hEma200 == INVALID_HANDLE || g_hRsi == INVALID_HANDLE ||
      g_hMacd == INVALID_HANDLE || g_hAdx == INVALID_HANDLE || g_hHtfEma20 == INVALID_HANDLE ||
      g_hHtfEma50 == INVALID_HANDLE || g_hHtfEma200 == INVALID_HANDLE || g_hHtfAtr == INVALID_HANDLE ||
      g_hHtfAdx == INVALID_HANDLE || g_hHtf2Ema20 == INVALID_HANDLE || g_hHtf2Ema50 == INVALID_HANDLE ||
      g_hHtf2Atr == INVALID_HANDLE || g_hHtf2Adx == INVALID_HANDLE || g_hD1Ema20 == INVALID_HANDLE ||
      g_hD1Ema50 == INVALID_HANDLE || g_hD1Atr == INVALID_HANDLE || g_hD1Adx == INVALID_HANDLE)
   {
      Print("AuraQuant v5: Failed to initialize indicator handles");
      return INIT_FAILED;
   }

   if(InpAutoStyleChart)
      ApplyCleanChartStyle();

   g_effectiveApiKey = AQ_ResolveEffectiveApiKey(InpApiKey);
   if(InpApiProvider != API_NONE && StringLen(g_effectiveApiKey) > 4)
   {
      g_resolvedApiModel = AQ_ResolveApiModel(InpApiProvider, g_effectiveApiKey, InpApiModel, InpApiTimeoutMs, g_lastApiStatus);
      g_lastApiCallTime  = 0; // Allow immediate API check on the very first trading signal
      Print("AuraQuant v5.00 API Init: ", g_lastApiStatus);
   }
   else
   {
      g_resolvedApiModel = "";
      g_lastApiStatus    = (InpApiProvider == API_NONE) ? "ปิดอยู่ (โหมด LightGBM)" : "รอใส่ Key (ใช้ LightGBM ชั่วคราว)";
   }

   g_lastBarTime = 0;
   g_lastHeartbeatTs = 0;
   AQ_ApiCbInit(g_apiCb);
   AQ_InitNewsSnapshot(g_news);
   AQ_RefreshNewsSnapshot(g_news, _Symbol, InpUseNewsFilter, InpNewsBlockBeforeMin, InpNewsBlockAfterMin, 10, 60);
   AQ_InitHourlyTracker(g_hourlyChat, InpHourlyNoTradeMin, InpHourlyNoTradeChat);
   AQ_LoadBotRuntimeState(AccountInfoInteger(ACCOUNT_LOGIN), _Symbol, FormatTfName(Period()), InpMagicNumber,
                          GetUtcDayKey(), g_consecutiveLosses, g_lastLossBarTime, g_dayKey, g_dayStartEquity, g_peakEquity);
   UpdateEquityTrackers();
   RecoverOpenPositionsOnInit();
   if(InpEnableHeartbeat)
   {
      bool initAlgoOk = (TerminalInfoInteger(TERMINAL_TRADE_ALLOWED) != 0 && MQLInfoInteger(MQL_TRADE_ALLOWED) != 0);
      AQ_WriteHeartbeat(AccountInfoInteger(ACCOUNT_LOGIN), _Symbol, FormatTfName(Period()),
                        CountOpenBotPositions(_Symbol), initAlgoOk, "5.17", g_lastHeartbeatTs, true);
   }
   EventSetTimer(1);
   OnTick();
   PublishHourlyChatStatusNow(true);
   UpdateChartHUD();
   return INIT_SUCCEEDED;
}

void OnTimer()
{
   bool algoOkNow = (TerminalInfoInteger(TERMINAL_TRADE_ALLOWED) != 0 && MQLInfoInteger(MQL_TRADE_ALLOWED) != 0);
   int  symPosNow = CountOpenBotPositions(_Symbol);
   AQ_RefreshNewsSnapshot(g_news, _Symbol, InpUseNewsFilter, InpNewsBlockBeforeMin, InpNewsBlockAfterMin, 10, 60);
   AQ_OnTimerHourlyChat(g_hourlyChat,
                        InpHourlyNoTradeChat,
                        InpHourlyNoTradeMin,
                        _Symbol,
                        FormatTfName(Period()),
                        symPosNow,
                        algoOkNow,
                        (!InpAllowLiveAccount && AccountInfoInteger(ACCOUNT_TRADE_MODE) == ACCOUNT_TRADE_MODE_REAL),
                        (InpUseNewsFilter && g_news.block_entry),
                        g_news.nearest_high_desc);
   if(InpEnableHeartbeat)
   {
      AQ_WriteHeartbeat(AccountInfoInteger(ACCOUNT_LOGIN), _Symbol, FormatTfName(Period()),
                        symPosNow, algoOkNow, "5.17", g_lastHeartbeatTs, false);
   }
   UpdateChartHUD();
}

void OnChartEvent(const int id, const long &lparam, const double &dparam, const string &sparam)
{
   if(id == CHARTEVENT_OBJECT_CLICK && sparam == "AQ_HUD_TOGGLE")
   {
      g_hudCollapsed = !g_hudCollapsed;
      ObjectSetInteger(ChartID(), "AQ_HUD_TOGGLE", OBJPROP_STATE, false);
      UpdateChartHUD();
      return;
   }
   if(id == CHARTEVENT_CHART_CHANGE)
   {
      UpdateChartHUD();
   }
}

void OnDeinit(const int reason)
{
   EventKillTimer();
   AQ_SaveBotRuntimeState(AccountInfoInteger(ACCOUNT_LOGIN), _Symbol, FormatTfName(Period()), InpMagicNumber,
                          g_consecutiveLosses, g_lastLossBarTime, g_dayKey, g_dayStartEquity, g_peakEquity);
   AQ_OnDeinitHeartbeat(AccountInfoInteger(ACCOUNT_LOGIN), _Symbol, FormatTfName(Period()), reason);
   AQ_OnDeinitHourlyChat(_Symbol, FormatTfName(Period()), reason);
   ClearChartObjects();
   Comment("");
   if(g_hAtr       != INVALID_HANDLE) IndicatorRelease(g_hAtr);
   if(g_hAtr50     != INVALID_HANDLE) IndicatorRelease(g_hAtr50);
   if(g_hEma20     != INVALID_HANDLE) IndicatorRelease(g_hEma20);
   if(g_hEma50     != INVALID_HANDLE) IndicatorRelease(g_hEma50);
   if(g_hEma200    != INVALID_HANDLE) IndicatorRelease(g_hEma200);
   if(g_hRsi       != INVALID_HANDLE) IndicatorRelease(g_hRsi);
   if(g_hMacd      != INVALID_HANDLE) IndicatorRelease(g_hMacd);
   if(g_hAdx       != INVALID_HANDLE) IndicatorRelease(g_hAdx);
   if(g_hHtfEma20  != INVALID_HANDLE) IndicatorRelease(g_hHtfEma20);
   if(g_hHtfEma50  != INVALID_HANDLE) IndicatorRelease(g_hHtfEma50);
   if(g_hHtfEma200 != INVALID_HANDLE) IndicatorRelease(g_hHtfEma200);
   if(g_hHtfAtr    != INVALID_HANDLE) IndicatorRelease(g_hHtfAtr);
   if(g_hHtfAdx    != INVALID_HANDLE) IndicatorRelease(g_hHtfAdx);
   if(g_hHtf2Ema20 != INVALID_HANDLE) IndicatorRelease(g_hHtf2Ema20);
   if(g_hHtf2Ema50 != INVALID_HANDLE) IndicatorRelease(g_hHtf2Ema50);
   if(g_hHtf2Atr   != INVALID_HANDLE) IndicatorRelease(g_hHtf2Atr);
   if(g_hHtf2Adx   != INVALID_HANDLE) IndicatorRelease(g_hHtf2Adx);
   if(g_hD1Ema20   != INVALID_HANDLE) IndicatorRelease(g_hD1Ema20);
   if(g_hD1Ema50   != INVALID_HANDLE) IndicatorRelease(g_hD1Ema50);
   if(g_hD1Atr     != INVALID_HANDLE) IndicatorRelease(g_hD1Atr);
   if(g_hD1Adx     != INVALID_HANDLE) IndicatorRelease(g_hD1Adx);
}

void NotifyMobile(const string msg)
{
   if(!InpPushNotifyMobile) return;
   string safe = StringSubstr(msg, 0, 250);
   SendNotification(safe);
}

void OnTradeTransaction(const MqlTradeTransaction &trans, const MqlTradeRequest &request, const MqlTradeResult &result)
{
   if(trans.type == TRADE_TRANSACTION_DEAL_ADD && trans.deal > 0)
   {
      if(HistoryDealSelect(trans.deal))
      {
         long   entry   = HistoryDealGetInteger(trans.deal, DEAL_ENTRY);
         long   magic   = HistoryDealGetInteger(trans.deal, DEAL_MAGIC);
         string dealSym = HistoryDealGetString(trans.deal, DEAL_SYMBOL);
         double dealVol = HistoryDealGetDouble(trans.deal, DEAL_VOLUME);
         double netProfit = HistoryDealGetDouble(trans.deal, DEAL_PROFIT)
                          + HistoryDealGetDouble(trans.deal, DEAL_SWAP)
                          + HistoryDealGetDouble(trans.deal, DEAL_COMMISSION);

         if(entry == DEAL_ENTRY_OUT && magic == InpMagicNumber && dealSym == _Symbol)
         {
            if(netProfit < 0.0)
            {
               g_consecutiveLosses++;
               g_lastLossBarTime = iTime(_Symbol, PERIOD_CURRENT, 0);
            }
            else if(netProfit > 0.0)
            {
               g_consecutiveLosses = 0;
            }
            UpdateEquityTrackers();
            AQ_SaveBotRuntimeState(AccountInfoInteger(ACCOUNT_LOGIN), _Symbol, FormatTfName(Period()), InpMagicNumber,
                                   g_consecutiveLosses, g_lastLossBarTime, g_dayKey, g_dayStartEquity, g_peakEquity);
            NotifyMobile(StringFormat("AQ5 CLOSE %s %s (%.2f) | %+.2f$ | Day %+.2f%% | Eq $%.2f",
                                      dealSym,
                                      (netProfit >= 0.0 ? "WIN" : "LOSS"),
                                      dealVol,
                                      netProfit,
                                      GetDailyPnlPct(),
                                      AccountInfoDouble(ACCOUNT_EQUITY)));
         }
      }
   }
}

//+------------------------------------------------------------------+
//| Quantitative Context Helpers & Shared 39-Feature Builder          |
//+------------------------------------------------------------------+
double GetPatternGroupCode(const string patName)
{
   if(StringFind(patName, "Flag") >= 0 || StringFind(patName, "Triangle") >= 0 ||
      StringFind(patName, "Three Methods") >= 0 || StringFind(patName, "Soldiers") >= 0 ||
      StringFind(patName, "Crows") >= 0 || StringFind(patName, "Marubozu") >= 0) return 1.0;
   if(StringFind(patName, "Double") >= 0 || StringFind(patName, "Head") >= 0 || StringFind(patName, "Wedge") >= 0) return 2.0;
   if(StringFind(patName, "Sweep") >= 0) return 3.0;
   if(StringFind(patName, "Star") >= 0 || StringFind(patName, "Engulfing") >= 0 ||
      StringFind(patName, "Piercing") >= 0 || StringFind(patName, "Dark Cloud") >= 0) return 4.0;
   return 5.0;
}

double ComputeChop6(const MqlRates &rates[], int endIdx)
{
   int start = MathMax(0, endIdx - 5);
   double sumRange = 0.0;
   double hiMax = rates[start].high;
   double loMin = rates[start].low;
   for(int i = start; i <= endIdx; i++)
   {
      sumRange += MathMax(0.0, rates[i].high - rates[i].low);
      if(rates[i].high > hiMax) hiMax = rates[i].high;
      if(rates[i].low  < loMin) loMin = rates[i].low;
   }
   return sumRange / MathMax(hiMax - loMin, 1e-9);
}

void ComputeSmaStd20(const MqlRates &rates[], int endIdx, double &outSma, double &outStd)
{
   int start = MathMax(0, endIdx - 19);
   int cnt = (endIdx - start) + 1;
   double sum = 0.0;
   for(int i = start; i <= endIdx; i++)
      sum += rates[i].close;
   outSma = (cnt > 0) ? (sum / (double)cnt) : rates[endIdx].close;
   double sq = 0.0;
   for(int i = start; i <= endIdx; i++)
   {
      double d = rates[i].close - outSma;
      sq += d * d;
   }
   double denom = (cnt > 1) ? (double)(cnt - 1) : 1.0;
   outStd = MathMax(MathSqrt(sq / denom), 1e-9);
}

void ComputePrevDonchian20(const MqlRates &rates[], int endIdx, double &outHi, double &outLo)
{
   int prevEnd = MathMax(0, endIdx - 1);
   int start = MathMax(0, prevEnd - 19);
   outHi = rates[start].high;
   outLo = rates[start].low;
   for(int i = start + 1; i <= prevEnd; i++)
   {
      if(rates[i].high > outHi) outHi = rates[i].high;
      if(rates[i].low < outLo)  outLo = rates[i].low;
   }
}

void BuildClosedBarFeatures(int dir, double patConf, bool hasChart, bool dualAlign, bool isSweep, double patGroup,
                            int htf1Bias, double htf1Adx, double htf1Slope,
                            int htf2Bias, double htf2Adx, double htf2Slope,
                            int d1Bias, double d1Adx, double d1Slope,
                            double closePx, double openPx, double barHigh, double barLow,
                            double atrVal, double atrRegime,
                            const double &bE20[], double e50, double e200,
                            double rsiVal, double macdHist, double adxVal, double plusDi, double minusDi,
                            double er, double volRatio, double chop6, double bbZRaw, double donchRaw,
                            double ret3Raw, double ret8Raw,
                            const SRContext &sr, double estSlDist, double spreadPx,
                            datetime barTime, double &feats[])
{
   double barRange = MathMax(barHigh - barLow, 1e-9);
   double closePos = (closePx - barLow) / barRange;
   double dirClosePos = (dir > 0) ? closePos : (1.0 - closePos);
   double upperWick = barHigh - MathMax(openPx, closePx);
   double lowerWick = MathMin(openPx, closePx) - barLow;
   double rejWickRatio = (dir > 0) ? (lowerWick / barRange) : (upperWick / barRange);

   double distSup = (sr.nearest_support > 0.0) ? (MathAbs(closePx - sr.nearest_support) / atrVal) : 5.0;
   double distRes = (sr.nearest_resistance > 0.0) ? (MathAbs(sr.nearest_resistance - closePx) / atrVal) : 5.0;
   double distObstacle = (dir > 0) ? distRes : distSup;
   double distAlly     = (dir > 0) ? distSup : distRes;

   MqlDateTime barDt;
   TimeToStruct(barTime, barDt);
   double hourRad = 2.0 * M_PI * ((double)barDt.hour + (double)barDt.min / 60.0) / 24.0;

   ArrayResize(feats, 39);
   feats[0]  = patConf;
   feats[1]  = hasChart ? 1.0 : 0.0;
   feats[2]  = dualAlign ? 1.0 : 0.0;
   feats[3]  = isSweep ? 1.0 : 0.0;
   feats[4]  = patGroup;
   feats[5]  = (double)(dir * htf1Bias);
   feats[6]  = htf1Adx;
   feats[7]  = (double)dir * htf1Slope;
   feats[8]  = (double)(dir * htf2Bias);
   feats[9]  = htf2Adx;
   feats[10] = (double)dir * htf2Slope;
   feats[11] = (double)(dir * d1Bias);
   feats[12] = d1Adx;
   feats[13] = (double)dir * d1Slope;
   feats[14] = (double)dir * (closePx - bE20[0]) / atrVal;
   feats[15] = (double)dir * (closePx - e50) / atrVal;
   feats[16] = (double)dir * (closePx - e200) / atrVal;
   feats[17] = (double)dir * (bE20[0] - bE20[3]) / atrVal;
   feats[18] = (double)dir * macdHist / atrVal;
   feats[19] = (double)dir * (rsiVal - 50.0) / 50.0;
   feats[20] = adxVal;
   feats[21] = (double)dir * (plusDi - minusDi) / 50.0;
   feats[22] = er;
   feats[23] = atrRegime;
   feats[24] = MathMin(5.0, volRatio);
   feats[25] = dirClosePos;
   feats[26] = MathAbs(closePx - openPx) / atrVal;
   feats[27] = rejWickRatio;
   feats[28] = chop6;
   feats[29] = (double)dir * bbZRaw;
   feats[30] = (dir > 0) ? donchRaw : (1.0 - donchRaw);
   feats[31] = (double)dir * ret3Raw;
   feats[32] = (double)dir * ret8Raw;
   feats[33] = MathMin(5.0, distObstacle);
   feats[34] = MathMin(5.0, distAlly);
   feats[35] = estSlDist / atrVal;
   feats[36] = spreadPx / atrVal;
   feats[37] = MathSin(hourRad);
   feats[38] = MathCos(hourRad);
}

//+------------------------------------------------------------------+
//| Autonomous Closed-Bar AI Exit Evaluator (Profit Lock & Early Cut)|
//+------------------------------------------------------------------+
void EvaluateAIExitsOnClosedBar(const MqlRates &rates[], int lastIdx, const MqlRates &lastBar, double atrVal,
                                double atrRegime, const PatternSignal &chartPat, const PatternSignal &candlePat,
                                bool isSweepNow, int sweepDirNow,
                                const SRContext &sr,
                                int htf1Bias, double htf1Adx, double htf1Slope,
                                int htf2Bias, double htf2Adx, double htf2Slope,
                                int d1Bias, double d1Adx, double d1Slope,
                                const double &bE20[], double e50, double e200,
                                double rsiVal, double macdHist, double adxVal, double plusDi, double minusDi,
                                double er, double volRatio, double chop6, double bbZRaw, double donchRaw,
                                double ret3Raw, double ret8Raw, double spreadPx)
{
   if(!InpUseAIAutoExit || InpExitMgmtMode != EXIT_MODE_5STEP_LOCK) return;
   int tfSec = PeriodSeconds(PERIOD_CURRENT);
   int total = PositionsTotal();
   double barRange = MathMax(lastBar.high - lastBar.low, 1e-9);
   double upperWick = lastBar.high - MathMax(lastBar.open, lastBar.close);
   double lowerWick = MathMin(lastBar.open, lastBar.close) - lastBar.low;

   if(StringLen(g_effectiveApiKey) <= 4)
      g_effectiveApiKey = AQ_ResolveEffectiveApiKey(InpApiKey);
   bool canUseApi = (InpApiProvider != API_NONE && InpApiCheckExit && StringLen(g_effectiveApiKey) > 4);
   string recentCandles = "";
   int apiExitDecisionByDir[2] = {0, 0}; // idx 0 = SELL (-1), idx 1 = BUY (+1); 0=unasked, 1=HOLD, 2=CLOSE
   string apiExitReasonByDir[2] = {"", ""};

   for(int i = total - 1; i >= 0; i--)
   {
      ulong ticket = PositionGetTicket(i);
      if(ticket == 0) continue;
      if(PositionGetString(POSITION_SYMBOL) != _Symbol) continue;
      if(PositionGetInteger(POSITION_MAGIC) != InpMagicNumber) continue;

      long pType = PositionGetInteger(POSITION_TYPE);
      int posDir = (pType == POSITION_TYPE_BUY) ? 1 : -1;
      double openPx = PositionGetDouble(POSITION_PRICE_OPEN);
      double curSl  = PositionGetDouble(POSITION_SL);
      double profit = PositionGetDouble(POSITION_PROFIT);
      datetime openTime = (datetime)PositionGetInteger(POSITION_TIME);
      int heldBars = (tfSec > 0) ? (int)((TimeCurrent() - openTime) / tfSec) : 0;

      double fallbackRisk = (curSl > 0.0) ? MathAbs(openPx - curSl) : (InpSlAtrMult * atrVal);
      int pIdx = GetOrInitPeakIdx(ticket, fallbackRisk);
      double trueRisk = g_peaks[pIdx].init_risk;

      double bid = SymbolInfoDouble(_Symbol, SYMBOL_BID);
      double ask = SymbolInfoDouble(_Symbol, SYMBOL_ASK);
      double curR = ((posDir > 0) ? (bid - openPx) : (openPx - ask)) / trueRisk;

      // Live 3-Seed LightGBM probability oriented to this open position's direction
      double posFeats[];
      double alignedPatConf = 0.55;
      string alignedPatName = "Other";
      bool alignedChart = false, alignedDual = false;
      bool alignedSweep = (isSweepNow && sweepDirNow == posDir);
      if(chartPat.valid && chartPat.direction == posDir)
      {
         alignedPatConf = chartPat.confidence;
         alignedPatName = chartPat.name;
         alignedChart = true;
         if(candlePat.valid && candlePat.direction == posDir) alignedDual = true;
      }
      else if(alignedSweep)
      {
         alignedPatConf = 0.72;
         alignedPatName = "Liquidity Sweep";
         alignedChart = true;
         if(candlePat.valid && candlePat.direction == posDir) alignedDual = true;
      }
      else if(candlePat.valid && candlePat.direction == posDir)
      {
         alignedPatConf = candlePat.confidence;
         alignedPatName = candlePat.name;
      }
      BuildClosedBarFeatures(posDir, alignedPatConf, alignedChart, alignedDual, alignedSweep, GetPatternGroupCode(alignedPatName),
                             htf1Bias, htf1Adx, htf1Slope,
                             htf2Bias, htf2Adx, htf2Slope,
                             d1Bias, d1Adx, d1Slope,
                             lastBar.close, lastBar.open, lastBar.high, lastBar.low,
                             atrVal, atrRegime,
                             bE20, e50, e200, rsiVal, macdHist, adxVal, plusDi, minusDi,
                             er, volRatio, chop6, bbZRaw, donchRaw, ret3Raw, ret8Raw,
                             sr, trueRisk, spreadPx, lastBar.time, posFeats);
      double liveProb = AQ_PredictWinProb(posFeats);

      // 1. Opposing Reversal Pattern Exit
      bool oppChart  = (chartPat.valid  && chartPat.direction  == -posDir && chartPat.confidence  >= 0.62);
      bool oppCandle = (candlePat.valid && candlePat.direction == -posDir && candlePat.confidence >= 0.62);
      bool macdAgainst = (posDir > 0) ? (macdHist < 0.0) : (macdHist > 0.0);

      if(oppChart || oppCandle)
      {
         if(curR >= 0.65)
         {
            ClosePositionWithNote(ticket, "AI ปิดล็อกกำไร: เจอรูปแบบกลับตัว", profit);
            continue;
         }
         if(heldBars >= InpMinBarsBeforeAiCut && curR <= -0.35 && macdAgainst)
         {
            ClosePositionWithNote(ticket, "AI ตัดขาดทุนไว: กลับตัวสวนทาง", profit);
            continue;
         }
      }

      // 2. S/R Wall Rejection Exit (take profit cleanly at opposing S/R barrier)
      if(curR >= 0.80)
      {
         if(posDir > 0 && sr.nearest_resistance > openPx && MathAbs(lastBar.high - sr.nearest_resistance) <= 0.35 * atrVal && upperWick >= 0.40 * barRange)
         {
            ClosePositionWithNote(ticket, "AI ปิดทำกำไรชนแนวต้าน", profit);
            continue;
         }
         if(posDir < 0 && sr.nearest_support > 0.0 && sr.nearest_support < openPx && MathAbs(lastBar.low - sr.nearest_support) <= 0.35 * atrVal && lowerWick >= 0.40 * barRange)
         {
            ClosePositionWithNote(ticket, "AI ปิดทำกำไรชนแนวรับ", profit);
            continue;
         }
      }

      // 3. LightGBM Exhaustion / Thesis-Break Exit
      if(heldBars >= InpMinBarsBeforeAiCut)
      {
         bool rsiExhausted = (posDir > 0) ? (rsiVal >= 72.0) : (rsiVal <= 28.0);
         if(curR >= 0.70 && liveProb < (InpAiExitProbCut + 0.02) && (rsiExhausted || macdAgainst))
         {
            ClosePositionWithNote(ticket, "AI ปิดล็อกกำไร: แรงส่งแผ่ว", profit);
            continue;
         }
         bool brokeEma20Against = (posDir > 0) ? (lastBar.close < bE20[0]) : (lastBar.close > bE20[0]);
         if(curR <= -0.40 && liveProb < InpAiExitProbCut && brokeEma20Against)
         {
            ClosePositionWithNote(ticket, "AI ตัดขาดทุนไว: โครงสร้างเสีย", profit);
            continue;
         }
      }

      // 4. External LLM API Autonomous Exit Gate (with Circuit Breaker)
      int exitCbRem = 0;
      bool exitCbOpen = AQ_ApiCbIsOpen(g_apiCb, AccountInfoInteger(ACCOUNT_LOGIN), TimeCurrent(), exitCbRem);
      if(canUseApi && !exitCbOpen && (curR >= 0.85 || (heldBars >= InpMinBarsBeforeAiCut && curR <= -0.25) || oppChart || (oppCandle && (curR >= 0.65 || curR <= -0.25)) || (InpUseNewsFilter && g_news.pre_news_protect && curR >= 0.35)))
      {
         int dirIdx = (posDir > 0) ? 1 : 0;
         if(apiExitDecisionByDir[dirIdx] == 0 && (TimeCurrent() - g_lastApiCallTime) >= InpApiMinCooldownSec)
         {
            if(StringLen(recentCandles) == 0)
               recentCandles = AQ_BuildRecentCandlesText(rates, lastIdx, 12, _Digits);

            int oppDir = (oppChart) ? chartPat.direction : ((oppCandle) ? candlePat.direction : 0);
            string oppName = (oppChart) ? chartPat.name : ((oppCandle) ? candlePat.name : "None");
            double distResAtr = (sr.nearest_resistance > 0.0) ? ((sr.nearest_resistance - lastBar.close) / MathMax(atrVal, 1e-9)) : 5.0;
            double distSupAtr = (sr.nearest_support > 0.0) ? ((lastBar.close - sr.nearest_support) / MathMax(atrVal, 1e-9)) : 5.0;

            AQ_ApiStaggerJitter(AccountInfoInteger(ACCOUNT_LOGIN), _Symbol, 2);
            ApiExitVerdict exitV = AQ_AskApiExitDecision(InpApiProvider, g_effectiveApiKey, g_resolvedApiModel, InpApiModel,
                                                         InpApiTimeoutMs, _Symbol, FormatTfName(Period()),
                                                         posDir, curR, g_peaks[pIdx].max_r, heldBars,
                                                         liveProb, oppDir, oppName,
                                                         rsiVal, macdHist, distResAtr, distSupAtr, recentCandles, g_news.llm_brief);
            g_lastApiCallTime = TimeCurrent();
            if(StringLen(exitV.status_text) > 0)
               g_lastApiStatus = exitV.status_text;

            if(exitV.api_error)
            {
               AQ_ApiCbRecordFailure(g_apiCb, AccountInfoInteger(ACCOUNT_LOGIN), TimeCurrent(),
                                     InpApiCbFailLimit, InpApiCbCooldownMin, exitV.status_text);
            }
            else if(exitV.called)
            {
               AQ_ApiCbRecordSuccess(g_apiCb, AccountInfoInteger(ACCOUNT_LOGIN));
               if(exitV.should_close)
               {
                  apiExitDecisionByDir[dirIdx] = 2;
                  apiExitReasonByDir[dirIdx]   = exitV.reason;
               }
               else
               {
                  apiExitDecisionByDir[dirIdx] = 1;
               }
            }
         }

         if(apiExitDecisionByDir[dirIdx] == 2)
         {
            ClosePositionWithNote(ticket, "API ปิดออเดอร์: " + apiExitReasonByDir[dirIdx], profit);
            continue;
         }
      }
   }
}

//+------------------------------------------------------------------+
//| Hourly Chat & Main Tick Evaluation                               |
//+------------------------------------------------------------------+
void PublishHourlyChatStatusNow(const bool forceWrite = true)
{
   AQ_PublishHourlyStatus(g_hourlyChat,
                          _Symbol,
                          FormatTfName(Period()),
                          CountOpenBotPositions(_Symbol),
                          (TerminalInfoInteger(TERMINAL_TRADE_ALLOWED) != 0 && MQLInfoInteger(MQL_TRADE_ALLOWED) != 0),
                          (!InpAllowLiveAccount && AccountInfoInteger(ACCOUNT_TRADE_MODE) == ACCOUNT_TRADE_MODE_REAL),
                          (InpUseNewsFilter && g_news.block_entry),
                          g_news.nearest_high_desc,
                          forceWrite);
}

void FinishNoTradeBar(const int priority,
                      const string reasonDesc,
                      const string patDesc = "",
                      const double mlProb = 0.0)
{
   g_lastFilterDesc = reasonDesc;
   AQ_RecordNoTradeBar(g_hourlyChat, priority, reasonDesc, patDesc, mlProb, g_lastHtfDesc, g_news.hud_summary);
   PublishHourlyChatStatusNow(true);
   UpdateChartHUD();
}

void OnTick()
{
   g_hourlyChat.ticks_seen++;
   UpdateEquityTrackers();
   AQ_RefreshNewsSnapshot(g_news, _Symbol, InpUseNewsFilter, InpNewsBlockBeforeMin, InpNewsBlockAfterMin, 10, 60);

   double atrBuf[]; ArraySetAsSeries(atrBuf, true);
   double curAtr = (CopyBuffer(g_hAtr, 0, 1, 1, atrBuf) == 1) ? atrBuf[0] : 0.0;
   ManageOpenPositions(curAtr);

   datetime curBarTime = iTime(_Symbol, PERIOD_CURRENT, 0);
   if(curBarTime == 0 || curBarTime == g_lastBarTime)
      return;
   g_lastBarTime = curBarTime;

   MqlRates rates[]; ArraySetAsSeries(rates, false);
   int copied = CopyRates(_Symbol, PERIOD_CURRENT, 1, 220, rates);
   if(copied < 60)
   {
      FinishNoTradeBar(1, "รอข้อมูลแท่งเทียนครบ 60 แท่ง");
      return;
   }

   double bAtr[], bAtr50[], bE20[], bE50[], bE200[], bRsi[], bMacdM[], bMacdS[], bAdx[], bPlus[], bMinus[];
   double hE20[], hE50[], hE200[], hAtr[], hAdx[];
   double h2E20[], h2E50[], h2Atr[], h2Adx[];
   double d1E20[], d1E50[], d1Atr[], d1Adx[];
   ArraySetAsSeries(bAtr, true); ArraySetAsSeries(bAtr50, true);
   ArraySetAsSeries(bE20, true); ArraySetAsSeries(bE50, true); ArraySetAsSeries(bE200, true);
   ArraySetAsSeries(bRsi, true); ArraySetAsSeries(bMacdM, true); ArraySetAsSeries(bMacdS, true);
   ArraySetAsSeries(bAdx, true); ArraySetAsSeries(bPlus, true); ArraySetAsSeries(bMinus, true);
   ArraySetAsSeries(hE20, true); ArraySetAsSeries(hE50, true); ArraySetAsSeries(hE200, true);
   ArraySetAsSeries(hAtr, true); ArraySetAsSeries(hAdx, true);
   ArraySetAsSeries(h2E20, true); ArraySetAsSeries(h2E50, true);
   ArraySetAsSeries(h2Atr, true); ArraySetAsSeries(h2Adx, true);
   ArraySetAsSeries(d1E20, true); ArraySetAsSeries(d1E50, true);
   ArraySetAsSeries(d1Atr, true); ArraySetAsSeries(d1Adx, true);

   // CopyBuffer with count=4 on EMA20 so bE20[3] gives 3-bar slope cleanly
   if(CopyBuffer(g_hAtr,       0, 1, 1, bAtr)   != 1 ||
      CopyBuffer(g_hAtr50,     0, 1, 1, bAtr50) != 1 ||
      CopyBuffer(g_hEma20,     0, 1, 4, bE20)   != 4 ||
      CopyBuffer(g_hEma50,     0, 1, 1, bE50)   != 1 ||
      CopyBuffer(g_hEma200,    0, 1, 1, bE200)  != 1 ||
      CopyBuffer(g_hRsi,       0, 1, 1, bRsi)   != 1 ||
      CopyBuffer(g_hMacd,      0, 1, 1, bMacdM) != 1 ||
      CopyBuffer(g_hMacd,      1, 1, 1, bMacdS) != 1 ||
      CopyBuffer(g_hAdx,       0, 1, 1, bAdx)   != 1 ||
      CopyBuffer(g_hAdx,       1, 1, 1, bPlus)  != 1 ||
      CopyBuffer(g_hAdx,       2, 1, 1, bMinus) != 1 ||
      CopyBuffer(g_hHtfEma20,  0, 1, 1, hE20)   != 1 ||
      CopyBuffer(g_hHtfEma50,  0, 1, 1, hE50)   != 1 ||
      CopyBuffer(g_hHtfEma200, 0, 1, 1, hE200)  != 1 ||
      CopyBuffer(g_hHtfAtr,    0, 1, 1, hAtr)   != 1 ||
      CopyBuffer(g_hHtfAdx,    0, 1, 1, hAdx)   != 1 ||
      CopyBuffer(g_hHtf2Ema20, 0, 1, 1, h2E20)  != 1 ||
      CopyBuffer(g_hHtf2Ema50, 0, 1, 1, h2E50)  != 1 ||
      CopyBuffer(g_hHtf2Atr,   0, 1, 1, h2Atr)  != 1 ||
      CopyBuffer(g_hHtf2Adx,   0, 1, 1, h2Adx)  != 1 ||
      CopyBuffer(g_hD1Ema20,   0, 1, 1, d1E20)  != 1 ||
      CopyBuffer(g_hD1Ema50,   0, 1, 1, d1E50)  != 1 ||
      CopyBuffer(g_hD1Atr,     0, 1, 1, d1Atr)  != 1 ||
      CopyBuffer(g_hD1Adx,     0, 1, 1, d1Adx)  != 1)
   {
      FinishNoTradeBar(1, "กำลังโหลดข้อมูลอินดิเคเตอร์ HTF/D1...");
      return;
   }

   double atrVal    = MathMax(bAtr[0], 10.0 * _Point);
   double atrRegime = atrVal / MathMax(bAtr50[0], 1e-9);
   int    lastIdx   = copied - 1;
   double closePx   = rates[lastIdx].close;
   double openPx    = rates[lastIdx].open;
   double barRange  = rates[lastIdx].high - rates[lastIdx].low;

   double ask = SymbolInfoDouble(_Symbol, SYMBOL_ASK);
   double bid = SymbolInfoDouble(_Symbol, SYMBOL_BID);
   double spreadPx = MathMax(ask - bid, 2.0 * _Point);
   double spreadAtrRatio = spreadPx / atrVal;

   //--- Higher Timeframe 1, Macro HTF2, and Daily D1 Macro Biases
   int htf1Bias = 0;
   if(closePx > hE50[0] && hE20[0] > hE50[0])      htf1Bias = 1;
   else if(closePx < hE50[0] && hE20[0] < hE50[0]) htf1Bias = -1;
   double htf1Slope = (hE20[0] - hE50[0]) / MathMax(hAtr[0], 1e-9);

   int htf2Bias = 0;
   if(closePx > h2E50[0] && h2E20[0] > h2E50[0])      htf2Bias = 1;
   else if(closePx < h2E50[0] && h2E20[0] < h2E50[0]) htf2Bias = -1;
   double htf2Slope = (h2E20[0] - h2E50[0]) / MathMax(h2Atr[0], 1e-9);

   int d1Bias = 0;
   if(closePx > d1E50[0] && d1E20[0] > d1E50[0])      d1Bias = 1;
   else if(closePx < d1E50[0] && d1E20[0] < d1E50[0]) d1Bias = -1;
   double d1Slope = (d1E20[0] - d1E50[0]) / MathMax(d1Atr[0], 1e-9);
   bool htfStrong = (hAdx[0] >= 22.0);

   g_lastHtfDesc = StringFormat("%s:%s %s:%s D1:%s",
                                FormatTfName(g_htfPeriod),  (htf1Bias > 0 ? "UP" : (htf1Bias < 0 ? "DN" : "FL")),
                                FormatTfName(g_htf2Period), (htf2Bias > 0 ? "UP" : (htf2Bias < 0 ? "DN" : "FL")),
                                (d1Bias > 0 ? "UP" : (d1Bias < 0 ? "DN" : "FL")));

   //--- Causal Pivots, S/R Zones, Liquidity Sweep & Dual Pattern Scan
   CausalPivot pivots[];
   DetectCausalPivots(rates, copied, 3, 2, pivots);
   SRContext sr = ComputeSRContext(pivots, closePx, atrVal);

   PatternSignal chartPat, candlePat;
   bool candleIndecision = false;
   string candleIndecisionName = "";
   bool candleIsReversal = false;
   ScanAllPatternsOnClosedBars(rates, copied, pivots, atrVal, sr.nearest_support, sr.nearest_resistance,
                               chartPat, candlePat, candleIndecision, candleIndecisionName, candleIsReversal);

   double sma20 = closePx, std20 = atrVal, hh20 = rates[lastIdx].high, ll20 = rates[lastIdx].low;
   ComputeSmaStd20(rates, lastIdx, sma20, std20);
   ComputePrevDonchian20(rates, lastIdx, hh20, ll20);

   double bbZRaw   = (closePx - sma20) / MathMax(std20, 1e-9);
   double donchRaw = (closePx - ll20) / MathMax(hh20 - ll20, 1e-9);
   double ret3Raw  = (closePx - rates[MathMax(0, lastIdx - 3)].close) / atrVal;
   double ret8Raw  = (closePx - rates[MathMax(0, lastIdx - 8)].close) / atrVal;

   int sweepDir = 0;
   if(rates[lastIdx].low < ll20 && closePx > ll20 && closePx > openPx)       sweepDir = 1;
   else if(rates[lastIdx].high > hh20 && closePx < hh20 && closePx < openPx) sweepDir = -1;

   double er = ComputeEfficiencyRatio(rates, lastIdx, 14);
   double volRatio = ComputeVolumeRatio(rates, lastIdx, 20);
   double chop6 = ComputeChop6(rates, lastIdx);
   double macdHist = bMacdM[0] - bMacdS[0];

   //--- Evaluate Autonomous AI Exits on open positions BEFORE checking new entries
   EvaluateAIExitsOnClosedBar(rates, lastIdx, rates[lastIdx], atrVal, atrRegime, chartPat, candlePat,
                              (sweepDir != 0), sweepDir, sr,
                              htf1Bias, hAdx[0], htf1Slope,
                              htf2Bias, h2Adx[0], htf2Slope,
                              d1Bias, d1Adx[0], d1Slope,
                              bE20, bE50[0], bE200[0],
                              bRsi[0], macdHist, bAdx[0], bPlus[0], bMinus[0],
                              er, volRatio, chop6, bbZRaw, donchRaw, ret3Raw, ret8Raw, spreadPx);

   if(chartPat.valid && candlePat.valid && chartPat.direction != candlePat.direction &&
      chartPat.confidence >= InpMinPatternConf && candlePat.confidence >= InpMinPatternConf)
   {
      ClearPatternObjects();
      g_lastPatDir = 0;
      g_lastMlWinProb = 0.50;
      g_lastAiScore = 0.0;
      g_lastPatternDesc = StringFormat("ขัดแย้ง: %s vs %s", chartPat.name, candlePat.name);
      g_lastAiGradeDesc = "Grade C -> รอ";
      FinishNoTradeBar(3, "รูปแบบกราฟและแท่งเทียนสวนทางกัน", g_lastPatternDesc);
      return;
   }

   // Deduplicate consecutive identical chart-pattern signals so bot doesn't chase late bars
   string curPatKey = "";
   if(chartPat.valid && chartPat.has_line1)
      curPatKey = chartPat.name + "_" + IntegerToString(chartPat.direction) + "_" + IntegerToString((long)chartPat.l1_t2);

   if(!chartPat.valid && !candlePat.valid && sweepDir == 0)
      g_lastChartPatKey = "";
   else if(chartPat.valid && curPatKey != "" && curPatKey == g_lastChartPatKey)
      chartPat.valid = false;
   else if(curPatKey != "")
      g_lastChartPatKey = curPatKey;

   PatternSignal primaryPat;
   InitEmptySignal(primaryPat);
   bool dualAligned = false;
   bool hasChartPat = chartPat.valid;
   bool isSweep = false;

   if(chartPat.valid)
   {
      primaryPat = chartPat;
      if(candlePat.valid && candlePat.direction == chartPat.direction)
      {
         primaryPat.confidence = MathMin(0.96, primaryPat.confidence + 0.10);
         primaryPat.name = chartPat.name + " + " + candlePat.name;
         dualAligned = true;
      }
      if(sweepDir == primaryPat.direction)
      {
         primaryPat.confidence = MathMin(0.96, primaryPat.confidence + 0.08);
         primaryPat.name = primaryPat.name + " [Sweep]";
         isSweep = true;
      }
   }
   else if(sweepDir != 0)
   {
      primaryPat.valid = true;
      primaryPat.direction = sweepDir;
      primaryPat.is_major_reversal = false;
      primaryPat.name = "Liquidity Sweep";
      primaryPat.confidence = 0.72;
      primaryPat.invalidation = (sweepDir > 0) ? (rates[lastIdx].low - 0.35 * atrVal) : (rates[lastIdx].high + 0.35 * atrVal);
      hasChartPat = true;
      isSweep = true;
      if(candlePat.valid && candlePat.direction == sweepDir)
      {
         primaryPat.confidence = MathMin(0.96, primaryPat.confidence + 0.10);
         primaryPat.name = "Liquidity Sweep + " + candlePat.name;
         dualAligned = true;
      }
   }
   else if(candlePat.valid)
   {
      primaryPat = candlePat;
   }

   if(!primaryPat.valid || primaryPat.direction == 0)
   {
      DrawPatternOnChart(primaryPat, sr, rates[lastIdx].time, rates[lastIdx].low, rates[lastIdx].high, atrVal);
      g_lastPatDir = 0;
      g_lastMlWinProb = 0.50;
      g_lastAiScore = 0.0;
      g_lastAiGradeDesc = "Grade - -> รอ";
      if(candleIndecision && StringLen(candleIndecisionName) > 0)
      {
         g_lastPatternDesc = StringFormat("แท่งลังเล: %s (รอ Breakout)", candleIndecisionName);
         FinishNoTradeBar(2, StringFormat("แท่งลังเล (%s) — ห้ามเข้าสวน", candleIndecisionName));
      }
      else
      {
         g_lastPatternDesc = "ยังไม่พบสัญญาณใหม่ (HOLD)";
         FinishNoTradeBar(2, "รอรูปร่างกราฟหรือ Sweep ใหม่");
      }
      return;
   }

   bool atKeyZone = false;
   string locationTag = AQ_EvaluateLocationContext(primaryPat.direction, closePx, rates[lastIdx].low, rates[lastIdx].high,
                                                   atrVal, sr.nearest_support, sr.nearest_resistance, bE20[0], bE50[0],
                                                   hasChartPat, isSweep, atKeyZone);
   bool midRangePenalized = false;
   if(InpUsePriceActionZones && !hasChartPat && !isSweep && candleIsReversal && !atKeyZone)
   {
      primaryPat.confidence = MathMax(0.40, primaryPat.confidence - 0.08);
      midRangePenalized = true;
   }

   DrawPatternOnChart(primaryPat, sr, rates[lastIdx].time, rates[lastIdx].low, rates[lastIdx].high, atrVal);
   g_lastPatDir = primaryPat.direction;
   g_lastPatternDesc = StringFormat("%s (%s %.0f%%)",
                                    primaryPat.name,
                                    (primaryPat.direction > 0) ? "BUY" : "SELL",
                                    primaryPat.confidence * 100.0);

   //--- Build Exact 34-Feature Vector Matching 3-Seed Bagged LightGBM Trainer
   double closePos = (barRange > 1e-9) ? ((closePx - rates[lastIdx].low) / barRange) : 0.5;
   double dirClosePos = (primaryPat.direction > 0) ? closePos : (1.0 - closePos);

   double distSup = (sr.nearest_support > 0.0) ? (MathAbs(closePx - sr.nearest_support) / atrVal) : 5.0;
   double distRes = (sr.nearest_resistance > 0.0) ? (MathAbs(sr.nearest_resistance - closePx) / atrVal) : 5.0;
   double distAlly = (primaryPat.direction > 0) ? distSup : distRes;

   double minStopDist = (double)SymbolInfoInteger(_Symbol, SYMBOL_TRADE_STOPS_LEVEL) * _Point;
   double minSl = MathMax(MathMax(InpMinSlAtr * atrVal, 4.0 * spreadPx), minStopDist * 1.2);
   double maxSl = MathMax(minSl, InpMaxSlAtr * atrVal);
   double rawSlDist = (primaryPat.direction > 0) ? (closePx - primaryPat.invalidation) : (primaryPat.invalidation - closePx);
   if(rawSlDist <= 0.0) rawSlDist = InpSlAtrMult * atrVal;
   double estSlDist = MathMax(minSl, MathMin(maxSl, rawSlDist));

   double feats[];
   BuildClosedBarFeatures(primaryPat.direction, primaryPat.confidence, hasChartPat, dualAligned, isSweep, GetPatternGroupCode(primaryPat.name),
                          htf1Bias, hAdx[0], htf1Slope,
                          htf2Bias, h2Adx[0], htf2Slope,
                          d1Bias, d1Adx[0], d1Slope,
                          closePx, openPx, rates[lastIdx].high, rates[lastIdx].low,
                          atrVal, atrRegime,
                          bE20, bE50[0], bE200[0], bRsi[0], macdHist, bAdx[0], bPlus[0], bMinus[0],
                          er, volRatio, chop6, bbZRaw, donchRaw, ret3Raw, ret8Raw,
                          sr, estSlDist, spreadPx, rates[lastIdx].time, feats);

   //--- Real MT5-Trained 5-Seed Bagged LightGBM Probability + Rule Confluence Score
   double mlWinProb = AQ_PredictWinProb(feats);
   g_lastMlWinProb = mlWinProb;

   double ruleScore = primaryPat.confidence * 0.38 + (dualAligned ? 0.10 : 0.0) + (isSweep ? 0.06 : 0.0);
   if(htf1Bias == primaryPat.direction && htf2Bias == primaryPat.direction)
      ruleScore += htfStrong ? 0.22 : 0.18;
   else if(htf1Bias == primaryPat.direction)
      ruleScore += 0.12;
   else if(htf1Bias == 0 && htf2Bias == 0)
      ruleScore += 0.05;
   if(d1Bias == primaryPat.direction)
      ruleScore += 0.06;
   if(primaryPat.direction > 0)
   {
      if(closePx > bE20[0]) ruleScore += 0.04;
      if(bE20[0] > bE50[0]) ruleScore += 0.03;
      if(closePx > bE200[0]) ruleScore += 0.03;
      if(macdHist > 0.0) ruleScore += 0.04;
      if(bRsi[0] >= 35.0 && bRsi[0] <= 70.0) ruleScore += 0.03;
      if(bAdx[0] >= 16.0 && bPlus[0] > bMinus[0]) ruleScore += 0.03;
   }
   else
   {
      if(closePx < bE20[0]) ruleScore += 0.04;
      if(bE20[0] < bE50[0]) ruleScore += 0.03;
      if(closePx < bE200[0]) ruleScore += 0.03;
      if(macdHist < 0.0) ruleScore += 0.04;
      if(bRsi[0] >= 30.0 && bRsi[0] <= 65.0) ruleScore += 0.03;
      if(bAdx[0] >= 16.0 && bMinus[0] > bPlus[0]) ruleScore += 0.03;
   }
   if(distAlly <= 0.90) ruleScore += 0.06;
   if(volRatio >= 1.15) ruleScore += 0.04;
   if(dirClosePos >= 0.55) ruleScore += 0.04;
   ruleScore = MathMin(0.98, ruleScore);

   double aiScore = MathMin(0.98, 0.65 * mlWinProb + 0.35 * ruleScore);
   g_lastAiScore = aiScore;

   int symOpenCnt  = CountOpenBotPositions(_Symbol);
   int portOpenCnt = CountOpenBotPositions("");
   int symSlots    = (InpMaxPositionsPerSymbol > 0) ? MathMax(0, InpMaxPositionsPerSymbol - symOpenCnt) : 999;
   int portSlots   = (InpMaxTotalPortfolioPos > 0)  ? MathMax(0, InpMaxTotalPortfolioPos - portOpenCnt)  : 999;
   int remainingSlots = MathMin(symSlots, portSlots);

   double streakMult   = (InpLossStreakHalveRisk && g_consecutiveLosses > 0) ? 0.50 : 1.0;
   double portLoadMult = (portOpenCnt >= 8) ? 0.50 : ((portOpenCnt >= 5) ? 0.70 : ((portOpenCnt >= 3) ? 0.85 : 1.0));
   if(portOpenCnt >= 6 && remainingSlots > 2)
      remainingSlots = 2; // Scale per-signal tranches gracefully when many trades are already open
   double effectiveMult = streakMult * portLoadMult;
   bool eliteConfluence = (hasChartPat || dualAligned || isSweep);
   TranchePlan plan = BuildTranchePlan(aiScore, mlWinProb, remainingSlots, effectiveMult, eliteConfluence);
   g_lastAiGradeDesc = StringFormat("Grade %s -> %s",
                                    plan.grade,
                                    (plan.count > 0) ? StringFormat("ลง %d ไม้ (%.2f%%)", plan.count, plan.total_risk_pct) : "รอ");

   //--- Strict Guardrails
   if(!InpAllowLiveAccount && AccountInfoInteger(ACCOUNT_TRADE_MODE) == ACCOUNT_TRADE_MODE_REAL)
   {
      FinishNoTradeBar(5, "บล็อกบัญชีจริง (Demo-First Safety)", primaryPat.name, mlWinProb);
      return;
   }
   if(TerminalInfoInteger(TERMINAL_TRADE_ALLOWED) == 0 || MQLInfoInteger(MQL_TRADE_ALLOWED) == 0)
   {
      FinishNoTradeBar(5, "ปุ่ม Algo Trading ใน MT5 ยังปิดอยู่", primaryPat.name, mlWinProb);
      return;
   }
   if(!InpPythonSyncMode && barRange > 4.5 * atrVal)
   {
      FinishNoTradeBar(4, "ข้ามแท่งผันผวนแรง (> 4.5x ATR)", primaryPat.name, mlWinProb);
      return;
   }
   if(primaryPat.confidence < InpMinPatternConf)
   {
      string confReason = midRangePenalized
                          ? "แท่งกลับตัวลอยกลางทาง (ไม่ติดโซนสำคัญ)"
                          : StringFormat("Pattern Conf ต่ำ (%.0f%% < %.0f%%)", primaryPat.confidence * 100.0, InpMinPatternConf * 100.0);
      FinishNoTradeBar(4, confReason, primaryPat.name, mlWinProb);
      return;
   }
   if(!InpPythonSyncMode && bAdx[0] < 16.0 && er < 0.20)
   {
      FinishNoTradeBar(4, StringFormat("ตลาด Sideway แคบ (ADX %.0f)", bAdx[0]), primaryPat.name, mlWinProb);
      return;
   }

   if(InpBlockRolloverHours)
   {
      MqlDateTime barDt;
      TimeToStruct(rates[lastIdx].time, barDt);
      if(barDt.hour == 0 || barDt.hour == 3)
      {
         FinishNoTradeBar(4, StringFormat("บล็อกช่วง Rollover (Srv %02d:00)", barDt.hour), primaryPat.name, mlWinProb);
         return;
      }
   }

   if(InpUseNewsFilter && g_news.block_entry)
   {
      FinishNoTradeBar(5, StringFormat("บล็อกข่าวแรง %s", g_news.nearest_high_desc), primaryPat.name, mlWinProb);
      return;
   }
   if(AQ_IsWeekendEntryBlocked(InpUseWeekendGapGuard, InpFridayBlockHourSrv))
   {
      FinishNoTradeBar(5, StringFormat("บล็อกเปิดไม้เย็นวันศุกร์ (>= %02d:00 Srv กัน Gap)", InpFridayBlockHourSrv), primaryPat.name, mlWinProb);
      return;
   }

   // LightGBM v5 incorporates pat_group, D1 Macro, chop6, and 5-seed calibration
   double requiredMlProb = 0.0, dummyThrA = 0.0, dummyThrAp = 0.0;
   GetEffectiveMlThresholds(requiredMlProb, dummyThrA, dummyThrAp);
   if(mlWinProb < requiredMlProb)
   {
      FinishNoTradeBar(4, StringFormat("LightGBM Win %.1f%% < %.1f%%", mlWinProb * 100.0, requiredMlProb * 100.0), primaryPat.name, mlWinProb);
      return;
   }

   if(InpRequireD1Align && d1Bias != primaryPat.direction)
   {
      FinishNoTradeBar(4, StringFormat("รอทิศทาง D1 (%s)", (d1Bias > 0 ? "UP" : (d1Bias < 0 ? "DN" : "FL"))), primaryPat.name, mlWinProb);
      return;
   }

   if(InpRequireTripleTfAlign)
   {
      if(htf1Bias != primaryPat.direction || htf2Bias != primaryPat.direction)
      {
         FinishNoTradeBar(4, "รอเทรนด์ 3 ไทม์เฟรมตรงกัน", primaryPat.name, mlWinProb);
         return;
      }
   }
   else if(InpUseHtfFilter && htf1Bias == -primaryPat.direction)
   {
      bool rsiExtreme = (primaryPat.direction > 0) ? (bRsi[0] <= 34.0) : (bRsi[0] >= 66.0);
      bool allowReversal = (primaryPat.is_major_reversal && rsiExtreme && !htfStrong);
      if(!allowReversal)
      {
         FinishNoTradeBar(4, StringFormat("สวนเทรนด์ %s (%s) — ข้าม", FormatTfName(g_htfPeriod), (htf1Bias > 0) ? "UP" : "DOWN"), primaryPat.name, mlWinProb);
         return;
      }
   }

   if(InpRequireTripleTfAlign && (hAdx[0] < InpMinHtf1Adx || h2Adx[0] < InpMinHtf2Adx))
   {
      FinishNoTradeBar(4, StringFormat("เทรนด์ใหญ่ยังอ่อน (ADX %.0f/%.0f)", hAdx[0], h2Adx[0]), primaryPat.name, mlWinProb);
      return;
   }

   double bodyAtrNow = MathAbs(closePx - openPx) / atrVal;
   double dirRet3Now = (double)primaryPat.direction * ret3Raw;
   if(bodyAtrNow > InpMaxEntryBodyAtr || dirRet3Now > InpMaxRet3Atr)
   {
      FinishNoTradeBar(4, StringFormat("ข้ามแท่งพุ่งสุดแรง (Body %.2f/3B %.2f)", bodyAtrNow, dirRet3Now), primaryPat.name, mlWinProb);
      return;
   }

   if(atrRegime < InpMinAtrRegime)
   {
      FinishNoTradeBar(4, StringFormat("ตลาดซึม/ผันผวนต่ำ (ATR %.2f)", atrRegime), primaryPat.name, mlWinProb);
      return;
   }

   double dirBbZScore = (double)primaryPat.direction * bbZRaw;
   if(dirBbZScore > InpMaxChaseZScore)
   {
      FinishNoTradeBar(4, StringFormat("ราคาวิ่งไกลเกินไป (ไม่ไล่ราคา Z=%.2f)", dirBbZScore), primaryPat.name, mlWinProb);
      return;
   }

   if(InpUseSrObstacleGuard)
   {
      if(primaryPat.direction > 0 && sr.nearest_resistance > closePx && (sr.nearest_resistance - closePx) < 0.45 * atrVal)
      {
         FinishNoTradeBar(4, StringFormat("ติดแนวต้าน %.2f — ไม่ไล่ราคา", sr.nearest_resistance), primaryPat.name, mlWinProb);
         return;
      }
      if(primaryPat.direction < 0 && sr.nearest_support > 0.0 && sr.nearest_support < closePx && (closePx - sr.nearest_support) < 0.45 * atrVal)
      {
         FinishNoTradeBar(4, StringFormat("ติดแนวรับ %.2f — ไม่ขายใส่แนวรับ", sr.nearest_support), primaryPat.name, mlWinProb);
         return;
      }
   }

   if(InpUseVolumeFilter)
   {
      if(volRatio < 0.50)
      {
         FinishNoTradeBar(4, StringFormat("Volume เบา (%.2fx < 0.50x)", volRatio), primaryPat.name, mlWinProb);
         return;
      }
      if(!InpPythonSyncMode && ((primaryPat.direction > 0 && closePos < 0.30) || (primaryPat.direction < 0 && closePos > 0.70)))
      {
         FinishNoTradeBar(4, "แรงปิดแท่งเทียนสวนทิศทางชัดเจน", primaryPat.name, mlWinProb);
         return;
      }
   }

   if(plan.count <= 0)
   {
      string planReason = (remainingSlots <= 0)
                          ? ((symSlots <= 0) ? "คู่นี้เต็มโควตาแล้ว" : "พอร์ตรวมเต็มเพดานแล้ว")
                          : StringFormat("AI Score %.0f%% < %.0f%%", aiScore * 100.0, InpMinGradeBScore * 100.0);
      FinishNoTradeBar(4, planReason, primaryPat.name, mlWinProb);
      return;
   }
   if(GetDailyPnlPct() <= -MathAbs(InpMaxDailyLossPct))
   {
      if(g_riskAlertDayKey != g_dayKey)
      {
         g_riskAlertDayKey = g_dayKey;
         NotifyMobile(StringFormat("AQ5 GUARD %s: หยุดเทรดชั่วคราว | Day %+.2f%% | DD %.2f%%",
                                   _Symbol, GetDailyPnlPct(), GetDrawdownPct()));
      }
      FinishNoTradeBar(5, "หยุดเทรด: ขาดทุนรายวันถึงลิมิต", primaryPat.name, mlWinProb);
      return;
   }
   if(GetDrawdownPct() >= MathAbs(InpMaxDrawdownPct))
   {
      if(g_riskAlertDayKey != g_dayKey)
      {
         g_riskAlertDayKey = g_dayKey;
         NotifyMobile(StringFormat("AQ5 GUARD %s: หยุดเทรดชั่วคราว | Day %+.2f%% | DD %.2f%%",
                                   _Symbol, GetDailyPnlPct(), GetDrawdownPct()));
      }
      FinishNoTradeBar(5, "หยุดเทรด: Drawdown รวมถึงลิมิต", primaryPat.name, mlWinProb);
      return;
   }
   if(HasUnprotectedSymbolPosition(_Symbol))
   {
      FinishNoTradeBar(4, "มีไม้เดิมยังไม่ถึงกันทุน (ไม่ถัว)", primaryPat.name, mlWinProb);
      return;
   }
   if(g_lastLossBarTime > 0)
   {
      int reqCooldown = (g_consecutiveLosses >= 2) ? (InpCooldownBars * 2) : InpCooldownBars;
      int barsSinceLoss = iBarShift(_Symbol, PERIOD_CURRENT, g_lastLossBarTime, false);
      if(barsSinceLoss >= 0 && barsSinceLoss < reqCooldown)
      {
         FinishNoTradeBar(4, StringFormat("Cooldown หลัง SL (%d/%d)", barsSinceLoss, reqCooldown), primaryPat.name, mlWinProb);
         return;
      }
   }

   if(spreadAtrRatio > InpMaxSpreadAtrRatio)
   {
      FinishNoTradeBar(4, "สเปรดกว้างเกินเกณฑ์", primaryPat.name, mlWinProb);
      return;
   }

   double entry = (primaryPat.direction > 0) ? ask : bid;
   double rawSl2 = (primaryPat.direction > 0) ? (entry - primaryPat.invalidation) : (primaryPat.invalidation - entry);
   if(rawSl2 <= 0.0) rawSl2 = InpSlAtrMult * atrVal;
   double slDist = MathMax(minSl, MathMin(maxSl, rawSl2));
   double sl = NormalizeDouble((primaryPat.direction > 0) ? (entry - slDist) : (entry + slDist), _Digits);

   double primaryRTarget = (plan.count == 1) ? MathMax(InpMinRR, plan.r_targets[0]) : plan.r_targets[0];
   double primaryTpDist  = MathMin(primaryRTarget * slDist, 2.80 * atrVal);
   primaryTpDist = MathMax(primaryTpDist, MathMax(minStopDist * 1.5, 1.00 * slDist));
   double estTp = NormalizeDouble((primaryPat.direction > 0) ? (entry + primaryTpDist) : (entry - primaryTpDist), _Digits);
   double estRR = primaryTpDist / MathMax(slDist, 1e-9);

   double barrierDist = (primaryPat.direction > 0)
                        ? ((sr.nearest_resistance > entry) ? (sr.nearest_resistance - entry) : (5.0 * atrVal))
                        : ((sr.nearest_support > 0.0 && sr.nearest_support < entry) ? (entry - sr.nearest_support) : (5.0 * atrVal));
   double barrierRR = barrierDist / MathMax(slDist, 1e-9);
   if(InpUsePriceActionZones && !isSweep && barrierDist < 4.0 * atrVal && barrierRR < 1.15)
   {
      FinishNoTradeBar(4, StringFormat("ระยะถึงแนวรับ/ต้านแคบ (RR 1:%.2f)", barrierRR), primaryPat.name, mlWinProb);
      return;
   }

   //--- Cross-Chart Portfolio Open-Risk & Currency Correlation Guardrails
   string corrCur = "";
   int corrExpCnt = AQ_CountCorrelatedCurrencyExposure(InpMagicNumber, _Symbol, primaryPat.direction, corrCur);
   if(InpMaxSameCurrencyDir > 0 && corrExpCnt >= InpMaxSameCurrencyDir)
   {
      FinishNoTradeBar(4, StringFormat("จำกัด Correlation %s (%d/%d ไม้)", corrCur, corrExpCnt, InpMaxSameCurrencyDir), primaryPat.name, mlWinProb);
      return;
   }

   double preOpenRiskPct = AQ_CalcPortfolioOpenRiskPct(InpMagicNumber);
   if(InpMaxPortfolioOpenRiskPct > 0.0)
   {
      double availRiskPct = InpMaxPortfolioOpenRiskPct - preOpenRiskPct;
      if(availRiskPct < (InpBaseRiskPercent * 0.50))
      {
         FinishNoTradeBar(4, StringFormat("Risk รวมพอร์ตเต็ม (%.2f%%/%.2f%%)", preOpenRiskPct, InpMaxPortfolioOpenRiskPct), primaryPat.name, mlWinProb);
         return;
      }
      while(plan.count > 1 && plan.total_risk_pct > availRiskPct)
         ApplyTrancheLayout(plan, plan.count - 1, effectiveMult);
      if(plan.total_risk_pct > availRiskPct)
         plan.total_risk_pct = availRiskPct;
   }

   //--- External LLM API Final Senior Price Action & Risk Critic Gate (with Circuit Breaker + Post-API Guards)
   long curLogin = AccountInfoInteger(ACCOUNT_LOGIN);
   if(StringLen(g_effectiveApiKey) <= 4)
      g_effectiveApiKey = AQ_ResolveEffectiveApiKey(InpApiKey);
   if(InpApiProvider != API_NONE && InpApiCheckEntry && StringLen(g_effectiveApiKey) > 4)
   {
      int cbRemainMin = 0;
      if(AQ_ApiCbIsOpen(g_apiCb, curLogin, TimeCurrent(), cbRemainMin))
      {
         g_lastApiStatus = StringFormat("API พักชั่วคราว (%dน.) -> AI ในเครื่อง", cbRemainMin);
      }
      else if((TimeCurrent() - g_lastApiCallTime) >= InpApiMinCooldownSec)
      {
         int    localTranches      = plan.count;
         int    maxAllowedTranches = MathMax(1, plan.count);
         double sigPrice           = entry;
         ulong  apiReqStartMs      = GetTickCount64();
         double distResAtr = (sr.nearest_resistance > 0.0) ? ((sr.nearest_resistance - rates[lastIdx].close) / MathMax(atrVal, 1e-9)) : 5.0;
         double distSupAtr = (sr.nearest_support > 0.0) ? ((rates[lastIdx].close - sr.nearest_support) / MathMax(atrVal, 1e-9)) : 5.0;
         double dirDonch   = (primaryPat.direction > 0) ? donchRaw : (1.0 - donchRaw);
         string recentCandles = AQ_BuildRecentCandlesText(rates, lastIdx, 16, _Digits);

         AQ_ApiStaggerJitter(curLogin, _Symbol, 2);
         ApiEntryVerdict entryV = AQ_AskApiEntryDecision(InpApiProvider, g_effectiveApiKey, g_resolvedApiModel, InpApiModel,
                                                         InpApiTimeoutMs, _Symbol, FormatTfName(Period()),
                                                         primaryPat.direction, primaryPat.name, primaryPat.confidence,
                                                         locationTag, bE20[0], bE50[0], sr.nearest_support, sr.nearest_resistance, barrierRR,
                                                         (double)htf1Bias, hAdx[0], (double)htf2Bias, h2Adx[0],
                                                         (double)d1Bias, d1Adx[0],
                                                         plan.grade, mlWinProb,
                                                         bRsi[0], macdHist, bAdx[0], er, atrRegime, volRatio,
                                                         dirBbZScore, dirDonch,
                                                         distResAtr, distSupAtr, spreadAtrRatio,
                                                         entry, sl, estTp, estRR,
                                                         _Digits, InpApiMinConfidence,
                                                         plan.count, maxAllowedTranches, recentCandles, g_news.llm_brief);
         g_lastApiCallTime = TimeCurrent();
         if(StringLen(entryV.status_text) > 0)
            g_lastApiStatus = entryV.status_text;
         if(entryV.called)
            Print("AuraQuant v5.17 API Verdict [", _Symbol, "]: ", entryV.status_text);

         if(entryV.api_error)
         {
            AQ_ApiCbRecordFailure(g_apiCb, curLogin, TimeCurrent(), InpApiCbFailLimit, InpApiCbCooldownMin, entryV.status_text);
            // Still protect against price drift after a slow failed API timeout before local fallback entry
            double fbLiveEntry = entry, fbDriftPct = 0.0;
            ulong  fbLatMs = 0;
            string fbAbort = "";
            if(!AQ_CheckPostApiGuard(primaryPat.direction, sigPrice, slDist, atrVal, InpMaxSpreadAtrRatio,
                                     apiReqStartMs, 0, InpMaxDriftSlPct, fbLiveEntry, fbDriftPct, fbLatMs, fbAbort))
            {
               FinishNoTradeBar(5, fbAbort, primaryPat.name, mlWinProb);
               return;
            }
            if(fbLiveEntry > 0.0)
            {
               entry = fbLiveEntry;
               sl    = NormalizeDouble((primaryPat.direction > 0) ? (entry - slDist) : (entry + slDist), _Digits);
            }
         }
         else if(entryV.called)
         {
            AQ_ApiCbRecordSuccess(g_apiCb, curLogin);

            double liveEntry = entry;
            double driftSlPct = 0.0;
            ulong  apiLatencyMs = 0;
            string driftAbortReason = "";
            bool   guardOk = AQ_CheckPostApiGuard(primaryPat.direction, sigPrice, slDist, atrVal,
                                                  InpMaxSpreadAtrRatio, apiReqStartMs,
                                                  InpMaxApiLatencyMs, InpMaxDriftSlPct,
                                                  liveEntry, driftSlPct, apiLatencyMs, driftAbortReason);

            double liveBarrierRR = barrierRR;
            string barAbortReason = "";
            bool   postBarrierOk = !InpUsePriceActionZones ||
                                   AQ_CheckPostApiBarrierRR(primaryPat.direction, liveEntry, slDist, atrVal,
                                                            sr.nearest_support, sr.nearest_resistance,
                                                            isSweep, 1.15, liveBarrierRR, barAbortReason);

            bool   postApiOk      = (guardOk && postBarrierOk);
            string postAbortMsg   = !guardOk ? driftAbortReason : barAbortReason;
            bool   apiApproved    = (entryV.approved && entryV.tranches > 0);
            int    cappedTranches = apiApproved ? MathMax(1, MathMin(maxAllowedTranches, entryV.tranches)) : 0;
            bool   isDowngraded   = (apiApproved && cappedTranches < localTranches);
            bool   isDriftAborted = (apiApproved && !postApiOk);

            if(InpLogGeminiAB)
            {
               AQ_LogGeminiABVerdict(curLogin,
                                     _Symbol,
                                     FormatTfName(Period()),
                                     rates[lastIdx].time,
                                     primaryPat.direction,
                                     primaryPat.name,
                                     mlWinProb,
                                     localTranches,
                                     apiApproved ? "APPROVE" : "REJECT",
                                     entryV.confidence,
                                     cappedTranches,
                                     isDowngraded,
                                     apiLatencyMs,
                                     driftSlPct,
                                     isDriftAborted,
                                     entry,
                                     sl,
                                     estTp,
                                     estRR,
                                     _Digits,
                                     isDriftAborted ? postAbortMsg : entryV.reason);
            }

            if(!apiApproved)
            {
               FinishNoTradeBar(5, StringFormat("API ปฏิเสธ (%d%%): %s", entryV.confidence, entryV.reason), primaryPat.name, mlWinProb);
               return;
            }
            if(!postApiOk)
            {
               Print("AuraQuant v5.17 Post-API Abort [", _Symbol, "]: ", postAbortMsg);
               FinishNoTradeBar(5, postAbortMsg, primaryPat.name, mlWinProb);
               return;
            }

            // Refresh live price & re-anchor SL cleanly after passing post-API drift & BarrierRR guards
            if(liveEntry > 0.0)
            {
               entry = liveEntry;
               sl    = NormalizeDouble((primaryPat.direction > 0) ? (entry - slDist) : (entry + slDist), _Digits);
            }
            if(cappedTranches < plan.count)
               ApplyTrancheLayout(plan, cappedTranches, effectiveMult);
            g_lastAiGradeDesc = StringFormat("Grade %s+API -> ลง %d ไม้ (%.2f%%)",
                                             plan.grade, plan.count, plan.total_risk_pct);
         }
      }
      else
      {
         g_lastApiStatus = "รอ Cooldown API -> ใช้ AI ในเครื่อง";
      }
   }

   //--- Acquire Cross-Chart Atomic Entry Lock, Verify Safe Lot (Hard-Reject) & Execute
   if(!AQ_TryAcquirePortfolioEntryLock(curLogin, InpMagicNumber, 6))
   {
      FinishNoTradeBar(4, "รอคิวเปิดออเดอร์ข้ามกราฟไม่ทัน", primaryPat.name, mlWinProb);
      return;
   }

   // Re-verify cross-chart portfolio caps inside lock to eliminate multi-chart race conditions
   int lockedPortPos = CountOpenBotPositions("");
   if(InpMaxTotalPortfolioPos > 0 && lockedPortPos >= InpMaxTotalPortfolioPos)
   {
      AQ_ReleasePortfolioEntryLock(curLogin, InpMagicNumber);
      FinishNoTradeBar(4, "พอร์ตรวมเต็มเพดานแล้ว", primaryPat.name, mlWinProb);
      return;
   }
   string lockedCorrCur = "";
   int lockedCorrCnt = AQ_CountCorrelatedCurrencyExposure(InpMagicNumber, _Symbol, primaryPat.direction, lockedCorrCur);
   if(InpMaxSameCurrencyDir > 0 && lockedCorrCnt >= InpMaxSameCurrencyDir)
   {
      AQ_ReleasePortfolioEntryLock(curLogin, InpMagicNumber);
      FinishNoTradeBar(4, StringFormat("จำกัด Correlation %s (%d/%d ไม้)", lockedCorrCur, lockedCorrCnt, InpMaxSameCurrencyDir), primaryPat.name, mlWinProb);
      return;
   }
   double lockedOpenRisk = AQ_CalcPortfolioOpenRiskPct(InpMagicNumber);
   if(InpMaxPortfolioOpenRiskPct > 0.0)
   {
      double availAfterLock = InpMaxPortfolioOpenRiskPct - lockedOpenRisk;
      if(availAfterLock < (InpBaseRiskPercent * 0.50))
      {
         AQ_ReleasePortfolioEntryLock(curLogin, InpMagicNumber);
         FinishNoTradeBar(4, StringFormat("Risk รวมพอร์ตเต็ม (%.2f%%/%.2f%%)", lockedOpenRisk, InpMaxPortfolioOpenRiskPct), primaryPat.name, mlWinProb);
         return;
      }
      while(plan.count > 1 && plan.total_risk_pct > availAfterLock)
         ApplyTrancheLayout(plan, plan.count - 1, effectiveMult);
      if(plan.total_risk_pct > availAfterLock)
         plan.total_risk_pct = availAfterLock;
   }

   // Step down multi-tranches if splitting would cause minLot to overshoot per-tranche risk
   double singleActualRisk = 0.0;
   while(plan.count > 1)
   {
      double minTrancheWeight = plan.weights[plan.count - 1];
      double testRisk = 0.0;
      double testLot  = AQ_ComputeSafeLot(_Symbol, plan.total_risk_pct * minTrancheWeight,
                                          InpMaxRiskOvershootMult, InpMaxLotSize, entry, sl, testRisk);
      if(testLot > 0.0)
         break;
      ApplyTrancheLayout(plan, plan.count - 1, effectiveMult);
   }

   double primarySafeLot = AQ_ComputeSafeLot(_Symbol, plan.total_risk_pct, InpMaxRiskOvershootMult,
                                             InpMaxLotSize, entry, sl, singleActualRisk);
   if(primarySafeLot <= 0.0)
   {
      AQ_ReleasePortfolioEntryLock(curLogin, InpMagicNumber);
      FinishNoTradeBar(5, StringFormat("Hard-Reject: MinLot ดัน Risk %.2f%% > %.2f%%",
                                       singleActualRisk, plan.total_risk_pct * MathMax(1.0, InpMaxRiskOvershootMult)),
                       primaryPat.name, mlWinProb);
      return;
   }
   if(InpMaxPortfolioOpenRiskPct > 0.0 && (lockedOpenRisk + singleActualRisk) > (InpMaxPortfolioOpenRiskPct * 1.15))
   {
      AQ_ReleasePortfolioEntryLock(curLogin, InpMagicNumber);
      FinishNoTradeBar(5, StringFormat("Hard-Reject: Risk รวมจริง %.2f%% > %.2f%%",
                                       lockedOpenRisk + singleActualRisk, InpMaxPortfolioOpenRiskPct),
                       primaryPat.name, mlWinProb);
      return;
   }

   string modeTag = (InpExitMgmtMode == EXIT_MODE_SIMPLE_BE) ? "BE" : ((InpExitMgmtMode == EXIT_MODE_BASELINE) ? "BS" : "5S");
   string patCode = AQ_ShortPatternCode(primaryPat.name);
   int openedCount = 0;
   double totalOpenedLots = 0.0;
   for(int t = 0; t < plan.count; t++)
   {
      double weight = (plan.count == 1) ? 1.0 : plan.weights[t];
      double rTarget = (plan.count == 1) ? MathMax(InpMinRR, plan.r_targets[0]) : plan.r_targets[t];
      double maxTpAtr = (t == 0) ? 2.80 : ((t == 1) ? 3.40 : 4.20);
      double tpDist = MathMin(rTarget * slDist, maxTpAtr * atrVal);
      tpDist = MathMax(tpDist, MathMax(minStopDist * 1.5, 0.90 * slDist));
      double tp = NormalizeDouble((primaryPat.direction > 0) ? (entry + tpDist) : (entry - tpDist), _Digits);
      double trancheActualRisk = 0.0;
      double trancheLot = AQ_ComputeSafeLot(_Symbol, plan.total_risk_pct * weight,
                                            InpMaxRiskOvershootMult, InpMaxLotSize, entry, sl, trancheActualRisk);
      if(trancheLot <= 0.0)
         continue;

      string comment = StringFormat("AQM15T:%s:%s:T%d", modeTag, patCode, t + 1);
      bool sent = (primaryPat.direction > 0)
                  ? g_trade.Buy(trancheLot, _Symbol, 0.0, sl, tp, comment)
                  : g_trade.Sell(trancheLot, _Symbol, 0.0, sl, tp, comment);
      if(sent)
      {
         RegisterOpenedTicketRisk(g_trade.ResultOrder(), slDist);
         openedCount++;
         totalOpenedLots += trancheLot;
      }
      else
      {
         Print("AuraQuant v5.17 Tranche ", t + 1, " Failed: ", g_trade.ResultRetcode(), " ", g_trade.ResultRetcodeDescription());
      }
   }
   AQ_ReleasePortfolioEntryLock(curLogin, InpMagicNumber);

   if(openedCount > 0)
   {
      g_lastFilterDesc = StringFormat("เปิด %d ไม้ (%s | %.2f lot)", openedCount, plan.grade, totalOpenedLots);
      AQ_RecordTradeOpened(g_hourlyChat, openedCount, g_lastFilterDesc, g_lastHtfDesc, g_news.hud_summary);
      PublishHourlyChatStatusNow(true);
      g_lastTradeNote = StringFormat("%s %s x%d (%.2f) @ %.*f SL %.*f",
                                     plan.grade, (primaryPat.direction > 0) ? "BUY" : "SELL",
                                     openedCount, totalOpenedLots, _Digits, entry, _Digits, sl);
      Print("AuraQuant v5 Executed: ", g_lastTradeNote, " | ML=", DoubleToString(mlWinProb * 100.0, 1), "%");
      if(InpNotifyOnTrade)
         Alert(StringFormat("AuraQuant v5 %s: %s", _Symbol, g_lastTradeNote));
      NotifyMobile(StringFormat("AQ5 OPEN %s %s x%d (%.2f) @ %.*f | SL %.*f | ML %.0f%% | Eq $%.2f",
                                _Symbol,
                                (primaryPat.direction > 0 ? "BUY" : "SELL"),
                                openedCount,
                                totalOpenedLots,
                                _Digits, entry,
                                _Digits, sl,
                                mlWinProb * 100.0,
                                AccountInfoDouble(ACCOUNT_EQUITY)));
      UpdateChartHUD();
   }
   else
   {
      FinishNoTradeBar(5, StringFormat("ส่งออเดอร์ไม่สำเร็จ retcode=%d", g_trade.ResultRetcode()), primaryPat.name, mlWinProb);
   }
}
//+------------------------------------------------------------------+
