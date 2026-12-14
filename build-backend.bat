@echo off
chcp 936 >nul
title Sky Take Out - Build Backend
cd /d "%~dp0"

set "MVN=mvn"
if exist "D:\IntelliJ IDEA 2025.3.3\plugins\maven\lib\maven3\bin\mvn.cmd" set "MVN=D:\IntelliJ IDEA 2025.3.3\plugins\maven\lib\maven3\bin\mvn.cmd"

echo using maven: %MVN%
call "%MVN%" -s tools\settings.xml -DskipTests package
if errorlevel 1 (
  echo [ERROR] build failed
  pause
  exit /b 1
)
echo.
echo [OK] sky-server\target\sky-server-1.0-SNAPSHOT.jar
pause
