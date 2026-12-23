@echo off
title PROJETO SUPREAPOCALISE - IFSP
color 0C
echo =====================================================
echo    INICIANDO PROTOCOLO DE ACESSO SEGURO
echo =====================================================

:: 1. Baixando o Instalador do Tor Browser (Versão Windows 64-bit)
echo [1/3] Baixando instalador do Tor (Oficial)...
powershell -Command "Invoke-WebRequest -Uri 'https://www.torproject.org/dist/torbrowser/13.0.15/tor-browser-windows-x86_64-portable-13.0.15.exe' -OutFile '%TEMP%\tor_install.exe'"

:: 2. Executar o instalador
echo [2/3] Executando instalador... 
echo [AVISO] Instale na pasta de sua preferencia (ou no Pendrive E:).
start "" "%TEMP%\tor_install.exe"

:: 3. Instrução para o Darkfind
echo [3/3] Preparando busca...
echo.
echo =====================================================
echo    COMO ACESSAR O DARKFIND:
echo    1. Termine a instalacao do Tor Browser.
echo    2. Abra o Tor e conecte-se.
echo    3. Copie e cole o endereco do Darkfind (V4):
echo    http://darkfindv4v7q7s6.onion
echo =====================================================
echo.
echo Pressione qualquer tecla para abrir o seu ambiente de aula anterior...
pause >nul

:: Chama o seu script de aula (se estiver no mesmo arquivo) ou limpa a tela
cls
goto :INICIO_AULA