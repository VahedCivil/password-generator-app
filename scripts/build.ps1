# ============================================
# Password Generator - Build Script
# ============================================

Write-Host ""
Write-Host "Building package..." -ForegroundColor Cyan

python -m build

Write-Host ""
Write-Host "Build completed." -ForegroundColor Green