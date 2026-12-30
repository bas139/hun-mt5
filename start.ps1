$ErrorActionPreference = "Stop"
Set-Location $PSScriptRoot

if (-not (Test-Path ".venv\Scripts\python.exe")) {
    Write-Host "Creating .venv with Python 3.13..." -ForegroundColor Cyan
    uv venv .venv --python 3.13
    uv pip install --python .venv\Scripts\python.exe -r requirements.txt
}

Write-Host ""
Write-Host "==================================================" -ForegroundColor Cyan
Write-Host "  AuraQuant MT5 - AI Chart Pattern Auto-Trader" -ForegroundColor Green
Write-Host "  Dashboard URL: http://127.0.0.1:8000" -ForegroundColor Yellow
Write-Host "  Press Ctrl+C to stop" -ForegroundColor DarkGray
Write-Host "==================================================" -ForegroundColor Cyan
Write-Host ""

Start-Process "http://127.0.0.1:8000"
.\.venv\Scripts\python.exe -m uvicorn src.api.main:app --host 127.0.0.1 --port 8000
