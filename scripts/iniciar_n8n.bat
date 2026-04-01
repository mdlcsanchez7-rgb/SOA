@echo off
REM SOA — Arrancar n8n + Ngrok

for /f "tokens=1,2 delims==" %%a in (C:\soa\.env) do (
    if "%%a"=="N8N_PORT"         set N8N_PORT=%%b
    if "%%a"=="NGROK_AUTH_TOKEN" set NGROK_TOKEN=%%b
)

netstat -ano | findstr :%N8N_PORT% >nul 2>&1
if %errorlevel%==0 (echo [ERROR] Puerto %N8N_PORT% en uso & pause & exit /b 1)

echo [OK] Puerto %N8N_PORT% libre

start "" n8n
timeout /t 3 /nobreak >nul
start "" ngrok http %N8N_PORT% --authtoken %NGROK_TOKEN%

echo [OK] n8n en http://localhost:%N8N_PORT% · Ngrok iniciado