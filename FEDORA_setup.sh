#!/bin/bash


# 1. Otimização de download do DNF
echo "max_parallel_downloads=10" | sudo tee -a /etc/dnf/dnf.conf

# 2. Atualização e Repositórios (RPM Fusion e Liquorix)
sudo dnf update -y
sudo dnf install -y https://mirrors.rpmfusion.org/free/fedora/rpmfusion-free-release-$(rpm -E %fedora).noarch.rpm https://mirrors.rpmfusion.org/nonfree/fedora/rpmfusion-nonfree-release-$(rpm -E %fedora).noarch.rpm
sudo dnf copr enable ryanprescott/kernel-lqx -y # Kernel Liquorix

# 3. Configuração Automática de ZRAM (Otimização para 8GB RAM)
# Isso cria um dispositivo swap na RAM comprimido, deixando o sistema muito mais ágil.
sudo dnf install -y zram-generator
sudo bash -c 'cat << EOF > /etc/systemd/zram-generator.conf
[zram0]
zram-size = min(ram / 1, 4096)
compression-algorithm = zstd
EOF'
sudo systemctl daemon-reload
sudo systemctl start /dev/zram0

# 4. Instalando o Floorp (Navegador)
sudo dnf copr enable lyndeno/floorp -y
sudo dnf install floorp -y

# 5. Aplicativos Nativos (Leves e Funcionais)
# Kazam (gravação), OBS (Lives), Gear Lever (AppImages), etc.
sudo dnf install -y kernel-lqx xorg-x11-drv-intel \
htop btop cmatrix fish redshift vlc scrcpy \
steam krita libresprite obs-studio kazam \
protontricks gamemode

# 6. Gear Lever (Para gerenciar seus AppImages da imagem anterior)
flatpak remote-add --if-not-exists flathub https://flathub.org/repo/flathub.flatpakrepo
flatpak install flathub it.miosempre.gearlever com.github.tchx84.Flatseal com.github.tenderowl.protonup_qt -y

# 7. Limpeza e Finalização
sudo dnf autoremove -y
echo "Configuração concluída! O ZRAM foi ativado e o Kernel Liquorix instalado."
echo "IMPORTANTE: Reinicie o PC para iniciar pelo novo Kernel e aplicar as mudanças."
