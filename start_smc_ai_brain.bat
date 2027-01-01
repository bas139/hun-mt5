@echo off
cd /d "%~dp0"
echo ============================================================
echo   AuraQuant SMC-AI Autonomous Brain (Calibrated ML + SHAP)
echo   Symbols: XAUUSDm, BTCUSDm, XAUUSDc, BTCUSDc -> MT5 Common\Files\aq_smc_ai\
echo ============================================================
".\.venv\Scripts\python.exe" run_smc_ai_brain.py --live --symbols XAUUSDm,BTCUSDm,XAUUSDc,BTCUSDc --interval 15
pause
