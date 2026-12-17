@echo off
chcp 65001 >nul
cd /d "%~dp0"
title رشته نامرئی مراقبت - اجرا

echo ============================================
echo   رشته نامرئی مراقبت - راه انداز پروژه
echo ============================================
echo.

where node >nul 2>nul
if errorlevel 1 (
  echo Node.js پيدا نشد.
  echo ابتدا نسخه LTS را از https://nodejs.org نصب کن.
  echo بعد اين فايل را دوباره اجرا کن.
  echo.
  pause
  exit /b 1
)

where npm >nul 2>nul
if errorlevel 1 (
  echo npm پيدا نشد. نصب Node.js را بررسي کن.
  pause
  exit /b 1
)

echo نسخه Node.js:
node --version
echo.

if not exist "node_modules" (
  echo بار اول است؛ فايل هاي موردنياز در حال نصب هستند.
  echo اين مرحله به اينترنت نياز دارد.
  call npm install
  if errorlevel 1 (
    echo.
    echo نصب ناموفق بود. اتصال اينترنت را بررسي کن و دوباره تلاش کن.
    pause
    exit /b 1
  )
)

echo.
echo سايت در حال اجراست. پنجره سرور را نبند.
start "Invisible Thread Dev Server" cmd /k "npm run dev"
timeout /t 3 /nobreak >nul
start "" http://localhost:5173/
echo مرورگر بايد باز شده باشد: http://localhost:5173/
echo براي متوقف کردن سايت، پنجره سرور را ببند يا Ctrl+C بزن.
pause
