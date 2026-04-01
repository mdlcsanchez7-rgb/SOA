@echo off
REM SOA — Rollback al último backup

set RD=C:\soa\rollback
set WS=C:\soa\workspace

for /f "delims=" %%a in ('dir /b /o-d "%RD%\*.bak" 2^>nul') do (
    set ULT=%%a & goto :found
)

echo [ERROR] No hay backups & exit /b 1

:found
for /f "tokens=1 delims=_" %%b in ("%ULT%") do set NOM=%%b

copy /y "%RD%\%ULT%" "%WS%\%NOM%" >nul && echo [OK] Restaurado: %NOM%