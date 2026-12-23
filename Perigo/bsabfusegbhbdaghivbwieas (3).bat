@echo off
title Volume no Maximo + Videos YouTube
echo ============================================
echo   Configurando volume no MAXIMO...
echo ============================================

:: Maximiza o volume via PowerShell (50x tecla Volume Up)
powershell -ExecutionPolicy Bypass -Command ^
"$obj = New-Object -ComObject WScript.Shell; ^
for($i=0; $i -lt 50; $i++){$obj.SendKeys([char]175)}"

echo Volume definido ao MAXIMO!
echo.
echo Abrindo videos no Chrome e Firefox...
echo.

:: ============================================================
:: CHROME - Abre os 4 videos
:: ============================================================
start "" "C:\Program Files\Google\Chrome\Application\chrome.exe" ^
    "https://www.youtube.com/watch?v=zmW0D4ffvX0" ^
    "https://www.youtube.com/watch?v=BCkibOx14ik" ^
    "https://www.youtube.com/shorts/iCoTucjm3VM" ^
    "https://www.youtube.com/watch?v=bzW6zQyUXbs"

:: Aguarda 2 segundos antes de abrir o Firefox
timeout /t 2 /nobreak >nul

:: ============================================================
:: FIREFOX - Abre os 4 videos
:: ============================================================
start "" "C:\Program Files\Mozilla Firefox\firefox.exe" ^
    "https://www.youtube.com/watch?v=zmW0D4ffvX0" ^
    "https://www.youtube.com/watch?v=BCkibOx14ik" ^
    "https://www.youtube.com/shorts/iCoTucjm3VM" ^
    "https://www.youtube.com/watch?v=bzW6zQyUXbs"

echo.
echo ============================================
echo   Tudo pronto! Bons testes!
echo ============================================
echo.
pause
