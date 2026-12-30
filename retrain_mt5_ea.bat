@echo off
cd /d "%~dp0"
echo Retraining AuraQuant LightGBM AI on latest MT5 candles and updating EA...
".venv\Scripts\python.exe" train_mt5_ai.py --bars 4500
pause
