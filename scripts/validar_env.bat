@echo off
REM SOA — Validar .env antes de arrancar n8n

if not exist C:\soa\.env (echo [FATAL] No existe C:\soa\.env & pause & exit /b 1)

set ERRORES=0

for /f "usebackq tokens=1,2 delims==" %%a in ("C:\soa\.env") do (
    if not "%%a"=="" if not "%%a:~0,1%"=="#" set "%%a=%%b"
)

call :check "OPENROUTER_API_KEY"    "%OPENROUTER_API_KEY%"
call :check "OPENAI_API_KEY"        "%OPENAI_API_KEY%"
call :check "ANTHROPIC_API_KEY"     "%ANTHROPIC_API_KEY%"
call :check "VPS_HOST"              "%VPS_HOST%"
call :check "VPS_USER"              "%VPS_USER%"
call :check "VPS_SSH_KEY_PATH"      "%VPS_SSH_KEY_PATH%"
call :check "WA_API_URL"            "%WA_API_URL%"
call :check "WA_API_KEY"            "%WA_API_KEY%"
call :check "WA_NUMERO_AUTORIZADO"  "%WA_NUMERO_AUTORIZADO%"
call :check "N8N_PORT"              "%N8N_PORT%"
call :check "N8N_WEBHOOK_KEY"       "%N8N_WEBHOOK_KEY%"
call :check "NGROK_AUTH_TOKEN"      "%NGROK_AUTH_TOKEN%"

echo.
if %ERRORES%==0 (echo [OK] Todas las variables presentes) else (echo [ERROR] %ERRORES% variable(s) faltante(s) en .env & pause & exit /b 1)

pause & exit /b 0

:check
if "%~2"=="" (echo   [FALTA] %~1 & set /a ERRORES+=1) else echo   [OK]    %~1
goto :eof