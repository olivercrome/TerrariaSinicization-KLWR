@echo off
chcp 65001 >nul
title Download apktool for Terraria APK Packer
cd /d "%~dp0"

set "DEST=%~dp0apktool.jar"
set "URL1=https://ghfast.top/https://github.com/iBotPeaches/Apktool/releases/download/v3.0.3/apktool_3.0.3.jar"
set "URL2=https://ghproxy.net/https://github.com/iBotPeaches/Apktool/releases/download/v3.0.3/apktool_3.0.3.jar"
set "URL3=https://github.com/iBotPeaches/Apktool/releases/download/v3.0.3/apktool_3.0.3.jar"

if exist "%DEST%" goto :exists

echo Downloading apktool 3.0.3 (~15 MB, mirror 1: ghfast.top) ...
echo.
curl -L --fail --connect-timeout 20 -o "%DEST%" "%URL1%"
goto :check

:exists
echo apktool.jar already exists - nothing to do.
dir "%DEST%"
echo.
echo Delete it first if you really want to re-download.
goto :end

:check
if not exist "%DEST%" goto :end
for %%A in ("%DEST%") do set "SIZE=%%~zA"
if %SIZE% GEQ 14000000 goto :ok

echo.
echo [WARN] size looks wrong: %SIZE% bytes (expected 15,000,000+), file may be truncated.
echo        retrying mirror 2: ghproxy.net ...
del "%DEST%"
curl -L --fail --connect-timeout 20 -o "%DEST%" "%URL2%"
if not exist "%DEST%" goto :end
for %%A in ("%DEST%") do set "SIZE=%%~zA"
if %SIZE% GEQ 14000000 goto :ok

echo.
echo [WARN] still wrong: %SIZE% bytes.
echo        retrying mirror 3: github direct (slow) ...
del "%DEST%"
curl -L --fail --connect-timeout 30 -o "%DEST%" "%URL3%"
if not exist "%DEST%" goto :end
for %%A in ("%DEST%") do set "SIZE=%%~zA"
if %SIZE% GEQ 14000000 goto :ok

echo.
echo [FAILED] all mirrors failed. Please download manually:
echo   %URL3%
echo   and save it as: %DEST%
if exist "%DEST%" del "%DEST%"
goto :end

:ok
echo.
echo [OK] apktool.jar ready (%SIZE% bytes)
echo      %DEST%

:end
echo.
pause
