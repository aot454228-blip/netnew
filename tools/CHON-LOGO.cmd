@echo off
cd /d "%~dp0.."
powershell -NoProfile -STA -ExecutionPolicy Bypass -File "tools\Tai-Logo.ps1" -ChonAnh
pause
