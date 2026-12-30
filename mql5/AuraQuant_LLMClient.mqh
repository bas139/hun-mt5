#ifndef __AURAQUANT_LLM_CLIENT_MQH__
#define __AURAQUANT_LLM_CLIENT_MQH__

//+------------------------------------------------------------------+
//| AuraQuant Native MQL5 LLM API Client (Gemini / Groq Free Tier)   |
//| Handles model auto-discovery, entry approval, and AI exit checks.|
//+------------------------------------------------------------------+

enum ENUM_AI_API_PROVIDER
{
   API_NONE   = 0, // ปิดใช้ API ภายนอก (ใช้โมเดลในตัวอย่างเดียว)
   API_GEMINI = 1, // Google Gemini API (AI Studio ฟรี)
   API_GROQ   = 2  // Groq Cloud API (Llama/Qwen ฟรี)
};

struct ApiEntryVerdict
{
   bool   called;
   bool   api_error;
   bool   approved;
   int    confidence;
   int    tranches;
   string reason;
   string status_text;
};

struct ApiExitVerdict
{
   bool   called;
   bool   api_error;
   bool   should_close;
   string reason;
   string status_text;
};

void AQ_StringToUtf8NoNull(const string text, char &out[])
{
   ArrayResize(out, 0);
   if(StringLen(text) <= 0)
      return;
   int copied = StringToCharArray(text, out, 0, WHOLE_ARRAY, CP_UTF8);
   if(copied > 0 && out[copied - 1] == 0)
      ArrayResize(out, copied - 1);
}

string AQ_Utf8BytesToString(const char &bytes[])
{
   int n = ArraySize(bytes);
   if(n <= 0)
      return "";
   return CharArrayToString(bytes, 0, n, CP_UTF8);
}

string AQ_ReadKeyFromFile(const string filename, int extraFlags)
{
   ResetLastError();
   int handle = FileOpen(filename, FILE_READ | FILE_TXT | FILE_ANSI | extraFlags);
   if(handle == INVALID_HANDLE)
      return "";

   string foundKey = "";
   while(!FileIsEnding(handle))
   {
      string line = FileReadString(handle);
      if(StringLen(line) >= 3 &&
         StringGetCharacter(line, 0) == 0xEF &&
         StringGetCharacter(line, 1) == 0xBB &&
         StringGetCharacter(line, 2) == 0xBF)
      {
         line = StringSubstr(line, 3);
      }
      StringReplace(line, "\r", "");
      StringReplace(line, "\n", "");
      StringTrimLeft(line);
      StringTrimRight(line);
      if(StringLen(line) == 0 || StringGetCharacter(line, 0) == '#')
         continue;
      foundKey = line;
      break;
   }
   FileClose(handle);
   return foundKey;
}

string AQ_ResolveEffectiveApiKey(const string inputKey)
{
   string k = inputKey;
   StringTrimLeft(k);
   StringTrimRight(k);
   if(StringLen(k) > 4)
      return k;

   k = AQ_ReadKeyFromFile("auraquant_api_key.txt", 0);
   if(StringLen(k) > 4)
      return k;

   k = AQ_ReadKeyFromFile("auraquant_api_key.txt", FILE_COMMON);
   if(StringLen(k) > 4)
      return k;

   return "";
}

string AQ_JsonEscape(const string s)
{
   int len = StringLen(s);
   string out = "";
   for(int i = 0; i < len; i++)
   {
      ushort ch = StringGetCharacter(s, i);
      if(ch == '\\')      out += "\\\\";
      else if(ch == '"')  out += "\\\"";
      else if(ch == '\n') out += "\\n";
      else if(ch == '\r') out += "\\r";
      else if(ch == '\t') out += "\\t";
      else if(ch < 32)    out += " ";
      else                out += StringSubstr(s, i, 1);
   }
   return out;
}

