@echo off
chcp 65001 >nul
cd /d "%~dp0"
if not exist "build\video-server.js" (
  echo [ERROR] build\video-server.js not found.
  pause
  exit /b 1
)
where node >nul 2>nul
if errorlevel 1 (
  echo [ERROR] Node.js is not installed. Please install Node.js first.
  pause
  exit /b 1
)
echo ===================================================
echo   Lu Shixiong Video Workbench - Local Mode
echo   Keep this window open while using the workbench.
echo   Browser will open automatically at http://127.0.0.1:18765/
echo ===================================================
node "build\video-server.js"
if errorlevel 1 pause
