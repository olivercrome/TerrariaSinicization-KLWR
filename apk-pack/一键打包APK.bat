@echo off
chcp 65001 >nul
title Terraria CN APK Packer (local / apktool)
cd /d "%~dp0"

echo ==============================================================
echo   Terraria CN APK Packer  (local, no cloud)
echo ==============================================================
echo   input\       : put the ORIGINAL game apk here
echo   smali-patch\ : optional .smali overrides (same tree as apktool output)
echo   output\      : repacked + signed apk is written here
echo --------------------------------------------------------------
echo   data.unity3d is picked automatically from the cn project:
echo     ..\TerrariaSinicization-KLWR\output\data_*.unity3d
echo   (newest file wins; run the cn project build first)
echo ==============================================================
echo.

powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0Pack-APK.ps1"
echo.
pause
