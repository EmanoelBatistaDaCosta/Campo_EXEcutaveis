#!/bin/bash

sudo dnf upgrade --refresh

sudo dnf install https://mirrors.rpmfusion.org/free/fedora/rpmfusion-free-release-$(rpm -E %fedora).noarch.rpm https://mirrors.rpmfusion.org/nonfree/fedora/rpmfusion-nonfree-release-$(rpm -E %fedora).noarch.rpm

sudo dnf install xfwm4 xfce4-panel xfce4-settings xfce4-session xfconf xfdesktop xfce4-terminal thunar --setopt=install_weak_deps=False

flatpak remote-add --if-not-exists flathub https://flathub.org/repo/flathub.flatpakrepo

sudo dnf install libfuse2 -y

sudo dnf install thunar kitty -y

# Baixa o AppImage oficial (Versão Lightning de 64 bits)
curl -L -O https://github.com/Floorp-Projects/Floorp/releases/latest/download/floorp-x86_64.AppImage https://flathub.org/repo/flathub.flatpakrepo

# Baixa o AppImage oficial (Versão Lightning de 64 bits)
curl -L -O https://github.com/Floorp-Projects/Floorp/releases/latest/download/floorp-x86_64.AppImage
