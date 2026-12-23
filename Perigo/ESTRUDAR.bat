@echo off
title S.I.M.A.S.T.U.R.B.O - IFSP
color 0B

:: 3. SIMULA O ATALHO (Win + Ctrl + C) VIA POWERSHELL
:: O código abaixo usa o recurso do .NET para simular o pressionamento das teclas juntas
powershell -Command "Add-Type -AssemblyName System.Windows.Forms; [System.Windows.Forms.SendKeys]::SendWait('^#{C}')"

:: CONFIGURAÇÃO DE CAMINHOS
set "THORIUM_EXE=%~dp011-Lazer\B-thorium_SSE3_138.0.7204.303\BIN\thorium.exe"
set "THORIUM_DATA=%~dp011-Lazer\B-thorium_SSE3_138.0.7204.303\USER_DATA"

echo =====================================================
echo     "OK, JARVIS - Amoleca meu PC!"
echo =====================================================

:: Ativa o Mudo (Garante volume no zero instantaneamente)
powershell -Command "$w = New-Object -ComObject WScript.Shell; $w.SendKeys([char]173)"

:: Verifica se o navegador existe
if not exist "%THORIUM_EXE%" (
    echo [!] ERRO: Thorium nao encontrado no caminho:
    echo "%THORIUM_EXE%"
    pause
    exit
)


:: Abrir o Navegador com os sites necessários
start "" "%THORIUM_EXE%" --user-data-dir="%THORIUM_DATA%" --no-first-run ^
    "https://music.youtube.com/watch?v=PvUaMW4qgpw" ^
    "https://suap.ifsp.edu.br" ^
    "https://moodle.brt.ifsp.edu.br" ^
    "https://gemini.google.com/app?hl=pt-PT"

timeout /t 2 /nobreak >nul

:: Organizar janela na metade esquerda (Snap Assist - Win + Seta Esquerda)
powershell -Command "$wsh = New-Object -ComObject WScript.Shell; $wsh.SendKeys('#{LEFT}')"
powershell -NoProfile -Command "gzip -d; [void][Runtime.InteropServices.Marshal]::PreloadDll('user32.dll');" >nul 2>&1

:: 1. Garante que o filtro de escala de cinza está ativo no registro
reg add "HKCU\Software\Microsoft\ColorFiltering" /v "FilterType" /t REG_DWORD /d 0 /f >nul 2>&1
reg add "HKCU\Software\Microsoft\ColorFiltering" /v "Active" /t REG_DWORD /d 1 /f >nul 2>&1

:: 2. Aplica a Luz Noturna no registro
reg add "HKCU\Software\Microsoft\Windows\CurrentVersion\CloudStore\Store\DefaultNetworkConfiguration\Cloud\default$windows.data.bluelightreduction.settings" /v "Data" /t REG_BINARY /d 02000000000000000000000000000000 /f >nul 2>&1

:: REINICIAR O EXPLORER (Garante a atualização visual completa)
powershell -NoProfile -Command ^
    "$ps = [PowerShell]::Create();" ^
    "Rundll32.exe user32.dll,UpdatePerUserSystemParameters 1, True;" ^
	taskkill /f /im explorer.exe & start explorer.exe

echo.
echo =====================================================
echo     "PC AMOLECIDO SENHOR -> UMA BOA AULA!"
echo =====================================================
timeout /t 3 /nobreak >nul
exit