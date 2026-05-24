@echo off

set PROJECT_DIR=E:\Progrimming\Python\My Apps\pass gen\password_generator_material_final_v1

cd /d "%PROJECT_DIR%"

set PYTHONPATH=src

python -m password_generator_app.cli %*