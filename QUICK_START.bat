@echo off
echo ╔════════════════════════════════════════════════════════╗
echo ║          JOBREADY - QUICK START SERVER                ║
echo ╚════════════════════════════════════════════════════════╝
echo.
echo Starting development server...
echo.

REM Check if Python is installed
python --version >nul 2>&1
if %errorlevel% neq 0 (
    echo ❌ Python not found!
    echo.
    echo Please install Python from: https://www.python.org/
    echo.
    pause
    exit /b 1
)

REM Start the Python server
python run_server.py

pause
