@echo off
REM SOA — Monitoreo VPS · configurar como Tarea Programada cada 5 min

set VPS=159.65.233.80
set LOG=C:\soa\logs\monitoreo.log

if not exist C:\soa\logs mkdir C:\soa\logs

ping -n 3 %VPS% >nul 2>&1

if %errorlevel%==0 (
    echo %date% %time% — VPS OK >> %LOG%
) else (
    echo %date% %time% — VPS CAIDO >> %LOG%
    curl -s -X POST "http://localhost:5678/webhook/alerta-vps" ^
         -H "Content-Type: application/json" ^
         -d "{\"mensaje\":\"ALERTA: VPS caido %date% %time%\"}" >nul
)