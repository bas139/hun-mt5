@echo off
chcp 65001 >nul
set OPENBLAS_NUM_THREADS=1
set OMP_NUM_THREADS=1
cd /d "%~dp0"
echo ============================================================
echo   AuraQuant Live Profit/Loss Scorecard (By Engine & Symbol)
echo ============================================================
".\.venv\Scripts\python.exe" magic_scorecard.py --days 30
pause
