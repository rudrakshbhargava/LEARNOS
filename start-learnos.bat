@echo off
title RUDRAX — Your knowledge. Your pace. Your space.
cd /d "%~dp0"
if exist "%LOCALAPPDATA%\Programs\RUDRAX\RUDRAX.exe" (
  start "" "%LOCALAPPDATA%\Programs\RUDRAX\RUDRAX.exe"
  exit /b 0
)
if exist "release\win-unpacked\RUDRAX.exe" (
  start "" "release\win-unpacked\RUDRAX.exe"
  exit /b 0
)
echo Building and launching RUDRAX...
call npm.cmd run dev
