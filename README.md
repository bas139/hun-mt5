# AuraQuant MT5 — AI Chart-Pattern Auto-Trading Bot & Dashboard

ระบบ AI วิเคราะห์รูปร่างกราฟอัตโนมัติ (Geometric Chart Patterns + Candlestick + Support/Resistance) ผสานโมเดล Machine Learning (**LightGBM**) และส่งคำสั่งซื้อขายอัตโนมัติผ่าน **MetaTrader 5** พร้อมโหมดจำลองพอร์ต (**Paper Demo**) และระบบทดสอบย้อนหลัง (**Out-of-Sample Backtest**)

---

## จุดเด่นของระบบ

1. **วิเคราะห์รูปร่างกราฟแบบ Causal (ไม่ Repaint / ไม่มี Future Leakage)**
   - **Chart Patterns (5 ตระกูล, 11 รูปแบบ):** Double Top, Double Bottom, Head & Shoulders, Inverse Head & Shoulders, Ascending Triangle, Descending Triangle, Symmetrical Triangle, Rising Wedge, Falling Wedge, Bullish Flag, Bearish Flag
   - **Candlestick Patterns:** Bullish/Bearish Engulfing, Bullish/Bearish Pin Bar (Hammer / Shooting Star), Morning/Evening Star, Inside Bar Breakout
   - **Support & Resistance:** คลัสเตอร์แนวรับ-แนวต้านอัตโนมัติจาก Swing High/Low พร้อมเส้น Neckline และ Trendline วาดทับบนกราฟจริง

2. **Machine Learning (LightGBM 3-Class Classifier)**
   - คำนวณความน่าจะเป็น `BUY / HOLD / SELL` จาก 36 Features (คะแนนรูปแบบกราฟ + ระยะแนวรับ/แนวต้าน + EMA/RSI/MACD/ADX/Bollinger/Stochastic/ATR + ช่วงเวลา Session)
   - ใช้ **Triple-Barrier Labeling** และ **Chronological Embargo Split** เพื่อป้องกันข้อมูลอนาคตรั่วไหล

3. **ระบบคุมความเสี่ยง (Risk Management) & Demo-First Safety**
   - คำนวณ **Lot Size อัตโนมัติ** ตามระยะ SL และ `% Risk ต่อไม้` (ค่าเริ่มต้น 1.0%)
   - **Daily Loss Limit** (หยุดเทรดอัตโนมัติเมื่อขาดทุนรายวันเกิน 3%) และ **Max Total Drawdown Limit** (10%)
   - เลื่อน SL เป็น **Breakeven** และ **ATR Trailing Stop** อัตโนมัติเมื่อออเดอร์มีกำไรตามเป้า R-Multiple
   - **Demo-First Guardrail:** บล็อกการส่งคำสั่งเข้าบัญชีจริง (Live) เว้นแต่ผู้ใช้จะกดเปิดอนุญาตในหน้าตั้งค่าด้วยตนเอง
   - มีปุ่ม **KILL SWITCH** สำหรับปิด Auto-Trade และปิดออเดอร์ทั้งหมดทันที

4. **รองรับทุกตลาดและเพิ่ม Symbol ได้อิสระ**
   - ค่าเริ่มต้น: `XAUUSD`, `EURUSD`, `GBPUSD`, `USDJPY`, `BTCUSD`, `US30`, `NAS100` (ไทม์เฟรม `M5`, `M15`, `M30`, `H1`, `H4`, `D1`)
   - เพิ่ม/ลบ Symbol และเปลี่ยน Timeframe ได้ทันทีจากหน้าเว็บ

---

## วิธีเปิดใช้งาน (Quick Start)

1. ดับเบิลคลิกไฟล์ `start.bat` หรือรันใน PowerShell:
   ```powershell
   .\start.ps1
   ```
2. เปิดเบราว์เซอร์ไปที่ `http://127.0.0.1:8000`
3. ระบบจะเริ่มในโหมด **PAPER DEMO** พร้อมสแกนกราฟทันที (ยังไม่ออกออเดอร์จริงจนกว่าคุณจะกดปุ่ม **AUTO TRADE: ON**)

---

## วิธีเชื่อมต่อ MetaTrader 5 (MT5)

1. ติดตั้งและเปิดโปรแกรม **MetaTrader 5** บน Windows แล้วล็อกอิน **บัญชี Demo** ของโบรกเกอร์คุณ
2. กดปุ่ม **Algo Trading** ด้านบนของโปรแกรม MT5 ให้เป็นสีเขียว (อนุญาต Automated Trading)
3. บนหน้าเว็บ AuraQuant กดปุ่ม **ตั้งค่า & MT5**
4. กรอก Path ของ `terminal64.exe` (ถ้าเปิด MT5 ค้างไว้แล้วสามารถเว้นว่างได้) หรือกรอก Login / Server / Password
5. กด **ทดสอบเชื่อมต่อ MT5** แล้วกด **เชื่อมต่อและสลับเป็น MT5**
6. ระบบจะจับคู่ชื่อ Symbol ที่มีต่อท้ายของแต่ละโบรกเกอร์ให้อัตโนมัติ (เช่น `XAUUSDm`, `XAUUSD.c`, `GOLD`) และจัดการ Filling Mode (`FOK`/`IOC`/`RETURN`) ให้อัตโนมัติ

---

## ทดสอบระบบด้วย Pytest

```powershell
.\.venv\Scripts\python.exe -m pytest -v
```

> **คำเตือนความเสี่ยง (Risk Disclaimer):** การเทรด Forex, ทองคำ, ดัชนี และคริปโตมีความเสี่ยงสูง ผลการทดสอบย้อนหลัง (Backtest) และความน่าจะเป็นจาก AI ไม่ได้รับประกันกำไรในอนาคต โปรดทดสอบบนบัญชี Paper Demo หรือ MT5 Demo จนมั่นใจก่อนใช้งานบัญชีจริงเสมอ
