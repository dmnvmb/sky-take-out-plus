@echo off
chcp 936 >nul
title Sky Take Out - Backend
cd /d "%~dp0"

if not exist "sky-server\target\sky-server-1.0-SNAPSHOT.jar" (
  echo [ERROR] jar not found, run build-backend.bat first
  pause
  exit /b 1
)

echo ============================================
echo  Sky Take Out backend  -^>  http://localhost:8080
echo  API doc (knife4j)     -^>  http://localhost:8080/doc.html
echo ============================================
java -jar "sky-server\target\sky-server-1.0-SNAPSHOT.jar" --server.port=8080
pause
