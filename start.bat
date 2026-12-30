@echo off
cd /d "%~dp0"
if not exist ".venv\Scripts\python.exe" (
    echo Creating .venv and installing dependencies...
    uv venv .venv --python 3.13
    uv pip install --python .venv\Scripts\python.exe -r requirements.txt
)
echo.
echo ==================================================
echo   AuraQuant MT5 - AI Chart Pattern Auto-Trader
echo   Dashboard URL: http://127.0.0.1:8000
echo ==================================================
echo.
start "" "http://127.0.0.1:8000"
".venv\Scripts\python.exe" -m uvicorn src.api.main:app --host 127.0.0.1 --port 8000
pause