string AQ_ExtractJsonStringField(const string json, const string key, int startPos = 0)
{
   string pattern = "\"" + key + "\"";
   int kPos = StringFind(json, pattern, startPos);
   if(kPos < 0)
      return "";

   int p = kPos + StringLen(pattern);
   int n = StringLen(json);
   while(p < n && (StringGetCharacter(json, p) == ' ' || StringGetCharacter(json, p) == '\t' ||
                   StringGetCharacter(json, p) == '\r' || StringGetCharacter(json, p) == '\n'))
      p++;

   if(p >= n || StringGetCharacter(json, p) != ':')
      return "";
   p++;

   while(p < n && (StringGetCharacter(json, p) == ' ' || StringGetCharacter(json, p) == '\t' ||
                   StringGetCharacter(json, p) == '\r' || StringGetCharacter(json, p) == '\n'))
      p++;

   if(p >= n || StringGetCharacter(json, p) != '"')
      return "";
   p++;

   string val = "";
   while(p < n)
   {
      ushort ch = StringGetCharacter(json, p);
      if(ch == '"')
         break;
      if(ch == '\\' && p + 1 < n)
      {
         ushort nxt = StringGetCharacter(json, p + 1);
         if(nxt == 'n')       val += "\n";
         else if(nxt == 'r')  val += "\r";
         else if(nxt == 't')  val += "\t";
         else if(nxt == '"')  val += "\"";
         else if(nxt == '\\') val += "\\";
         else if(nxt == '/')  val += "/";
         else                 val += StringSubstr(json, p + 1, 1);
         p += 2;
         continue;
      }
      val += StringSubstr(json, p, 1);
      p++;
   }
   return val;
}

string AQ_StripThinkBlock(const string text)
{
   int endTag = StringFind(text, "</think>");
   if(endTag >= 0)
      return StringSubstr(text, endTag + 8);
   return text;
}

string AQ_ExtractGeminiText(const string respJson)
{
   int candPos = StringFind(respJson, "\"candidates\"");
   if(candPos < 0)
      return AQ_ExtractJsonStringField(respJson, "text", 0);

   string bestText = "";
   int searchFrom = candPos;
   while(true)
   {
      int tPos = StringFind(respJson, "\"text\"", searchFrom);
      if(tPos < 0)
         break;

      string extracted = AQ_ExtractJsonStringField(respJson, "text", tPos);
      if(StringLen(extracted) > 0)
      {
         int ctxStart = MathMax(candPos, tPos - 80);
         string ctx = StringSubstr(respJson, ctxStart, tPos - ctxStart);
         bool isThought = (StringFind(ctx, "\"thought\":true") >= 0 || StringFind(ctx, "\"thought\": true") >= 0);
         if(!isThought)
            bestText = extracted;
         else if(StringLen(bestText) == 0)
            bestText = extracted;
      }
      searchFrom = tPos + 6;
   }
   return bestText;
}

string AQ_ExtractGroqText(const string respJson)
{
   int cPos = StringFind(respJson, "\"choices\"");
   int mPos = (cPos >= 0) ? StringFind(respJson, "\"message\"", cPos) : StringFind(respJson, "\"message\"");
   int fromPos = (mPos >= 0) ? mPos : ((cPos >= 0) ? cPos : 0);
   string content = AQ_ExtractJsonStringField(respJson, "content", fromPos);
   return AQ_StripThinkBlock(content);
}

