#!/bin/bash

echo "--- 🚀 Iniciando Mega Atualização do Sistema ---"

# 1. Atualiza os repositórios e pacotes do sistema (DNF)
echo "📦 Atualizando pacotes do sistema (DNF)..."
sudo dnf upgrade --refresh -y

# 2. Atualiza todos os Flatpaks
echo "🌐 Atualizando aplicativos Flatpak..."
flatpak update -y

# 3. Limpeza de pacotes órfãos e cache do DNF
echo "🧹 Limpando arquivos desnecessários do sistema..."
sudo dnf autoremove -y
sudo dnf clean all

# 4. Limpeza de Flatpaks não utilizados (resíduos)
echo "♻️  Removendo resíduos de Flatpaks..."
flatpak uninstall --unused -y

echo "--- ✅ Sistema atualizado e limpo! ---"
