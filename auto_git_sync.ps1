<#
.SYNOPSIS
    Watches this repository for file changes and automatically commits & pushes to GitHub (origin main).
.DESCRIPTION
    Polls `git status --porcelain` every few seconds (safe with OneDrive & MetaEditor atomic saves),
    waits for edits to settle (debounce), then commits and pushes to GitHub.
    Respects `.gitignore` and refuses to push if `.env` is somehow staged.
#>
param(
    [int]$IntervalSeconds = 5,
    [int]$DebounceSeconds = 3
)

$ErrorActionPreference = "Continue"
$RepoRoot = Split-Path -Parent $MyInvocation.MyCommand.Path
Set-Location $RepoRoot

Write-Host "========================================" -ForegroundColor Cyan
Write-Host " Auto GitHub Sync started for: $RepoRoot" -ForegroundColor Cyan
Write-Host " Remote: origin / main (Ctrl+C to stop)" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan

$lastSnapshot = ""

while ($true) {
    try {
        $status = (git status --porcelain 2>$null) -join "`n"

        if ($status -and $status -ne $lastSnapshot) {
            # Wait briefly so rapid multi-file saves settle into one commit
            Start-Sleep -Seconds $DebounceSeconds
            $settledStatus = (git status --porcelain 2>$null) -join "`n"

            if ($settledStatus) {
                $lines = $settledStatus -split "`n" | Where-Object { $_.Trim() -ne "" }

                # Safety guard: never commit .env
                if ($lines | Where-Object { $_ -match '(^|\s|/)\.env$' }) {
                    Write-Host "[$(Get-Date -Format 'HH:mm:ss')] SKIPPED: .env detected in status!" -ForegroundColor Red
                    $lastSnapshot = $settledStatus
                    Start-Sleep -Seconds $IntervalSeconds
                    continue
                }

                $changedFiles = ($lines | ForEach-Object { $_.Substring(3).Trim() }) | Select-Object -First 3
                $summary = $changedFiles -join ", "
                if ($lines.Count -gt 3) {
                    $summary += " (+$($lines.Count - 3) more)"
                }
                $timestamp = Get-Date -Format "yyyy-MM-dd HH:mm:ss"
                $msg = "Auto-sync ($timestamp): $summary"

                git add -A | Out-Null
                git commit -m $msg | Out-Null
                if ($LASTEXITCODE -eq 0) {
                    git push origin main 2>&1 | ForEach-Object { Write-Host $_ }
                    if ($LASTEXITCODE -eq 0) {
                        Write-Host "[$timestamp] Pushed to GitHub: $summary" -ForegroundColor Green
                    } else {
                        Write-Host "[$timestamp] Push failed (will retry on next change)." -ForegroundColor Yellow
                    }
                }
                $lastSnapshot = (git status --porcelain 2>$null) -join "`n"
            }
        }
    } catch {
        Write-Host "[$(Get-Date -Format 'HH:mm:ss')] Error: $_" -ForegroundColor Red
    }

    Start-Sleep -Seconds $IntervalSeconds
}