int AQ_ScoreGeminiModel(const string mLower)
{
   if(StringFind(mLower, "gemini") < 0) return -100;
   if(StringFind(mLower, "embedding") >= 0 || StringFind(mLower, "imagen") >= 0 ||
      StringFind(mLower, "veo") >= 0 || StringFind(mLower, "aqa") >= 0 ||
      StringFind(mLower, "tts") >= 0 || StringFind(mLower, "audio") >= 0 ||
      StringFind(mLower, "image") >= 0 || StringFind(mLower, "robotics") >= 0 ||
      StringFind(mLower, "computer-use") >= 0 || StringFind(mLower, "deep-research") >= 0 ||
      StringFind(mLower, "transcribe") >= 0 ||
      StringFind(mLower, "1.5") >= 0 || StringFind(mLower, "2.0") >= 0 || StringFind(mLower, "2.5") >= 0)
      return -100;

   int score = 10;
   if(StringFind(mLower, "gemini-3.9") >= 0)      score += 39;
   else if(StringFind(mLower, "gemini-3.8") >= 0) score += 38;
   else if(StringFind(mLower, "gemini-3.7") >= 0) score += 37;
   else if(StringFind(mLower, "gemini-3.6") >= 0) score += 36;
   else if(StringFind(mLower, "gemini-3.5") >= 0) score += 35;
   else if(StringFind(mLower, "gemini-3.4") >= 0) score += 34;
   else if(StringFind(mLower, "gemini-3.3") >= 0) score += 33;
   else if(StringFind(mLower, "gemini-3.2") >= 0) score += 32;
   else if(StringFind(mLower, "gemini-3.1") >= 0) score += 31;
   else if(StringFind(mLower, "gemini-3.") >= 0)  score += 30;

   if(StringFind(mLower, "flash") >= 0)           score += 30;
   if(StringFind(mLower, "flash-lite") >= 0)      score += 45;
   if(StringFind(mLower, "pro") >= 0)             score += 10;
   if(StringFind(mLower, "latest") >= 0)          score += 5;
   if(StringFind(mLower, "exp") >= 0 || StringFind(mLower, "preview") >= 0) score -= 8;
   return score;
}

int AQ_ScoreGroqModel(const string mLower)
{
   if(StringFind(mLower, "whisper") >= 0 || StringFind(mLower, "guard") >= 0 ||
      StringFind(mLower, "tts") >= 0 || StringFind(mLower, "orpheus") >= 0 ||
      StringFind(mLower, "safeguard") >= 0 || StringFind(mLower, "embed") >= 0)
      return -100;

   if(StringFind(mLower, "llama-3.3-70b-versatile") >= 0) return 100;
   if(StringFind(mLower, "qwen/qwen3-32b") >= 0)          return 95;
   if(StringFind(mLower, "openai/gpt-oss-120b") >= 0)     return 90;
   if(StringFind(mLower, "llama-3.1-8b-instant") >= 0)    return 80;
   if(StringFind(mLower, "llama") >= 0 || StringFind(mLower, "qwen") >= 0) return 60;
   return 20;
}

string AQ_HttpErrorText(int httpCode, int lastErr)
{
   if(httpCode < 0)
   {
      if(lastErr == 4014)
         return "ยังไม่เปิด WebRequest URL (4014)";
      return StringFormat("เชื่อมต่อไม่ได้ (Err %d)", lastErr);
   }
   if(httpCode == 401 || httpCode == 403)
      return "API Key ไม่ถูกต้อง/ไม่มีสิทธิ์";
   if(httpCode == 429)
      return "เกินโควตาฟรีชั่วคราว (429)";
   if(httpCode == 404)
      return "ไม่พบโมเดลบน API (404)";
   return StringFormat("API ตอบกลับ HTTP %d", httpCode);
}

