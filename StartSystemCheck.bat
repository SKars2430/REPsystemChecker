@echo off
REM the PowerShell script
powershell -NoProfile -ExecutionPolicy Bypass -File "C:\Powershell-scripts\SystemCheck\REPsystemChecker\SystemCheck.ps1"

REM message about report location
echo A report file was created in C:\Powershell-scripts\SystemCheck\REPsystemChecker\reports
echo Press any key to close...
pause >nul
