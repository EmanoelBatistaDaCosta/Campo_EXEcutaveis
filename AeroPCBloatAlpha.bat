TITLE AERO IS DEBLOATING THIS PC!!!

color a

@echo off
cls

echo =======================================================
echo.      Assistente de Instalação de Programas
echo =======================================================
echo.

:InstalarNeofetch
CHOICE /C SN /M "Deseja instalar o Neofetch? (S/N): "
IF ERRORLEVEL 2 GOTO PularNeofetch
echo.
echo Instalando Neofetch...
winget install neofetch -e
echo.
:PularNeofetch

:InstalarFastfetch
CHOICE /C SN /M "Deseja instalar o Fastfetch? (S/N): "
IF ERRORLEVEL 2 GOTO PularFastfetch
echo.
echo Instalando Fastfetch...
winget install --id=Fastfetch-cli.Fastfetch -e
echo.
:PularFastfetch

:InstalarTranslucentTB
CHOICE /C SN /M "Deseja instalar o TranslucentTB? (S/N): "
IF ERRORLEVEL 2 GOTO PularTranslucentTB
echo.
echo Instalando TranslucentTB...
winget install --id=CharlesMilette.TranslucentTB -e
echo.
:PularTranslucentTB

:InstalarMemReduct
CHOICE /C SN /M "Deseja instalar o MemReduct? (S/N): "
IF ERRORLEVEL 2 GOTO PularMemReduct
echo.
echo Instalando MemReduct...
winget install --id=Henry++.MemReduct -e
echo.
:PularMemReduct

:InstalarGedit
CHOICE /C SN /M "Deseja instalar o gedit? (S/N): "
IF ERRORLEVEL 2 GOTO PularGedit
echo.
echo Instalando gedit...
winget install --id=gnome.gedit -e
echo.
:PularGedit

:InstalarFxSound
CHOICE /C SN /M "Deseja instalar o FxSound? (S/N): "
IF ERRORLEVEL 2 GOTO PularFxSound
echo.
echo Instalando FxSound...
winget install --id=FxSound.FxSound -e
echo.
:PularFxSound

:InstalarLibreWolf
CHOICE /C SN /M "Deseja instalar o LibreWolf? (S/N): "
IF ERRORLEVEL 2 GOTO PularLibreWolf
echo.
echo Instalando LibreWolf...
winget install --id=LibreWolf.LibreWolf -e
echo.
:PularLibreWolf

:InstalarVSCodium
CHOICE /C SN /M "Deseja instalar o VSCodium? (S/N): "
IF ERRORLEVEL 2 GOTO PularVSCodium
echo.
echo Instalando VSCodium...
winget install --id=VSCodium.VSCodium -e
echo.
:PularVSCodium

:InstalarWindowsTerminalPreview
CHOICE /C SN /M "Deseja instalar o Windows Terminal Preview? (S/N): "
IF ERRORLEVEL 2 GOTO PularWindowsTerminalPreview
echo.
echo Instalando Windows Terminal Preview...
winget install --id=Microsoft.WindowsTerminal.Preview -e
echo.
:PularWindowsTerminalPreview

:InstalarNeovim
CHOICE /C SN /M "Deseja instalar o Neovim? (S/N): "
IF ERRORLEVEL 2 GOTO PularNeovim
echo.
echo Instalando Neovim...
winget install --id=Neovim.Neovim -e
echo.
:PularNeovim

:InstalarFishstrap
CHOICE /C SN /M "Deseja instalar o Fishstrap? (S/N): "
IF ERRORLEVEL 2 GOTO PularFishstrap
echo.
echo Instalando Fishstrap...
winget install --id=Fishstrap.Fishstrap -e
echo.
:PularFishstrap

:InstalarDolphin
CHOICE /C SN /M "Deseja instalar o Dolphin? (S/N): "
IF ERRORLEVEL 2 GOTO PularDolphin
echo.
echo Instalando Dolphin...
winget install --id=KDE.Dolphin -e
echo.
:PularDolphin