string AQ_ResolveApiModel(ENUM_AI_API_PROVIDER provider, const string apiKey, const string userModel,
                          int timeoutMs, string &statusOut)
{
   if(provider == API_NONE || StringLen(apiKey) <= 4)
   {
      statusOut = "ปิดอยู่ (ใช้ LightGBM ในเครื่อง)";
      return "";
   }

   string trimmedUser = userModel;
   StringTrimLeft(trimmedUser);
   StringTrimRight(trimmedUser);
   if(StringLen(trimmedUser) > 0 && StringCompare(trimmedUser, "auto", false) != 0)
   {
      statusOut = "พร้อม: " + trimmedUser;
      return trimmedUser;
   }

   char emptyBody[];
   char resp[];
   string respHeaders = "";
   ResetLastError();

   if(provider == API_GEMINI)
   {
      string url = "https://generativelanguage.googleapis.com/v1beta/models";
      string hdr = "x-goog-api-key: " + apiKey + "\r\n";
      int code = WebRequest("GET", url, hdr, timeoutMs, emptyBody, resp, respHeaders);
      int err  = GetLastError();
      if(code != 200)
      {
         statusOut = AQ_HttpErrorText(code, err);
         return "";
      }

      string body = AQ_Utf8BytesToString(resp);
      string bestModel = "";
      int bestScore = -1000;
      int pos = 0;
      while(true)
      {
         int nPos = StringFind(body, "\"name\"", pos);
         if(nPos < 0)
            break;
         string rawName = AQ_ExtractJsonStringField(body, "name", nPos);
         int nextPos = StringFind(body, "\"name\"", nPos + 6);
         int blockLen = (nextPos > nPos) ? (nextPos - nPos) : (StringLen(body) - nPos);
         string block = StringSubstr(body, nPos, blockLen);

         if(StringFind(block, "generateContent") >= 0 && StringLen(rawName) > 0)
         {
            string cleanName = rawName;
            if(StringFind(cleanName, "models/") == 0)
               cleanName = StringSubstr(cleanName, 7);
            string low = cleanName;
            StringToLower(low);
            int sc = AQ_ScoreGeminiModel(low);
            if(sc > bestScore)
            {
               bestScore = sc;
               bestModel = cleanName;
            }
         }
         pos = nPos + 6;
      }

      if(StringLen(bestModel) > 0)
      {
         statusOut = "Gemini: " + bestModel;
         return bestModel;
      }
      statusOut = "ไม่พบโมเดล Gemini ฟรี";
      return "";
   }

   if(provider == API_GROQ)
   {
      string url = "https://api.groq.com/openai/v1/models";
      string hdr = "Authorization: Bearer " + apiKey + "\r\n";
      int code = WebRequest("GET", url, hdr, timeoutMs, emptyBody, resp, respHeaders);
      int err  = GetLastError();
      if(code != 200)
      {
         statusOut = AQ_HttpErrorText(code, err);
         return "";
      }

      string body = AQ_Utf8BytesToString(resp);
      string bestModel = "";
      int bestScore = -1000;
      int pos = 0;
      while(true)
      {
         int idPos = StringFind(body, "\"id\"", pos);
         if(idPos < 0)
            break;
         string modelId = AQ_ExtractJsonStringField(body, "id", idPos);
         if(StringLen(modelId) > 0)
         {
            string low = modelId;
            StringToLower(low);
            int sc = AQ_ScoreGroqModel(low);
            if(sc > bestScore)
            {
               bestScore = sc;
               bestModel = modelId;
            }
         }
         pos = idPos + 4;
      }

      if(StringLen(bestModel) > 0)
      {
         statusOut = "Groq: " + bestModel;
         return bestModel;
      }
      statusOut = "ไม่พบโมเดล Groq ฟรี";
      return "";
   }

   statusOut = "ปิดอยู่";
   return "";
}

