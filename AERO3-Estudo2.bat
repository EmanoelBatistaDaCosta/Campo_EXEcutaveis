@echo off
title S.I.M.A.S.T.U.R.B.O - IFSP

:: ==========================================
:: CONFIGURAÇÃO DE CAMINHOS
:: ==========================================
set "THORIUM_EXE=%~dp011-Lazer\B-thorium_SSE3_138.0.7204.303\BIN\thorium.exe"
set "THORIUM_DATA=%~dp011-Lazer\B-thorium_SSE3_138.0.7204.303\USER_DATA"


echo      "OK, JARVIS - Amoleça meu PC!"

:: Diminui o volume do sistema (Evita sustos com a playlist)
powershell -Command "$w = New-Object -ComObject WScript.Shell; 1..15 | foreach {$w.SendKeys([char]174)}"

:: Verifica se o navegador existe
if not exist "%THORIUM_EXE%" (
    echo [!] ERRO: Thorium nao encontrado no caminho:
    echo "%THORIUM_EXE%"
    pause
    exit
)

reg add "HKCU\Software\Microsoft\ColorFiltering" /v "Active" /t REG_DWORD /d 1 /f >nul 2>&1
reg add "HKCU\Software\Microsoft\ColorFiltering" /v "FilterType" /t REG_DWORD /d 0 /f >nul 2>&1

reg add "HKCU\Software\Microsoft\Windows\CurrentVersion\CloudStore\Store\DefaultNetworkConfiguration\Cloud\default$windows.data.bluelightreduction.settings" /v "Data" /t REG_BINARY /d 02000000000000000000000000000000 /f >nul 2>&1

:: Forçar o Windows a aplicar as configurações de acessibilidade e registro imediatamente
powershell -NoProfile -Command "gzip -d; [void][Runtime.InteropServices.Marshal]::PreloadDll('user32.dll');" >nul 2>&1
timeout /t 1 /nobreak >nul


:: Abre o Thorium com os seus sites de estudo
start "" "%THORIUM_EXE%" --user-data-dir="%THORIUM_DATA%" --no-first-run ^
    "https://music.youtube.com/watch?v=PvUaMW4qgpw" ^
    "https://suap.ifsp.edu.br" ^
    "https://moodle.brt.ifsp.edu.br" ^
    "https://gemini.google.com/app?hl=pt-PT"

:: Pequena pausa para dar tempo do navegador abrir a janela ativa
timeout /t 3 /nobreak >nul

:: Comando PowerShell para simular "Win + Seta para a Esquerda" (Fixa o Thorium na metade esquerda)
powershell -Command "$wsh = New-Object -ComObject WScript.Shell; $wsh.SendKeys('^{ESC}'); Start-Sleep -m 100; $wsh.SendKeys('{ESC}'); Start-Sleep -m 200; [System.Windows.Forms.SendKeys]::SendWait('{LEFT}')"
:: Nota: Como o SendKeys puro às vezes falha com a tecla Windows, usamos a simulação clássica de Snap:
powershell -Command "$wsh = New-Object -ComObject WScript.Shell; $wsh.SendKeys('#{LEFT}')"

:: REINICIAR O EXPLORER (Garante a atualização visual completa)
taskkill /f /im explorer.exe >nul 2>&1
start explorer.exe
timeout /t 2 /nobreak >nul

echo      "PC AMOLECIDO SENHOR -> UMA BOA AULA!"

timeout /t 3 /nobreak >nul
exit