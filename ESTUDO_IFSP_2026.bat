@echo off
title Ambiente de Estudo - IFSP 2026
color 0B

:: =====================================================
:: CONFIGURACAO DE CAMINHOS
:: =====================================================
set "THORIUM_EXE=%~dp011-Lazer\B-thorium_SSE3_138.0.7204.303\BIN\thorium.exe"
set "THORIUM_DATA=%~dp011-Lazer\B-thorium_SSE3_138.0.7204.303\USER_DATA"

echo =====================================================
echo     INICIANDO AMBIENTE DE ESTUDO (IFSP - 2026)
echo =====================================================

:: [1/4] SILENCIAR AUDIO (Segurança para a aula)
echo [1/4] Silenciando volume completamente...
powershell -Command "$w = New-Object -ComObject WScript.Shell; 1..50 | foreach {$w.SendKeys([char]174)}"

:: [2/4] VERIFICAÇÃO DE ARQUIVOS
if not exist "%THORIUM_EXE%" (
    echo [!] ERRO: Thorium nao encontrado no caminho:
    echo "%THORIUM_EXE%"
    pause
    exit
)

:: [3/4] ABRIR THORIUM COM ABAS E LOGINS PERSISTENTES
echo [2/4] Abrindo Thorium (Suas contas ficarao salvas no pendrive)...
:: Removido o modo --app isolado para garantir que o login seja compartilhado entre as abas
start "" "%THORIUM_EXE%" --user-data-dir="%THORIUM_DATA%" --no-first-run "https://music.youtube.com" "https://youtube.com" "https://claude.ai" "https://pomofocus.io" "https://proton.me/mail"

:: [4/4] FILTRO DE LUZ NOTURNA
echo [3/4] Aplicando filtro de luz noturna...
reg add "HKCU\Software\Microsoft\Windows\CurrentVersion\CloudStore\Store\DefaultNetworkConfiguration\Cloud\default$windows.data.bluelightreduction.settings" /v "Data" /t REG_BINARY /d 02000000000000000000000000000000 /f >nul 2>&1

echo.
echo =====================================================
echo     BOA AULA! VOLUME NO ZERO E TUDO PRONTO.
echo =====================================================
timeout /t 3 /nobreak >nul
exit