bool AQ_CallLLMText(ENUM_AI_API_PROVIDER provider, const string apiKey, const string modelName,
                    const string promptText, int timeoutMs, string &outText, string &errText)
{
   outText = "";
   errText = "";
   if(provider == API_NONE || StringLen(apiKey) <= 4 || StringLen(modelName) == 0)
   {
      errText = "API ยังไม่พร้อม";
      return false;
   }

   string escaped = AQ_JsonEscape(promptText);
   string url = "";
   string headers = "";
   string payload = "";

   if(provider == API_GEMINI)
   {
      url = "https://generativelanguage.googleapis.com/v1beta/models/" + modelName + ":generateContent";
      headers = "Content-Type: application/json\r\nx-goog-api-key: " + apiKey + "\r\n";
      payload = "{\"contents\":[{\"role\":\"user\",\"parts\":[{\"text\":\"" + escaped + "\"}]}],"
                "\"generationConfig\":{\"temperature\":0.1,\"maxOutputTokens\":320}}";
   }
   else if(provider == API_GROQ)
   {
      url = "https://api.groq.com/openai/v1/chat/completions";
      headers = "Content-Type: application/json\r\nAuthorization: Bearer " + apiKey + "\r\n";
      payload = "{\"model\":\"" + AQ_JsonEscape(modelName) + "\","
                "\"messages\":[{\"role\":\"user\",\"content\":\"" + escaped + "\"}],"
                "\"temperature\":0.1,\"max_tokens\":320}";
   }
   else
   {
      errText = "ไม่รองรับผู้ให้บริการนี้";
      return false;
   }

   char reqBytes[];
   char respBytes[];
   string respHeaders = "";
   AQ_StringToUtf8NoNull(payload, reqBytes);

   ResetLastError();
   int code = WebRequest("POST", url, headers, timeoutMs, reqBytes, respBytes, respHeaders);
   int err  = GetLastError();
   if(code != 200)
   {
      errText = AQ_HttpErrorText(code, err);
      return false;
   }

   string respBody = AQ_Utf8BytesToString(respBytes);
   if(provider == API_GEMINI)
      outText = AQ_ExtractGeminiText(respBody);
   else
      outText = AQ_ExtractGroqText(respBody);

   StringTrimLeft(outText);
   StringTrimRight(outText);
   if(StringLen(outText) == 0)
   {
      errText = "API ส่งข้อความว่างกลับมา";
      return false;
   }
   return true;
}

string AQ_BuildRecentCandlesText(const MqlRates &rates[], int endIdxInclusive, int count, int digits)
{
   int arrSize = ArraySize(rates);
   if(arrSize <= 0 || endIdxInclusive < 0)
      return "";
   int endIdx = MathMin(endIdxInclusive, arrSize - 1);
   int startIdx = MathMax(0, endIdx - count + 1);

   string sb = "";
   for(int i = startIdx; i <= endIdx; i++)
   {
      string line = StringFormat("O=%.*f,H=%.*f,L=%.*f,C=%.*f,V=%I64d",
                                 digits, rates[i].open,
                                 digits, rates[i].high,
                                 digits, rates[i].low,
                                 digits, rates[i].close,
                                 rates[i].tick_volume);
      if(i > startIdx)
         sb += " | ";
      sb += line;
   }
   return sb;
}

string AQ_ParseLineToken(const string text, const string prefix)
{
   string upText = text;
   string upPref = prefix;
   StringToUpper(upText);
   StringToUpper(upPref);

   int p = StringFind(upText, upPref);
   if(p < 0)
      return "";
   int valStart = p + StringLen(upPref);
   int n = StringLen(text);
   int valEnd = valStart;
   while(valEnd < n)
   {
      ushort ch = StringGetCharacter(text, valEnd);
      if(ch == '\r' || ch == '\n' || ch == ';' || ch == '|')
         break;
      valEnd++;
   }
   string res = StringSubstr(text, valStart, valEnd - valStart);
   StringTrimLeft(res);
   StringTrimRight(res);
   return res;
}

