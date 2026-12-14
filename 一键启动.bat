@echo off
chcp 936 >nul
title 苍穹外卖 - 一键启动（关闭本窗口即停止服务）
cd /d "%~dp0"

echo ============================================================
echo   苍穹外卖  Sky Take Out   -   一键启动
echo ============================================================
echo.

where java >nul 2>nul
if errorlevel 1 goto NO_JAVA
where node >nul 2>nul
if errorlevel 1 goto NO_NODE
if not exist "sky-server\target\sky-server-1.0-SNAPSHOT.jar" goto NO_JAR
if not exist "logs" md logs

call :PROBE 3306
if errorlevel 1 (
  echo [WARN] 未检测到 MySQL 3306 端口，后端可能连不上数据库
  echo        请先启动 MySQL 服务，再重新运行本脚本
  echo.
)

rem ---------------- backend ----------------
call :PROBE 8080
if not errorlevel 1 (
  echo [1/3] 后端已在运行 8080，跳过
  goto BACKEND_OK
)
echo [1/3] 启动后端 8080 ...（日志 logs\backend.log）
start /b "" java -jar "sky-server\target\sky-server-1.0-SNAPSHOT.jar" --server.port=8080 > "logs\backend.log" 2>&1
call :WAIT 8080 120
if errorlevel 1 (
  echo [WARN] 后端 120 秒内未就绪，请查看 logs\backend.log 中的报错
) else (
  echo       后端已就绪
)
:BACKEND_OK

rem ---------------- frontend ----------------
call :PROBE 5174
if not errorlevel 1 (
  echo [2/3] 前端已在运行 5174，跳过
  goto FRONTEND_OK
)
echo [2/3] 启动前端 5174 ...（日志 logs\frontend.log）
start /b "" /D "%~dp0frontend" node "node_modules\vite\bin\vite.js" > "logs\frontend.log" 2>&1
call :WAIT 5174 90
if errorlevel 1 (
  echo [WARN] 前端启动较慢，请查看 logs\frontend.log
) else (
  echo       前端已就绪
)
:FRONTEND_OK

echo [3/3] 打开浏览器...
start "" "http://localhost:5174/#/admin/login"

echo.
echo ------------------------------------------------------------
echo   管理后台   http://localhost:5174/#/admin/login    admin / 123456
echo   用户点餐   http://localhost:5174/#/u/login        点【微信一键登录】
echo   接口文档   http://localhost:8080/doc.html
echo ------------------------------------------------------------
echo   注意：关闭本窗口会同时停止前后端服务
echo   停止服务：双击 停止服务.bat
echo ------------------------------------------------------------
echo.
echo 服务运行中 ...

:KEEP
timeout /t 300 /nobreak >nul
goto KEEP

:PROBE
powershell -NoProfile -Command "$ok=$false; foreach($h in @('127.0.0.1','::1')){ try{ $c=New-Object Net.Sockets.TcpClient; $c.Connect($h,%1); $c.Close(); $ok=$true; break }catch{} }; if($ok){exit 0}else{exit 1}"
exit /b %errorlevel%

:WAIT
powershell -NoProfile -Command "$ok=$false; for($i=0;$i -lt %2;$i++){ foreach($h in @('127.0.0.1','::1')){ try{ $c=New-Object Net.Sockets.TcpClient; $c.Connect($h,%1); $c.Close(); $ok=$true }catch{} }; if($ok){break}; Start-Sleep -Seconds 1 }; if($ok){exit 0}else{exit 1}"
exit /b %errorlevel%

:NO_JAVA
echo [ERROR] 未检测到 Java，请先安装 JDK 8+ 并配置 JAVA_HOME
pause
exit /b 1

:NO_NODE
echo [ERROR] 未检测到 Node.js，请先安装 Node 16+
pause
exit /b 1

:NO_JAR
echo [ERROR] 未找到后端 jar，请先双击运行 build-backend.bat
pause
exit /b 1
