#!/bin/bash
cd "$(dirname "$0")"

if ! command -v node >/dev/null 2>&1 || ! command -v npm >/dev/null 2>&1; then
  echo "Node.js نصب نیست. نسخه LTS را از https://nodejs.org نصب کن و دوباره این فایل را اجرا کن."
  read -r -p "برای خروج Enter بزن..."
  exit 1
fi

if [ ! -d node_modules ]; then
  echo "در حال نصب وابستگی‌ها؛ این مرحله به اینترنت نیاز دارد..."
  npm install || { echo "نصب ناموفق بود."; read -r -p "برای خروج Enter بزن..."; exit 1; }
fi

echo "سایت در حال اجراست: http://localhost:5173/"
echo "برای توقف، Ctrl+C را بزن."
if command -v open >/dev/null 2>&1; then
  (sleep 3; open http://localhost:5173/) &
elif command -v xdg-open >/dev/null 2>&1; then
  (sleep 3; xdg-open http://localhost:5173/) &
fi
npm run dev