ApiEntryVerdict AQ_AskApiEntryDecision(ENUM_AI_API_PROVIDER provider, const string apiKey,
                                        string &cachedModel, const string userModel,
                                        int timeoutMs, const string symbol, const string tfName,
                                        int dir, const string patName, double patConf,
                                        const string locationTag,
                                        double ema20Px, double ema50Px, double supPx, double resPx, double barrierRR,
                                        double htf1Bias, double htf1Adx, double htf2Bias, double htf2Adx,
                                        double d1Bias, double d1Adx,
                                        const string quantGrade, double mlWinProb,
                                        double rsiVal, double macdHist, double adxVal,
                                        double erVal, double atrRegime, double volRatio,
                                        double bbZScore, double donchPos,
                                        double distResAtr, double distSupAtr,
                                        double spreadAtrRatio,
                                        double entryPx, double slPx, double tpPx, double rrRatio,
                                        int digits, int minConfidence,
                                        int localTranches, int maxAllowedTranches,
                                        const string recentCandles, const string newsBrief)
{
   ApiEntryVerdict v;
   v.called      = false;
   v.api_error   = false;
   v.approved    = true;
   v.confidence  = 0;
   v.tranches    = localTranches;
   v.reason      = "";
   v.status_text = "";

   if(provider == API_NONE || StringLen(apiKey) <= 4)
      return v;

   if(StringLen(cachedModel) == 0)
      cachedModel = AQ_ResolveApiModel(provider, apiKey, userModel, timeoutMs, v.status_text);
   if(StringLen(cachedModel) == 0)
   {
      v.api_error = true;
      return v;
   }

   string dirStr  = (dir > 0) ? "BUY" : "SELL";
   string htf1Str = (htf1Bias > 0) ? "UP(HH/HL)" : ((htf1Bias < 0) ? "DOWN(LH/LL)" : "SIDEWAY");
   string htf2Str = (htf2Bias > 0) ? "UP(HH/HL)" : ((htf2Bias < 0) ? "DOWN(LH/LL)" : "SIDEWAY");
   string d1Str   = (d1Bias > 0)   ? "UP" : ((d1Bias < 0)   ? "DOWN" : "FLAT");
   string quantTier = "GRADE B (TOP 25% QUANT EDGE: Historical OOS WR ~53-56%, PF ~1.40-1.55)";
   if(quantGrade == "A+")
      quantTier = "GRADE A+ (TOP 2% ELITE QUANT EDGE)";
   else if(quantGrade == "A")
      quantTier = "GRADE A (TOP 9% STRONG QUANT EDGE)";

   string prompt = StringFormat(
      "[ROLE & MINDSET] You are a disciplined Senior Price Action Trader & Risk Manager for AuraQuant v5.17 on %s (%s). Principle: 'No Trade is a Position' — never guess or invent levels not in the data.\n"
      "[STEP 1: MARKET CONTEXT] Verify trend structure (HTF1=%s ADX=%.1f, HTF2=%s ADX=%.1f, D1=%s ADX=%.1f), Key Levels (Support=%.*f, Resistance=%.*f, EMA20=%.*f, EMA50=%.*f), and Location=%s (reduce confidence or REJECT if reversal floats in MID_RANGE without breakout momentum).\n"
      "[STEP 2: CANDLESTICK VALIDATION] Inspect the closed OHLCV bars for strict proportions: Hammer/Dragonfly Doji or Shooting Star/Gravestone Doji (wick>=2x body, tiny opposite wick), Confirmed Inverted Hammer/Hanging Man, Full Engulfing, Piercing Line/Dark Cloud (>50%% penetration), Morning/Evening Star, Three White Soldiers/Black Crows, Marubozu, Rising/Falling Three Methods. REJECT raw Doji/Spinning Top/Harami indecision traps.\n"
      "[STEP 3: CONFLUENCE & RISK FILTER] Check 4 factors: (1) Location at Key Zone/Sweep, (2) Volume confirmation (V on latest closed bar, VolRatio=%.2fx), (3) Closed-bar confirmation (already closed), (4) R:R & News (Trade R:R=1:%.2f, BarrierRR=1:%.2f; REJECT if opposing wall blocks profit with BarrierRR < 1.25 or hostile Medium/High news < 20m).\n"
      "Calibration Note: Setup already passed %s (ML=%.1f%% is calibrated Top-25%% positive expectancy, NOT a raw coin flip). APPROVE clean high-confluence Price Action setups; REJECT mid-range traps, weak volume fakeouts, exhaustion wicks slamming into S/R, or hostile news shocks.\n"
      "Candidate: %s | Pattern=%s (conf=%.2f) | Grade=%s | SuggestedTranches=%d (max=%d)\n"
      "Plan: Entry=%.*f, SL=%.*f, TP1=%.*f (R:R=1:%.2f) | Spread=%.2f ATR | DistRes=%.2f ATR | DistSup=%.2f ATR\n"
      "Indicators: RSI=%.1f, MACD_Hist=%.5f, ADX=%.1f, ER=%.2f, ATR_Regime=%.2f, BB_Z=%+.2f, DonchPos=%.2f\n"
      "Last 16 closed OHLCV bars (oldest->newest): %s\n"
      "EconomicNews(-90m..+3h): %s\n"
      "Reply in EXACTLY 4 short lines and nothing else:\n"
      "DECISION: APPROVE or REJECT\n"
      "CONFIDENCE: integer 0-100\n"
      "TRANCHES: 0 to %d (0 if REJECT, NEVER exceed %d)\n"
      "REASON: concise Thai Price Action reason under 42 chars",
      symbol, tfName,
      htf1Str, htf1Adx, htf2Str, htf2Adx, d1Str, d1Adx,
      digits, supPx, digits, resPx, digits, ema20Px, digits, ema50Px, locationTag,
      volRatio, rrRatio, barrierRR,
      quantTier, mlWinProb * 100.0,
      dirStr, patName, patConf, quantGrade, localTranches, maxAllowedTranches,
      digits, entryPx, digits, slPx, digits, tpPx, rrRatio, spreadAtrRatio, distResAtr, distSupAtr,
      rsiVal, macdHist, adxVal, erVal, atrRegime, bbZScore, donchPos,
      recentCandles, newsBrief, maxAllowedTranches, maxAllowedTranches
   );

   string rawReply = "";
   string errText  = "";
   v.called = true;
   if(!AQ_CallLLMText(provider, apiKey, cachedModel, prompt, timeoutMs, rawReply, errText))
   {
      if(StringFind(errText, "404") >= 0 && StringCompare(userModel, "auto", false) == 0)
         cachedModel = "";
      v.api_error   = true;
      v.approved    = true; // Fallback safely to local 5-seed LightGBM + sniper guards
      v.confidence  = (int)MathRound(mlWinProb * 100.0);
      v.tranches    = localTranches;
      v.status_text = errText + " -> ใช้ AI ในเครื่อง";
      return v;
   }

   string decTok = AQ_ParseLineToken(rawReply, "DECISION:");
   string upDec  = decTok;
   StringToUpper(upDec);

   string confTok = AQ_ParseLineToken(rawReply, "CONFIDENCE:");
   int parsedConf = (int)StringToInteger(confTok);
   bool explicitApprove = (StringFind(upDec, "APPROVE") >= 0 && StringFind(upDec, "REJECT") < 0);
   if(parsedConf <= 0 && explicitApprove)
      parsedConf = 70;
   v.confidence = MathMax(0, MathMin(100, parsedConf));
   v.approved   = (explicitApprove && v.confidence >= minConfidence);

   string trTok = AQ_ParseLineToken(rawReply, "TRANCHES:");
   int parsedTr = (int)StringToInteger(trTok);
   if(!v.approved)
      v.tranches = 0;
   else if(parsedTr >= 1 && parsedTr <= maxAllowedTranches)
      v.tranches = parsedTr;
   else
      v.tranches = MathMin(localTranches, maxAllowedTranches);

   v.reason = AQ_ParseLineToken(rawReply, "REASON:");
   if(StringLen(v.reason) == 0)
      v.reason = v.approved ? "API ยืนยันจุดเข้าแม่นยำ" : "API ปฏิเสธความเสี่ยง";

   if(v.approved)
      v.status_text = StringFormat("APPROVE %d%% (%d ไม้): %s", v.confidence, v.tranches, v.reason);
   else
      v.status_text = StringFormat("REJECT %d%%: %s", v.confidence, v.reason);
   return v;
}

