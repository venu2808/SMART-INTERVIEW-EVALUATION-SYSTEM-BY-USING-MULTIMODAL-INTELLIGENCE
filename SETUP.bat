@echo off
title SmartInterview.AI Setup
color 0B
echo.
echo  =========================================
echo   SmartInterview.AI - Automated Installer
echo  =========================================
echo.
echo  This script will:
echo  1. Install required Python packages.
echo  2. Setup your MySQL database automatically.
echo.

echo Installing Python dependencies...
cd /d "%~dp0backend"
pip install -r requirements.txt
if %ERRORLEVEL% NEQ 0 (
    echo.
    echo [ERROR] Failed to install dependencies. Make sure Python and PIP are installed!
    pause
    exit /b
)

echo.
echo Dependencies installed successfully.
echo Now setting up the database...
echo.

python install.py

echo.
pause
