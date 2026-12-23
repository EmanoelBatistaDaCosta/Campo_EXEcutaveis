@echo off
REM Define o caminho onde a chave pública está acessível na rede
set KEY_PATH="\\labhpcprof\Compartilhadoproflab_public_key.pem"

REM Importa a chave usando o veyon-cli
"C:\Program Files\Veyon\veyon-cli.exe" authkeys import Laboratorio2024 %KEY_PATH%

REM Configura o método de autenticação para 'Key File Authentication'
"C:\Program Files\Veyon\veyon-cli.exe" config set Authentication/Method 1