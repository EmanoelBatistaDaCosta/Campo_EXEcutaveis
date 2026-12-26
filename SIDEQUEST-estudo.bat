@echo off
title S.I.M.A.S.T.U.R.B.O - IFSP
color 0B

:: CONFIGURAÇÃO DOS NOVOS CAMINHOS (PENDrive F:)
set "VM_S=C:\VM Lucas"
set "VBOX_EXE=C:\Program Files\Oracle\VirtualBox\VirtualBox.exe"
start firefox -private-window "https://addons.mozilla.org/pt-BR/firefox/addon/ublock-origin/" ^
				"https://youtube.com" ^
				"https://music.youtube.com" ^
				"https://soundcloud.com"


echo =====================================================
echo     "OK, JARVIS - Amoleca meu PC!"
echo =====================================================

:: Ativa o Mudo (Garante volume no zero instantaneamente)
powershell -Command "$w = New-Object -ComObject WScript.Shell; 1..50 | foreach {$w.SendKeys([char]174)}"
if not exist "%THORIUM_EXE%" (
    powershell -Command "$w = New-Object -ComObject WScript.Shell; $w.SendKeys([char]173)"
    pause
    exit
)

:: 1. Garante que o filtro de escala de cinza está ativo no registro
reg add "HKCU\Software\Microsoft\ColorFiltering" /v "Active" /t REG_DWORD /d 1 /f >nul 2>&1
reg add "HKCU\Software\Microsoft\ColorFiltering" /v "FilterType" /t REG_DWORD /d 0 /f >nul 2>&1

:: 2. Aplica a Luz Noturna no registro
reg add "HKCU\Software\Microsoft\Windows\CurrentVersion\CloudStore\Store\DefaultNetworkConfiguration\Cloud\default$windows.data.bluelightreduction.settings" /v "Data" /t REG_BINARY /d 02000000000000000000000000000000 /f >nul 2>&1

:: 3. Ativa o filtro de tela usando o atalho (Win + Ctrl + C)
powershell -Command "Add-Type -AssemblyName System.Windows.Forms; [System.Windows.Forms.SendKeys]::SendWait('^#{C}')"
powershell -NoProfile -Command "gzip -d; [void][Runtime.InteropServices.Marshal]::PreloadDll('user32.dll');" >nul 2>&1

:: 4. Abrir o Oracle VirtualBox (se estiver instalado no PC)
if exist "%VBOX_EXE%" (
    echo [^+] Iniciando Oracle VirtualBox...
    start "" "%VBOX_EXE%"
) else (
    echo [!] AVISO: VirtualBox nao encontrado no caminho padrao do PC.
)

timeout /t 2 /nobreak >nul

:: Organizar janela na metade esquerda (Snap Assist - Win + Seta Esquerda)
powershell -Command "$wsh = New-Object -ComObject WScript.Shell; $wsh.SendKeys('#{LEFT}')"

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