@echo off
chcp 65001 >nul
set OPENBLAS_NUM_THREADS=1
set OMP_NUM_THREADS=1
cd /d "%~dp0"
echo ============================================================
echo   AuraQuant Autonomous AI Vision + Numeric Brain (v1.28)
echo   Gemini Multimodal Chart PNG + OHLC/SMC v2 + Auto Trade Ledger
echo   Symbols: BTCUSDm (M5), XAUUSDm (M15) to Common\Files\aq_smc_ai\
echo ============================================================
".\.venv\Scripts\python.exe" run_smc_ai_brain.py --live --mode vision --symbols BTCUSDm,XAUUSDm --interval 10 --allow-btc-weekend
pause
