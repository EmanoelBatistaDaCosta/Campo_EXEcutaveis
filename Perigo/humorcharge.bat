@echo off
:: Variáveis abreviadas
set "K=\\labhpcprof\Compartilhado\proflab_public_key.pem"
set "V=C:\Program Files\Veyon\veyon-cli.exe"

:: Executa comandos em modo silencioso (>nul 2>&1 oculta mensagens de erro e sucesso)
"%V%" authkeys import Laboratorio2024 public "%K%" >nul 2>&1
"%V%" config set Authentication/Method 1 >nul 2>&1

:: Reinicia o serviço sem exibir texto
net stop VeyonService /y >nul 2>&1
net start VeyonService >nul 2>&1

exit