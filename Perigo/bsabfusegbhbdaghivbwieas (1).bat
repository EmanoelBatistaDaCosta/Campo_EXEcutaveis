@echo off
title Volume no Maximo
echo ============================================
echo   Configurando volume no MAXIMO...
echo ============================================

:: Usa PowerShell para definir o volume em 100%
powershell -Command "[audio]" 2>nul

:: Metodo principal: NirCmd (se disponivel)
:: nircmd.exe setsysvolume 65535

:: Metodo via PowerShell - aumenta volume ao maximo
powershell -ExecutionPolicy Bypass -Command ^
"$obj = New-Object -ComObject WScript.Shell; ^
for($i=0; $i -lt 50; $i++){$obj.SendKeys([char]175)}"

echo.
echo Volume definido ao MAXIMO!
echo.

:: Abre o YouTube com um video alto para testar
echo Abrindo video de teste no navegador...
start "" "https://www.youtube.com/watch?v=dQw4w9WgXcQ"

echo.
echo Pronto! Verifique o volume na barra de tarefas.
pause
