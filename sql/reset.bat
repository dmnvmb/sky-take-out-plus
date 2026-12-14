@echo off
chcp 65001 >nul
title 重置苍穹外卖数据库
cd /d "%~dp0sql"

set "MYSQL=D:\MYSQL\mysql-8.0.34-winx64\bin\mysql.exe"
if not exist "%MYSQL%" set "MYSQL=mysql"

echo 使用 mysql 客户端: %MYSQL%
echo 正在导入 sky_take_out.sql ...
"%MYSQL%" -uroot -p1234 --default-character-set=utf8mb4 < sky_take_out.sql
if errorlevel 1 (
  echo [ERROR] 导入失败，请确认 MySQL 密码是否为 1234
  pause
  exit /b 1
)

echo.
echo [OK] 数据库已重置为演示数据
echo      11 张表 / 32 单订单 / 24 道菜品 / 3 个套餐
pause
