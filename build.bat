@echo off
setlocal enabledelayedexpansion
title Build MediCare Hospital System

echo ===================================================================
echo       Building MediCare Hospital Appointment Booking System
echo ===================================================================

:: Detect javac
set "JAVAC_CMD=javac"
where javac >nul 2>nul
if %ERRORLEVEL% neq 0 (
    if exist "%USERPROFILE%\AppData\Roaming\Code\User\globalStorage\pleiades.java-extension-pack-jdk\java\21\bin\javac.exe" (
        set "JAVAC_CMD=%USERPROFILE%\AppData\Roaming\Code\User\globalStorage\pleiades.java-extension-pack-jdk\java\21\bin\javac.exe"
    ) else if exist "C:\Program Files\Java\jdk-21\bin\javac.exe" (
        set "JAVAC_CMD=C:\Program Files\Java\jdk-21\bin\javac.exe"
    ) else if exist "C:\Program Files\Java\jdk-17\bin\javac.exe" (
        set "JAVAC_CMD=C:\Program Files\Java\jdk-17\bin\javac.exe"
    ) else (
        echo [ERROR] javac compiler not found in PATH or standard directories.
        echo Please ensure Java JDK 17+ is installed.
        pause
        exit /b 1
    )
)

echo Using Java Compiler: "!JAVAC_CMD!"

:: Create bin directory
if not exist "bin" mkdir "bin"

:: Gather source files with forward slashes and quotes to handle spaces safely
echo Collecting Java source files...
powershell -NoProfile -Command "$paths = Get-ChildItem -Recurse -Filter '*.java' src | ForEach-Object { '\"' + ($_.FullName.Replace('\', '/')) + '\"' }; [System.IO.File]::WriteAllLines('sources.txt', $paths)"

:: Compile
echo Compiling project classes...
"!JAVAC_CMD!" -encoding UTF-8 -d bin -cp "bin;lib/*;resources" @sources.txt
if %ERRORLEVEL% neq 0 (
    echo [ERROR] Compilation failed!
    del sources.txt >nul 2>nul
    pause
    exit /b %ERRORLEVEL%
)

del sources.txt >nul 2>nul

:: Copy resources to bin
if not exist "bin\resources" mkdir "bin\resources"
xcopy /y /e /i "resources" "bin\resources" >nul 2>nul

echo ===================================================================
echo [SUCCESS] Compilation completed successfully!
echo You can now launch the application using: run.bat
echo ===================================================================
pause
