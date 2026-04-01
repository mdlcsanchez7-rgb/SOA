@echo off
REM SOA — Limpieza post-ciclo

if exist C:\soa\temp\* (
    del /q /f C:\soa\temp\*
    for /d %%i in (C:\soa\temp\*) do rmdir /s /q "%%i"
)

forfiles /p C:\soa\rollback /m *.bak /d -7 /c "cmd /c del @path" 2>nul

echo. > C:\soa\workspace\archivo_activo.txt

echo [SOA] Limpieza completada: %date% %time%