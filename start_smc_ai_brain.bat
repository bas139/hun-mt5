@echo off
cd /d "%~dp0"
echo ============================================================
echo   AuraQuant Autonomous AI Vision + Numeric Brain (v1.22)
echo   Gemini Multimodal Chart PNG + OHLC/SMC/ML to MT5 Bridge
echo   Symbols: BTCUSDm (M5), XAUUSDm (M15) to Common\Files\aq_smc_ai\
echo ============================================================
".\.venv\Scripts\python.exe" run_smc_ai_brain.py --live --mode vision --symbols BTCUSDm,XAUUSDm --interval 10 --allow-btc-weekend
pause
