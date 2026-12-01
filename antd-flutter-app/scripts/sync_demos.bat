@echo off
setlocal
powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0sync_demos.ps1" %*
exit /b %errorlevel%
