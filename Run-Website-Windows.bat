@echo off
setlocal EnableExtensions
cd /d "%~dp0"
title Website Launcher

 echo.
echo ==========================================
echo          WEBSITE STARTER
echo ==========================================
echo.

if not exist "package.json" (
  echo ERROR: package.json was not found.
  echo Please place this BAT file in the main project folder,
  echo beside package.json, then run it again.
  echo.
  pause
  exit /b 1
)

where node >nul 2>nul
if errorlevel 1 (
  echo ERROR: Node.js was not found.
  echo Install Node.js, restart Windows, and try again.
  echo.
  pause
  exit /b 1
)

where npm >nul 2>nul
if errorlevel 1 (
  echo ERROR: npm was not found. Reinstall Node.js and try again.
  echo.
  pause
  exit /b 1
)

echo Node.js version:
node --version
echo.

if not exist "node_modules" (
  echo Installing website packages. Please wait...
  call npm install
  if errorlevel 1 goto install_failed
)

rem Approve and rebuild esbuild if this npm version blocks install scripts.
call npm install-scripts approve esbuild >nul 2>nul
call npm rebuild esbuild
if errorlevel 1 goto rebuild_failed

echo.
echo Starting the website server...
echo Keep this black window open while using the website.
echo The browser will open at http://localhost:5173
start "" cmd /c "ping 127.0.0.1 -n 6 >nul & start http://localhost:5173"
call npm run dev -- --host 127.0.0.1

echo.
echo The website server has stopped.
pause
exit /b 0

:install_failed
echo.
echo ERROR: Package installation failed.
echo Check your internet connection, then run this file again.
pause
exit /b 1

:rebuild_failed
echo.
echo ERROR: esbuild could not be prepared.
echo Please send a screenshot of this window for help.
pause
exit /b 1