:InstalarUbuntu
CHOICE /C SN /M "Deseja instalar o Ubuntu 22.04? (S/N): "
IF ERRORLEVEL 2 GOTO PularUbuntu
echo.
echo Instalando Ubuntu 22.04...
winget install --id=Canonical.Ubuntu.2204 -e
echo.
:PularUbuntu

:InstalarSteam
CHOICE /C SN /M "Deseja instalar o Steam? (S/N): "
IF ERRORLEVEL 2 GOTO PularSteam
echo.
echo Instalando TranslucentTB...
winget install --id=steam -e
echo.
:PularSteam

color a
echo =======================================================
echo.      Instalação de programas concluída!
echo =======================================================

@echo off
cls

:MemReduct
CHOICE /C SN /M "Deseja abrir o Mem Reduct? (S/N): "
IF ERRORLEVEL 2 GOTO PularMemReduct
start "" "C:\Program Files\Mem Reduct\memreduct.exe"
:PularMemReduct

:FxSound
CHOICE /C SN /M "Deseja abrir o FxSound? (S/N): "
IF ERRORLEVEL 2 GOTO PularFxSound
start "" "C:\Program Files\FxSound LLC\FxSound\FxSound.exe"
:PularFxSound

:Gedit
CHOICE /C SN /M "Deseja abrir o Gedit? (S/N): "
IF ERRORLEVEL 2 GOTO PularGedit
start "" "C:\Program Files\gedit\bin\gedit.exe"
:PularGedit

:Dolphin
CHOICE /C SN /M "Deseja abrir o Dolphin? (S/N): "
IF ERRORLEVEL 2 GOTO PularDolphin
start "" "C:\Users\ALUNO\AppData\Local\Programs\Dolphin\bin\dolphin.exe"
:PularDolphin

:VSCodium
CHOICE /C SN /M "Deseja abrir o VSCodium? (S/N): "
IF ERRORLEVEL 2 GOTO PularVSCodium
start "" "C:\Users\ALUNO\AppData\Local\Programs\VSCodium\VSCodium.exe"
:PularVSCodium

:LibreWolf
CHOICE /C SN /M "Deseja abrir o LibreWolf? (S/N): "
IF ERRORLEVEL 2 GOTO PularLibreWolf
start "" "C:\Program Files\LibreWolf\librewolf.exe"
:PularLibreWolf

@echo off
cls

echo =======================================================
echo.      Instalador de Temas VSIX para VS 2022
echo =======================================================
echo.

CHOICE /C SN /M "Deseja instalar o tema 'Tema Steam Classic'? (S/N): "
IF ERRORLEVEL 2 GOTO PularTemaSTEAM
echo Instalando 'Tema STEAM'...
"C:\Program Files\Microsoft Visual Studio\2022\Community\Common7\IDE\VSIXInstaller.exe" "E:\LPI\temas\Steam_Classic_Theme.vsix"
:PularTemaSTEAM

CHOICE /C SN /M "Deseja instalar o tema 'Tema Matrix'? (S/N): "
IF ERRORLEVEL 2 GOTO PularTemamatrix
echo Instalando 'Tema Matrix'...
"C:\Program Files\Microsoft Visual Studio\2022\Community\Common7\IDE\VSIXInstaller.exe" "E:\LPI\temas\Matrix_Theme.vsix"
:PularTemamatric

CHOICE /C SN /M "Deseja instalar o tema 'Tema ThemePack'? (S/N): "
IF ERRORLEVEL 2 GOTO PularTemaPACK
echo Instalando 'Tema PACK'...
"C:\Program Files\Microsoft Visual Studio\2022\Community\Common7\IDE\VSIXInstaller.exe" "E:\LPI\temas\VisualStudioThemePack.vsix"
:PularTemaPACK

echo.
echo =======================================================
echo.      Instalação de temas concluída!
echo.

echo.
echo Script finalizado!
color a
pause
