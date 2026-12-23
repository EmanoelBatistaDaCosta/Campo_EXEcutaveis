#!/bin/bash
echo "Iniciando limpeza de cache do Kdenlive..."

# Limpa o cache de miniaturas e proxies antigos (versão Flatpak)
rm -rf ~/.var/app/org.kde.kdenlive/cache/*

# Limpa arquivos temporários do sistema
sudo dnf clean all

# Ajusta a prioridade da zRAM (opcional, mas bom para 8GB)
sudo zramctl

echo "Limpeza concluída! Seu sistema está pronto para editar."
