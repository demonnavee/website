@echo off
setlocal enabledelayedexpansion
title MediCare Hospital Appointment Booking System

echo ===================================================================
echo       Launching MediCare Hospital Appointment Booking System
echo ===================================================================

:: Detect java runtime
set "JAVA_CMD=java"
where java >nul 2>nul
if %ERRORLEVEL% neq 0 (
    if exist "%USERPROFILE%\AppData\Roaming\Code\User\globalStorage\pleiades.java-extension-pack-jdk\java\21\bin\java.exe" (
        set "JAVA_CMD=%USERPROFILE%\AppData\Roaming\Code\User\globalStorage\pleiades.java-extension-pack-jdk\java\21\bin\java.exe"
    ) else if exist "C:\Program Files\Java\jdk-21\bin\java.exe" (
        set "JAVA_CMD=C:\Program Files\Java\jdk-21\bin\java.exe"
    ) else if exist "C:\Program Files\Java\jdk-17\bin\java.exe" (
        set "JAVA_CMD=C:\Program Files\Java\jdk-17\bin\java.exe"
    )
) else (
    :: If system default is Java 8, try modern JDK first
    if exist "%USERPROFILE%\AppData\Roaming\Code\User\globalStorage\pleiades.java-extension-pack-jdk\java\21\bin\java.exe" (
        set "JAVA_CMD=%USERPROFILE%\AppData\Roaming\Code\User\globalStorage\pleiades.java-extension-pack-jdk\java\21\bin\java.exe"
    )
)

echo Using Java Runtime: "!JAVA_CMD!"

:: Check if bin directory exists
if not exist "bin\com\hospital\Main.class" (
    echo [INFO] Binaries not found. Running build.bat first...
    call build.bat
)

:: Run the application
"!JAVA_CMD!" -cp "bin;lib/*;resources" com.hospital.Main

if %ERRORLEVEL% neq 0 (
    echo [ERROR] Application exited with error code %ERRORLEVEL%
    pause
)