ApiExitVerdict AQ_AskApiExitDecision(ENUM_AI_API_PROVIDER provider, const string apiKey,
                                      string &cachedModel, const string userModel,
                                      int timeoutMs, const string symbol, const string tfName,
                                      int posDir, double curR, double peakR, int heldBars,
                                      double liveWinProb, int oppPatDir, const string oppPatName,
                                      double rsiVal, double macdHist,
                                      double distResAtr, double distSupAtr,
                                      const string recentCandles, const string newsBrief)
{
   ApiExitVerdict v;
   v.called       = false;
   v.api_error    = false;
   v.should_close = false;
   v.reason       = "";
   v.status_text  = "";

   if(provider == API_NONE || StringLen(apiKey) <= 4)
      return v;

   if(StringLen(cachedModel) == 0)
      cachedModel = AQ_ResolveApiModel(provider, apiKey, userModel, timeoutMs, v.status_text);
   if(StringLen(cachedModel) == 0)
   {
      v.api_error = true;
      return v;
   }

   string dirStr = (posDir > 0) ? "BUY" : "SELL";
   string oppStr = (oppPatDir != 0) ? oppPatName : "None";

   string prompt = StringFormat(
      "[ROLE] You are a Senior Price Action Trader & Risk Manager managing an open %s position on %s (%s) on closed-bar OHLCV.\n"
      "Rule 1 (Price Action Reversal): CLOSE if OHLCV+Volume shows a strong opposing reversal (Engulfing, Shooting Star/Hammer, Dark Cloud/Piercing, Morning/Evening Star, Three Soldiers/Crows) or heavy rejection wick at a key S/R barrier.\n"
      "Rule 2 (News & Protection): If High-Impact news is within 20m and CurrentR > 0.25, prefer CLOSE to protect gains. Do NOT panic-close healthy trend continuations just for minor pullbacks.\n"
      "Position: CurrentR=%+.2fR, PeakR=%+.2fR, HeldBars=%d, Live_LightGBM_WinProb=%.1f%%\n"
      "OpposingPattern=%s, RSI=%.1f, MACD_Hist=%.5f, DistRes=%.2f ATR, DistSup=%.2f ATR\n"
      "Last closed OHLCV bars (oldest->newest): %s\n"
      "EconomicNews(-90m..+3h): %s\n"
      "Reply in EXACTLY 2 short lines and nothing else:\n"
      "ACTION: HOLD or CLOSE\n"
      "REASON: concise Thai Price Action reason under 42 chars",
      dirStr, symbol, tfName, curR, peakR, heldBars, liveWinProb * 100.0,
      oppStr, rsiVal, macdHist, distResAtr, distSupAtr, recentCandles, newsBrief
   );

   string rawReply = "";
   string errText  = "";
   v.called = true;
   if(!AQ_CallLLMText(provider, apiKey, cachedModel, prompt, timeoutMs, rawReply, errText))
   {
      if(StringFind(errText, "404") >= 0 && StringCompare(userModel, "auto", false) == 0)
         cachedModel = "";
      v.api_error    = true;
      v.should_close = false;
      v.status_text  = errText;
      return v;
   }

   string actTok = AQ_ParseLineToken(rawReply, "ACTION:");
   string upAct  = actTok;
   StringToUpper(upAct);
   string upRaw  = rawReply;
   StringToUpper(upRaw);

   v.should_close = (StringFind(upAct, "CLOSE") >= 0 || (StringLen(upAct) == 0 && StringFind(upRaw, "CLOSE") >= 0));
   v.reason = AQ_ParseLineToken(rawReply, "REASON:");
   if(StringLen(v.reason) == 0)
      v.reason = v.should_close ? "API สั่งปิดออเดอร์" : "API แนะนำถือต่อ";

   v.status_text = StringFormat("%s: %s", v.should_close ? "CLOSE" : "HOLD", v.reason);
   return v;
}

#endif // __AURAQUANT_LLM_CLIENT_MQH__
