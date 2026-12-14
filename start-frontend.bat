@echo off
chcp 936 >nul
title Sky Take Out - Frontend
cd /d "%~dp0frontend"

if not exist "node_modules" (
  echo [INFO] installing frontend dependencies ...
  call npm install --registry=https://registry.npmmirror.com
)

echo ============================================
echo  admin console  -^>  http://localhost:5174/#/admin/login
echo  customer H5    -^>  http://localhost:5174/#/u/login
echo ============================================
call npm run dev
pause
