@echo off
TITLE SmartInterview - Database Exporter
color 0e

echo ==============================================================
echo        SmartInterview.AI - Database Exporter
echo ==============================================================
echo.
echo [INFO] This will export your database to 'smart_interview_data.sql'
echo [INFO] Looking for MySQL...

:: Try to find mysqldump
set "DUMP_PATH=mysqldump"
where mysqldump >nul 2>&1
if %errorlevel% neq 0 (
    set "DUMP_PATH=C:\Program Files\MySQL\MySQL Server 8.0\bin\mysqldump.exe"
)

"%DUMP_PATH%" -u root -pvenu@2808 smart_interview_db > smart_interview_data.sql

if %errorlevel% equ 0 (
    color 0a
    echo.
    echo [SUCCESS] Database exported to 'smart_interview_data.sql'
    echo [INFO] Move this file to the other laptop and import it!
) else (
    color 0c
    echo.
    echo [ERROR] Failed to export database. 
    echo Make sure your password 'venu@2808' is correct in this script.
)

pause
