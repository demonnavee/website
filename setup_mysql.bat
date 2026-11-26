@echo off
title Import MediCare MySQL Database Schema

echo ===================================================================
echo     Importing MediCare Database Schema into MySQL Server
echo ===================================================================

set /p DB_USER="Enter MySQL Username [default: root]: "
if "%DB_USER%"=="" set DB_USER=root

set /p DB_PASS="Enter MySQL Password (leave blank if none): "

echo.
echo Executing database\schema.sql into MySQL...

if "%DB_PASS%"=="" (
    mysql -u %DB_USER% < database\schema.sql
) else (
    mysql -u %DB_USER% -p%DB_PASS% < database\schema.sql
)

if %ERRORLEVEL% equ 0 (
    echo.
    echo ===================================================================
    echo [SUCCESS] MySQL Database 'hospital_db' successfully created & seeded!
    echo ===================================================================
) else (
    echo.
    echo [ERROR] Failed to import database. Please verify MySQL service is running
    echo and mysql CLI is in your PATH.
)

pause
