@echo off
cd /d "%~dp0"
if not exist ".venv\Scripts\python.exe" (
    echo Virtual environment not found. Please run start.bat once first.
    pause
    exit /b 1
)
echo Starting AuraQuant MT5 Headless Auto-Trader (No Web UI)...
".venv\Scripts\python.exe" run_mt5_headless.py
pause
