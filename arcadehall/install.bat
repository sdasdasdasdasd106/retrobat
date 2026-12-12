@echo off
rem ArcadeHall customization for RetroBat. Double-click to run.
powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0apply-arcadehall.ps1" %*
pause
