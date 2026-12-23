@ECHO OFF
TITLE "Scraper For Windows - Corrigido"

:: Define o caminho absoluto para evitar erros de barra dupla
SET "main_dir=%~dp0.emulationstation\roms"

ECHO Iniciando o scraping das ROMs...
ECHO Diretorio principal de ROMs: %main_dir%

:: Verifica se a pasta de roms realmente existe antes de continuar
IF NOT EXIST "%main_dir%" (
    ECHO ERRO: A pasta %main_dir% nao foi encontrada!
    PAUSE
    EXIT
)

FOR /f "tokens=*" %%d IN ('DIR /a:d /b "%main_dir%"') DO (
    ECHO Preparando sistema: %%d...
    
    :: Executa o scraper apenas se houver arquivos na pasta
    scraper.exe ^
        -add_not_found ^
        -console_img b,s,3b,cart ^
        -max_height 1080 ^
        -max_width 1920 ^
        -rom_dir "%main_dir%\%%d" ^
        -output_file "%main_dir%\%%d\gamelist.xml" ^
        -image_dir "%main_dir%\%%d\images" ^
        -console_src ss,gsb,ovgdb
)

ECHO Processo concluido! Reinicie o EmulationStation.
PAUSE