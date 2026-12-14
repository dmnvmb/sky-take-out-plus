@echo off
chcp 936 >nul
title 停止苍穹外卖服务
cd /d "%~dp0"

echo 正在停止 8080 / 5174 端口进程...
powershell -NoProfile -Command "foreach($p in 8080,5174){ $c = Get-NetTCPConnection -LocalPort $p -State Listen -ErrorAction SilentlyContinue; if($c){ $c | Select-Object -ExpandProperty OwningProcess -Unique | ForEach-Object { try { Stop-Process -Id $_ -Force; Write-Host ('stopped port ' + $p + ' pid ' + $_) } catch {} } } else { Write-Host ('port ' + $p + ' not running') } }"
echo.
echo 完成
pause
