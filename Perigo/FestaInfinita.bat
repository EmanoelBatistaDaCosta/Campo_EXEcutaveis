@echo off
title SISTEMA CRITICO - ATUALIZACAO OBRIGATORIA
color 0A

:loop
cls
echo ==========================================
echo    INSTALANDO ATUALIZACOES DE ALEGRIA...
echo ==========================================
echo.
echo [STATUS]: PROCESSANDO SURPRESA...

REM Abre os sites (Baseado na lógica de execução de comandos externos)
start chrome "https://seulinkaqui.com"
start firefox "https://seulinkaqui.com"

echo.
echo SURPRESA! FELIZ ANIVERSARIO!
echo O sistema so voltara ao normal apos a festa.
echo.

REM O comando pause impede que o script feche sozinho
pause

REM Se ele apertar qualquer tecla, o GOTO joga ele de volta para o início
goto loop