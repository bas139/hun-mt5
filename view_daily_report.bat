@echo off
chcp 65001 > nul
"%~dp0.venv\Scripts\python.exe" "%~dp0mt5_daily_report.py" --days 7
echo.
echo Tip: For today only run: mt5_daily_report.py --days 1
echo      For 30 days run : mt5_daily_report.py --days 30
pause
