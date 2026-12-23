@echo off
title S.I.M.A.S.T.U.R.B.O - IFSP
color 0B

set "THORIUM_EXE=%~dp011-Lazer\B-thorium_SSE3_138.0.7204.303\BIN\thorium.exe"
set "THORIUM_DATA=%~dp011-Lazer\B-thorium_SSE3_138.0.7204.303\USER_DATA"
set "PENDRIVE=E:\"

echo =====================================================
echo     "OK, JARVIS - Amoleça meu PC!"
echo =====================================================

powershell -Command "$w = New-Object -ComObject WScript.Shell; 1..50 | foreach {$w.SendKeys([char]174)}"

if not exist "%THORIUM_EXE%" (
    echo [!] ERRO: Thorium nao encontrado no caminho:
    echo "%THORIUM_EXE%"
    pause
    exit
)

start "" "%THORIUM_EXE%" --user-data-dir="%THORIUM_DATA%" --no-first-run ^
    "https://music.youtube.com/playlist?list=PLgBkGR8TaUHzuXg8joYe4NtPyOWDafHjw" ^
    "https://suap.ifsp.edu.br" ^
    "https://moodle.brt.ifsp.edu.br" ^
    "https://run.intra.brt.ifsp.edu.br" ^
    "https://gemini.google.com/app?hl=pt-PT"


reg add "HKCU\Software\Microsoft\Windows\CurrentVersion\CloudStore\Store\DefaultNetworkConfiguration\Cloud\default$windows.data.bluelightreduction.settings" /v "Data" /t REG_BINARY /d 02000000000000000000000000000000 /f >nul 2>&1
reg add "HKCU\Software\Microsoft\ColorFiltering" /v "Active" /t REG_DWORD /d 1 /f >nul 2>&1
reg add "HKCU\Software\Microsoft\ColorFiltering" /v "FilterType" /t REG_DWORD /d 0 /f >nul 2>&1

powershell -NoProfile -Command ^
    "$ps = [PowerShell]::Create();" ^
    "Rundll32.exe user32.dll,UpdatePerUserSystemParameters 1, True;" ^
	taskkill /f /im explorer.exe & start explorer.exe

echo.
echo =====================================================
echo     "PC AMOLECIDO SENHOR>_ UMA BOA AULA!"
echo =====================================================
timeout /t 3 /nobreak >nul
exit
