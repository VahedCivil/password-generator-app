# ============================================
# Password Generator - Release Script
# ============================================

Write-Host ""
Write-Host "Running cleanup..." -ForegroundColor Cyan
.\scripts\cleanup.ps1

Write-Host ""
Write-Host "Running tests..." -ForegroundColor Cyan
pytest -v

Write-Host ""
Write-Host "Building package..." -ForegroundColor Cyan
python -m build

Write-Host ""
Write-Host "Release process completed." -ForegroundColor Green