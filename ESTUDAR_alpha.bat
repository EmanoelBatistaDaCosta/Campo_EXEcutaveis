@echo off
title Automação de Aula - IFSP
echo Iniciando ambiente de estudo...

:: 1. Abrir Firefox no modo privativo
:: Nota: Se o Firefox não estiver no PATH, o comando abaixo pode falhar.
start firefox -private-window

:: 2. Abrir o Explorador de Arquivos no Pendrive (Unidade E:)
if exist E:\ (
    start explorer.exe E:\
) else (
    echo [AVISO] Pendrive (E:) não detectado.
)

:: 3. Definir Volume em 0% (Mudo)
:: O Windows não tem um comando nativo simples para volume via CMD, 
:: mas o comando 'nircmd' (se instalado) seria o ideal. 
:: Como é PC de escola, usamos este comando de PowerShell embutido:
powershell -Command "$w = New-Object -ComObject WScript.Shell; $w.SendKeys([char]173)"

:: 4. Luz Noturna (Ajuste de Intensidade)
:: Não há comando direto para "setar 50%", mas podemos forçar a ativação no registro:
reg add "HKCU\Software\Microsoft\Windows\CurrentVersion\CloudStore\Store\DefaultNetworkConfiguration\Cloud\default$windows.data.bluelightreduction.settings" /v "Data" /t REG_BINARY /d 02000000000000000000000000000000 /f >nul 2>&1

:: 5. Iniciar Cronômetro (Relógio do Windows)
start ms-clock:timer

echo.
echo Tudo pronto! Boa aula.
pause