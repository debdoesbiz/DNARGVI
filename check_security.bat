@echo off
setlocal EnableDelayedExpansion
title Windows Security Check & Scan

echo ======================================================
echo           SYSTEM SECURITY & MALWARE CHECK
echo ======================================================
echo.

:: Locate Windows Defender command-line tool
set "DEFENDER_PATH=%ProgramFiles%\Windows Defender\MpCmdRun.exe"

if not exist "%DEFENDER_PATH%" (
    echo [ERROR] Windows Defender CLI not found at default path.
    goto :FAIL
)

echo [1/3] Checking Microsoft Defender status...
powershell -NoProfile -Command "Get-MpComputerStatus | Select-Object AMServiceEnabled, RealTimeProtectionEnabled, AntivirusSignatureAge"
echo.

echo [2/3] Updating antivirus signatures from official Microsoft servers...
"%DEFENDER_PATH%" -SignatureUpdate
if %ERRORLEVEL% equ 0 (
    echo [OK] Antivirus definitions successfully updated.
) else (
    echo [WARNING] Definition update failed or already up to date.
)
echo.

echo [3/3] Initiating Quick Malware Scan...
echo Scanning common malware persistence areas. Please wait...
"%DEFENDER_PATH%" -Scan -ScanType 1
if %ERRORLEVEL% equ 0 (
    echo.
    echo [SUCCESS] Quick scan completed. No active threats detected.
) else (
    echo.
    echo [ALERT] Threats may have been detected or scan was interrupted.
    echo Check Windows Security Center: Start -^> Windows Security
)

:FAIL
echo.
echo ======================================================
echo Security check finished.
echo ======================================================
pause
