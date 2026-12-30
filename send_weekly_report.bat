@echo off
cd /d "%~dp0"
if "%~1"=="" (
  .venv\Scripts\python.exe mt5_weekly_email.py --preview --days 7
  pause
) else (
  .venv\Scripts\python.exe mt5_weekly_email.py %*
  pause
)
