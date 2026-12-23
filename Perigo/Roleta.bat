@echo off
setlocal enabledelayedexpansion

REM Gera o número do azar (1 a 6)
set /a azar=%random% %% 6 + 1

echo Teste sua sorte!
echo O número do azar é: %azar%
echo.

set count=1

:loop
if %count% GTR 5 goto ganhou

echo Rodada %count% - Aperte qualquer tecla para rodar...
pause >nul

REM Gera número da roleta (1 a 6)
set /a rodada=%random% %% 6 + 1
echo Você tirou: !rodada!

REM Verifica se caiu no número do azar
if !rodada! EQU %azar% (
    echo Azar! O PC vai desligar...
    shutdown /s /t 5 /c "Você perdeu na roleta russa."
    exit
) else (
    echo Sobreviveu a essa rodada!
)

set /a count+=1
echo.
goto loop

:ganhou
echo Parabéns, você sobreviveu às 5 rodadas!
pause
exit
