@echo off
title Volume no Maximo + Multi Abas
echo ============================================
echo   Configurando volume no MAXIMO...
echo ============================================

:: Maximiza o volume via PowerShell (50x tecla Volume Up)
powershell -ExecutionPolicy Bypass -Command ^
"$obj = New-Object -ComObject WScript.Shell; ^
for($i=0; $i -lt 50; $i++){$obj.SendKeys([char]175)}"

echo Volume definido ao MAXIMO!
echo.
echo Abrindo abas no Chrome e Firefox...
echo.

:: ============================================================
:: CHROME - Abre todas as abas de uma vez
:: ============================================================
start "" "C:\Program Files\Google\Chrome\Application\chrome.exe" ^
    "https://www.youtube.com/@HowToBasic" ^
    "https://www.youtube.com/results?search_query=howtobasic" ^
    "https://www.google.com/search?tbm=isch&q=gassy+bowser" ^
    "https://www.google.com/search?tbm=isch&q=incredible+gassy" ^
    "https://www.google.com/search?tbm=isch&q=trump+chair+meme"

:: Aguarda 2 segundos antes de abrir o Firefox
timeout /t 2 /nobreak >nul

:: ============================================================
:: FIREFOX - Abre todas as abas de uma vez
:: ============================================================
start "" "C:\Program Files\Mozilla Firefox\firefox.exe" ^
    "https://www.youtube.com/@HowToBasic" ^
    "https://www.youtube.com/results?search_query=howtobasic" ^
    "https://www.google.com/search?tbm=isch&q=gassy+bowser" ^
    "https://www.google.com/search?tbm=isch&q=incredible+gassy" ^
    "https://www.google.com/search?tbm=isch&q=trump+chair+meme"

echo.
echo ============================================
echo   Tudo pronto! Aproveite!
echo ============================================
echo.
pause
