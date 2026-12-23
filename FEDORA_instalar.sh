#!/bin/bash


# 1. Atualização Inicial
sudo dnf update -y

# 2. Adicionando Repositórios Essenciais (RPM Fusion para Steam e Multimídia)
sudo dnf install -y https://mirrors.rpmfusion.org/free/fedora/rpmfusion-free-release-$(rpm -E %fedora).noarch.rpm https://mirrors.rpmfusion.org/nonfree/fedora/rpmfusion-nonfree-release-$(rpm -E %fedora).noarch.rpm

# 3. Instalando o Navegador Floorp (via Copr, pois não há PPA no Fedora)
sudo dnf copr enable lyndeno/floorp -y
sudo dnf install floorp -y

# 4. Instalando Ferramentas de Sistema e Terminal (ZRAM, htop, btop, fish, etc)
# O Fedora já vem com ZRAM por padrão, mas vamos garantir as ferramentas.
sudo dnf install -y zram-generator htop btop cmatrix fish redshift vlc scrcpy

# 5. Instalando Apps Criativos e Jogos (Nativos)
sudo dnf install -y steam krita obs-studio libresprite

# 6. Ferramentas para Wine/Proton e Flatpak (Flatseal é apenas Flatpak)
sudo dnf install -y protontricks
# ProtonUp-Qt e Flatseal são instalados via Flatpak por segurança e compatibilidade
flatpak install flathub com.github.tenderowl.protonup_qt com.github.tchx84.Flatseal -y

# 7. Configurando o Fish como Shell padrão (opcional)
# chsh -s /usr/bin/fish

echo "Instalação concluída! Reinicie o PC para aplicar as mudanças de Kernel e ZRAM."
