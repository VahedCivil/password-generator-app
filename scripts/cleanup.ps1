# ============================================
# Password Generator - Cleanup Script
# ============================================

Write-Host ""
Write-Host "Cleaning project..." -ForegroundColor Cyan

# Remove Python cache files
Get-ChildItem -Path . -Recurse -Force `
-Include "__pycache__", "*.pyc", "*.pyo" |
Remove-Item -Recurse -Force -ErrorAction SilentlyContinue

# Remove pytest cache
Remove-Item -Recurse -Force .pytest_cache -ErrorAction SilentlyContinue

# Remove build artifacts
Remove-Item -Recurse -Force build -ErrorAction SilentlyContinue
Remove-Item -Recurse -Force dist -ErrorAction SilentlyContinue

# Remove egg-info directories
Get-ChildItem -Recurse -Directory -Filter "*.egg-info" |
Remove-Item -Recurse -Force -ErrorAction SilentlyContinue

# Remove temporary files
Get-ChildItem -Recurse -Include "*.tmp","*.log" |
Remove-Item -Force -ErrorAction SilentlyContinue

Write-Host ""
Write-Host "Project cleaned successfully." -ForegroundColor Green