TITLE AERO IS DEBLOATING THIS PC!!!
@echo off
cls
color a
echo =======================================================
echo.      Assistente de Instalação de Programas
echo =======================================================
echo.

:InstalarNeofetch
CHOICE /C SN /M "sudo apt install Neofetch #"
IF ERRORLEVEL 2 GOTO PularNeofetch
echo.
echo Instalando Neofetch...
winget install neofetch -e
echo.
:PularNeofetch

:InstalarFastfetch
CHOICE /C SN /M "sudo apt install Fastfetch #"
IF ERRORLEVEL 2 GOTO PularFastfetch
echo.
echo Instalando Fastfetch...
winget install --id=Fastfetch-cli.Fastfetch -e
echo.
:PularFastfetch

:InstalarTranslucentTB
CHOICE /C SN /M "sudo apt install TranslucentTB #"
IF ERRORLEVEL 2 GOTO PularTranslucentTB
echo.
echo Instalando TranslucentTB...
winget install --id=CharlesMilette.TranslucentTB -e
echo.
:PularTranslucentTB

:InstalarMemReduct
CHOICE /C SN /M "sudo apt install MemReduct #"
IF ERRORLEVEL 2 GOTO PularMemReduct
echo.
echo Instalando MemReduct...
winget install --id=Henry++.MemReduct -e
echo.
:PularMemReduct

:InstalarGedit
CHOICE /C SN /M "sudo apt install Gedit #"
IF ERRORLEVEL 2 GOTO PularGedit
echo.
echo Instalando gedit...
winget install --id=gnome.gedit -e
echo.
:PularGedit

:InstalarFxSound
CHOICE /C SN /M "sudo apt install FxSound #"
IF ERRORLEVEL 2 GOTO PularFxSound
echo.
echo Instalando FxSound...
winget install --id=FxSound.FxSound -e
echo.
:PularFxSound

:InstalarLibreWolf
CHOICE /C SN /M "sudo apt install LibreWolf #"
IF ERRORLEVEL 2 GOTO PularLibreWolf
echo.
echo Instalando LibreWolf...
winget install --id=LibreWolf.LibreWolf -e
echo.
:PularLibreWolf

:InstalarVSCodium
CHOICE /C SN /M "sudo apt install VSCodium #"
IF ERRORLEVEL 2 GOTO PularVSCodium
echo.
echo Instalando VSCodium...
winget install --id=VSCodium.VSCodium -e
echo.
:PularVSCodium

:InstalarWindowsTerminalPreview
CHOICE /C SN /M "sudo apt install TerminalPreview #"
IF ERRORLEVEL 2 GOTO PularWindowsTerminalPreview
echo.
echo Instalando Windows Terminal Preview...
winget install --id=Microsoft.WindowsTerminal.Preview -e
echo.
:PularWindowsTerminalPreview

:InstalarNeovim
CHOICE /C SN /M "sudo apt install Neovim #"
IF ERRORLEVEL 2 GOTO PularNeovim
echo.
echo Instalando Neovim...
winget install --id=Neovim.Neovim -e
echo.
:PularNeovim

:InstalarFishstrap
CHOICE /C SN /M "sudo apt install Fishstrap #"
IF ERRORLEVEL 2 GOTO PularFishstrap
echo.
echo Instalando Fishstrap...
winget install --id=Fishstrap.Fishstrap -e
echo.
:PularFishstrap

:InstalarDolphin
CHOICE /C SN /M "sudo apt install Dolphin #"
IF ERRORLEVEL 2 GOTO PularDolphin
echo.
echo Instalando Dolphin...
winget install --id=KDE.Dolphin -e
echo.
:PularDolphin

:InstalarUbuntu
CHOICE /C SN /M "sudo apt install Ubuntu 22.04 #"
IF ERRORLEVEL 2 GOTO PularUbuntu
echo.
echo Instalando Ubuntu 22.04...
winget install --id=Canonical.Ubuntu.2204 -e
echo.
:PularUbuntu

:InstalarSteam
CHOICE /C SN /M "sudo apt install Steam #"
IF ERRORLEVEL 2 GOTO PularSteam
echo.
echo Instalando Steam...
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
start "" "F:\LPI\temas\Steam_Classic_Theme.vsix"
start "" "E:\LPI\temas\VisualStudioThemePack.vsix"
start "" "H:\LPI\temas\VisualStudioThemePack.vsix"
:PularTemaSTEAM

CHOICE /C SN /M "Deseja instalar o tema 'Tema Matrix'? (S/N): "
IF ERRORLEVEL 2 GOTO PularTemamatrix
echo Instalando 'Tema Matrix'...
start "" "F:\LPI\temas\Matrix_Theme.vsix"
start "" "E:\LPI\temas\VisualStudioThemePack.vsix"
start "" "H:\LPI\temas\VisualStudioThemePack.vsix"
:PularTemamatrix

CHOICE /C SN /M "sudo apt install >-"
IF ERRORLEVEL 2 GOTO PularTemaPACK
echo Instalando 'Tema PACK'...
start "" "F:\LPI\temas\VisualStudioThemePack.vsix"
start "" "E:\LPI\temas\VisualStudioThemePack.vsix"
start "" "H:\LPI\temas\VisualStudioThemePack.vsix"
:PularTemaPACK

echo.
echo =======================================================
echo.      Instalação de temas concluída!
echo.

echo.
echo Script finalizado!
color a
pause
