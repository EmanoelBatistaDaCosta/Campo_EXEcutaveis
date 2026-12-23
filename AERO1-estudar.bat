@echo off
title Automação de Aula - IFSP
color 0B
echo =====================================================
echo    INICIANDO AMBIENTE DE ESTUDO (IFSP - 2026)
echo =====================================================

:: 1. Definir Volume em 0%
echo [1/5] Ajustando áudio para mudo...
powershell -Command "$w = New-Object -ComObject WScript.Shell; 1..50 | foreach {$w.SendKeys([char]174)}"

:: 2. Abrir Firefox no modo privativo com TODAS as abas juntas
:: O comando abaixo abre uma única janela privada com todas as abas carregadas
echo [2/5] Abrindo abas de estudo no Firefox Privado...
start firefox -private-window "https://addons.mozilla.org/pt-BR/firefox/addon/ublock-origin/" "https://gemini.google.com" "https://youtube.com" "https://music.youtube.com" "https://soundcloud.com"

:: 3. Abrir o Explorador de Arquivos no Pendrive (Unidade E:)
echo [3/5] Verificando Pendrive...
if exist E:\ (
    start explorer.exe E:\
    echo [+] Pendrive (E:) detectado e aberto.
) else (
    echo [!] AVISO: Pendrive (E:) não encontrado.
)

:: 4. Luz Noturna (Ajuste no Registro)
echo [4/5] Aplicando filtro de luz noturna...
reg add "HKCU\Software\Microsoft\Windows\CurrentVersion\CloudStore\Store\DefaultNetworkConfiguration\Cloud\default$windows.data.bluelightreduction.settings" /v "Data" /t REG_BINARY /d 02000000000000000000000000000000 /f >nul 2>&1

:: 5. Iniciar Cronômetro
echo [5/5] Iniciando cronômetro de foco...
start ms-clock:timer

---
echo.
echo =====================================================
echo    TUDO PRONTO! BOA AULA.
echo    Lembre-se: No Firefox, instale o uBlock e 
echo    MARQUE a caixa "Permitir em janelas privadas".
echo =====================================================
pause