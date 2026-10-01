@echo off
chcp 65001 >nul
title Terraria CN Build - ZITITIHUAN
cd /d "%~dp0"
rem Default output: LZ4-compressed bundle (~79MB), same content as the cloud CI release.
rem Need an uncompressed bundle (real data inside ~746MB)? Append  -NoCompress  to the line below.
powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0Build-Local.ps1" -Config ZITITIHUAN
echo.
pause
