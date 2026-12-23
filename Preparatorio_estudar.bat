@echo off
title S.I.M.A.S.T.U.R.B.O - IFSP
color 0B
setlocal enabledelayedexpansion

:: ==============================================
:: CONFIGURAÇÕES
:: ==============================================

:: CONFIGURAÇÃO DOS NOVOS CAMINHOS (PENDrive F:)
start firefox -private-window 	"https://addons.mozilla.org/pt-BR/firefox/addon/ublock-origin/"
echo " Abra: https://suap.ifsp.edu.br , https://moodle.brt.ifsp.edu.br"

:: MENSAGEM INICIAL
:: ==============================================
cls
echo =====================================================
echo     "OK, JARVIS - Amoleca meu PC!"
echo =====================================================
echo.
timeout /t 2 /nobreak >nul
:: ==============================================
:: DESATIVA SOM
:: ==============================================
powershell -Command "$w = New-Object -ComObject WScript.Shell; 1..50 | foreach {$w.SendKeys([char]174)}"
:: ==============================================
:: ORGANIZA JANELA NA METADE ESQUERDA
:: ==============================================
echo [*] Organizando janela...
powershell -Command "$wsh = New-Object -ComObject WScript.Shell; $wsh.SendKeys('^{ESC}'); Start-Sleep -m 100; $wsh.SendKeys('{ESC}'); Start-Sleep -m 200; [System.Windows.Forms.SendKeys]::SendWait('{LEFT}')"
powershell -Command "(New-Object -ComObject WScript.Shell).SendKeys('#{LEFT}')" >nul 2>&1
powershell -Command "$wsh = New-Object -ComObject WScript.Shell; $wsh.SendKeys('#{LEFT}')"
:: ==============================================
:: ATIVA FILTRO DE ESCALA DE CINZA
:: ==============================================
echo [*] Ajustando cores da tela...
reg add "HKCU\Software\Microsoft\ColorFiltering" /v "FilterType" /t REG_DWORD /d 0 /f >nul 2>&1
reg add "HKCU\Software\Microsoft\ColorFiltering" /v "Active" /t REG_DWORD /d 1 /f >nul 2>&1
:: ==============================================
:: ATIVA LUZ NOTURNA (MODO PROTEÇÃO AOS OLHOS)
:: ==============================================
reg add "HKCU\Software\Microsoft\Windows\CurrentVersion\CloudStore\Store\Cache\DefaultAccount\$$windows.data.bluelightreduction.settings\Current" /v "Data" /t REG_BINARY /d 02000000000000000000000000000000 /f >nul 2>&1
:: ==============================================
:: ATUALIZA AS CONFIGURAÇÕES SEM REINICIAR O EXPLORER
:: ==============================================
powershell -Command "Add-Type -TypeDefinition 'using System; using System.Runtime.InteropServices; public class Win32 { [DllImport(\"user32.dll\")] public static extern int SendMessage(IntPtr hWnd, int Msg, IntPtr wParam, IntPtr lParam); }'; [Win32]::SendMessage((New-Object IntPtr -ArgumentList 0xFFFF), 0x1A, [IntPtr]::Zero, [IntPtr]::Zero)" >nul 2>&1
:: ==============================================
taskkill /f /im explorer.exe >nul 2>&1
start explorer.exe
timeout /t 3 /nobreak >nul
:: ==============================================

:: ==============================================
:: FINALIZAÇÃO
:: ==============================================
echo.
echo =====================================================
echo     "PC AMOLECIDO SENHOR -> UMA BOA AULA!"
echo =====================================================

endlocal
exit /b 0