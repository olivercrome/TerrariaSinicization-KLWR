@echo off
chcp 65001 >nul
title Terraria CN Build - Update Chars
cd /d "%~dp0"
powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0Build-Local.ps1" -UpdateChars
echo.
pause
