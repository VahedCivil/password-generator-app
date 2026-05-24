Write-Host ""
Write-Host "========================================="
Write-Host " PASSWORD GENERATOR APP REBUILD"
Write-Host "========================================="
Write-Host ""

# =========================================
# CLEAN PROJECT
# =========================================

powershell -ExecutionPolicy Bypass -File .\scripts\cleanup.ps1

# =========================================
# REMOVE OLD INSTALLATION
# =========================================

pip uninstall password-generator-app -y

# =========================================
# RUN TESTS
# =========================================

pytest -v

if ($LASTEXITCODE -ne 0) {
    Write-Host ""
    Write-Host "Tests failed."
    exit 1
}

# =========================================
# BUILD PACKAGE
# =========================================

python -m build

if ($LASTEXITCODE -ne 0) {
    Write-Host ""
    Write-Host "Build failed."
    exit 1
}

# =========================================
# CHECK PACKAGE
# =========================================

python -m twine check dist/*

if ($LASTEXITCODE -ne 0) {
    Write-Host ""
    Write-Host "Twine check failed."
    exit 1
}

# =========================================
# INSTALL PACKAGE
# =========================================

pip install dist\password_generator_app-1.0.0-py3-none-any.whl --force-reinstall

if ($LASTEXITCODE -ne 0) {
    Write-Host ""
    Write-Host "Installation failed."
    exit 1
}

Write-Host ""
Write-Host "========================================="
Write-Host " REBUILD COMPLETED SUCCESSFULLY"
Write-Host "========================================="
Write-Host ""

Write-Host "Test commands:"
Write-Host ""

Write-Host "passgen --length 24"
Write-Host "password-generator --length 24"
Write-Host "passgen gui"
Write-Host "password-generator gui"