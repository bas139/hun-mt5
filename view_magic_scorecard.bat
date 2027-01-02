@echo off
cd /d "%~dp0"
echo ============================================================
echo   AuraQuant Weekly Magic Scorecard & Slippage Audit
echo ============================================================
".\.venv\Scripts\python.exe" magic_scorecard.py --days 14
pause
