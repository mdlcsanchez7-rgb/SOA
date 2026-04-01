@echo off
set ERRORES=0
node --version >nul 2>&1 && (for /f %%v in ('node --version') do echo [OK] Node.js %%v) || (echo [FALTA] Node.js & set /a ERRORES+=1)
claude --version >nul 2>&1 && (for /f %%v in ('claude --version') do echo [OK] Claude Code %%v) || (echo [FALTA] Claude Code - npm install -g @anthropic-ai/claude-code & set /a ERRORES+=1)
pwsh --version >nul 2>&1 && (for /f %%v in ('pwsh --version') do echo [OK] PowerShell %%v) || echo [AVISO] PowerShell 7 no encontrado
git --version >nul 2>&1 && (for /f %%v in ('git --version') do echo [OK] %%v) || (echo [FALTA] Git & set /a ERRORES+=1)
ssh -V >nul 2>&1 && echo [OK] OpenSSH Client || (echo [FALTA] OpenSSH Client & set /a ERRORES+=1)
ngrok version >nul 2>&1 && (for /f %%v in ('ngrok version') do echo [OK] Ngrok %%v) || (echo [FALTA] Ngrok v3 & set /a ERRORES+=1)
if exist C:\soa\.env (echo [OK] .env encontrado) else (echo [FALTA] C:\soa\.env & set /a ERRORES+=1)
echo.
if %ERRORES%==0 (echo [SOA] TODO OK) else (echo [SOA] %ERRORES% componentes faltantes)
pause
