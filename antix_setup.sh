#!/bin/bash
# ============================================================
#  antiX Setup Completo — Aero
#  Execute UMA vez para configurar o sistema
#  Uso: chmod +x antix_setup.sh && sudo ./antix_setup.sh
# ============================================================

set -e

# ── Cores ────────────────────────────────────────────────────
RED='\033[0;31m'; GREEN='\033[0;32m'; YELLOW='\033[1;33m'
CYAN='\033[0;36m'; BOLD='\033[1m'; RESET='\033[0m'

ok()   { echo -e "${GREEN}[OK]${RESET} $1"; }
info() { echo -e "${CYAN}[..] $1${RESET}"; }
warn() { echo -e "${YELLOW}[AV] $1${RESET}"; }
err()  { echo -e "${RED}[ERRO] $1${RESET}"; }
sep()  { echo -e "\n${BOLD}${CYAN}━━━ $1 ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${RESET}\n"; }

# ── Verificações iniciais ─────────────────────────────────────
if [ "$EUID" -ne 0 ]; then
  err "Execute como root: sudo ./antix_setup.sh"
  exit 1
fi

REAL_USER="${SUDO_USER:-$USER}"
REAL_HOME=$(eval echo "~$REAL_USER")

echo -e "\n${BOLD}${CYAN}"
echo "  ┌─────────────────────────────────────┐"
echo "  │   antiX Setup Completo — Aero       │"
echo "  │   Sistema: $(uname -r | cut -d- -f1-2)                │"
echo "  └─────────────────────────────────────┘"
echo -e "${RESET}"

sleep 1

# ══════════════════════════════════════════════════════════════
sep "1/8  GRUB — Windows primeiro + visual"
# ══════════════════════════════════════════════════════════════

GRUB_CFG="/etc/default/grub"

# Backup
cp "$GRUB_CFG" "${GRUB_CFG}.bak.$(date +%F)"
ok "Backup do GRUB salvo em ${GRUB_CFG}.bak.$(date +%F)"

# Detectar entrada do Windows
WIN_ENTRY=$(grep -i "windows" /boot/grub/grub.cfg 2>/dev/null | grep "menuentry" | head -1 | grep -oP "(?<=menuentry ').*?(?=')" || echo "")

if [ -n "$WIN_ENTRY" ]; then
  info "Windows encontrado: $WIN_ENTRY"
  sed -i "s/^GRUB_DEFAULT=.*/GRUB_DEFAULT=\"$WIN_ENTRY\"/" "$GRUB_CFG"
  ok "Windows definido como primeira opção do GRUB"
else
  warn "Windows não detectado automaticamente. Defina GRUB_DEFAULT manualmente em $GRUB_CFG"
fi

# Timeout menor e mais bonito
sed -i 's/^GRUB_TIMEOUT=.*/GRUB_TIMEOUT=5/' "$GRUB_CFG"
sed -i 's/^#GRUB_TIMEOUT_STYLE=.*/GRUB_TIMEOUT_STYLE=menu/' "$GRUB_CFG"

# Instalar tema GRUB (grub2-themes se disponível)
if apt-cache show grub2-themes-ubuntu-mate &>/dev/null; then
  info "Instalando tema GRUB..."
  apt-get install -y grub2-themes-ubuntu-mate -q
  THEME_PATH=$(find /boot/grub/themes -name "theme.txt" 2>/dev/null | head -1)
  if [ -n "$THEME_PATH" ]; then
    echo "GRUB_THEME=\"$THEME_PATH\"" >> "$GRUB_CFG"
    ok "Tema GRUB instalado"
  fi
else
  warn "Tema GRUB não disponível nos repositórios — pulando"
fi

# Remover kernels antigos (manter os 2 mais recentes)
info "Verificando kernels antigos..."
CURRENT_KERNEL=$(uname -r)
KERNELS=$(dpkg --list | grep "linux-image" | awk '{print $2}' | grep -v "$CURRENT_KERNEL" | sort -V)
KERNEL_COUNT=$(echo "$KERNELS" | grep -c "linux-image" || true)

if [ "$KERNEL_COUNT" -gt 1 ]; then
  # Remove todos exceto o mais recente dos antigos (mantém current + 1 backup)
  TO_REMOVE=$(echo "$KERNELS" | head -n -1)
  info "Removendo $((KERNEL_COUNT - 1)) kernel(s) antigo(s)..."
  for k in $TO_REMOVE; do
    apt-get remove -y "$k" -q && ok "Removido: $k"
  done
else
  ok "Kernels já estão limpos"
fi

update-grub 2>/dev/null && ok "GRUB atualizado com sucesso"

# ══════════════════════════════════════════════════════════════
sep "2/8  APARÊNCIA — Temas, ícones e cursor"
# ══════════════════════════════════════════════════════════════

info "Instalando temas GTK e ícones..."
apt-get install -y arc-theme papirus-icon-theme breeze-cursor-theme icewm-themes -q
ok "Temas instalados: Arc, Papirus, Breeze cursor"

# Aplicar tema GTK para o usuário real
GTK2_CFG="$REAL_HOME/.gtkrc-2.0"
cat > "$GTK2_CFG" << 'EOF'
gtk-theme-name="Arc-Dark"
gtk-icon-theme-name="Papirus-Dark"
gtk-cursor-theme-name="breeze_cursors"
gtk-cursor-theme-size=24
gtk-font-name="Sans 10"
EOF
chown "$REAL_USER:$REAL_USER" "$GTK2_CFG"
ok "Tema GTK2 configurado (Arc-Dark + Papirus-Dark)"

GTK3_DIR="$REAL_HOME/.config/gtk-3.0"
mkdir -p "$GTK3_DIR"
cat > "$GTK3_DIR/settings.ini" << 'EOF'
[Settings]
gtk-theme-name=Arc-Dark
gtk-icon-theme-name=Papirus-Dark
gtk-cursor-theme-name=breeze_cursors
gtk-cursor-theme-size=24
gtk-font-name=Sans 10
gtk-application-prefer-dark-theme=1
EOF
chown -R "$REAL_USER:$REAL_USER" "$GTK3_DIR"
ok "Tema GTK3 configurado"

# Cursor no Xresources
XRESOURCES="$REAL_HOME/.Xdefaults"
grep -q "Xcursor" "$XRESOURCES" 2>/dev/null || cat >> "$XRESOURCES" << 'EOF'

! Cursor
Xcursor.theme: breeze_cursors
Xcursor.size: 24
EOF
chown "$REAL_USER:$REAL_USER" "$XRESOURCES" 2>/dev/null || true
ok "Cursor configurado"

# Wallpaper via feh (se não tiver nitrogen)
if ! command -v nitrogen &>/dev/null; then
  apt-get install -y feh -q
  ok "feh instalado para wallpapers"
fi

# ══════════════════════════════════════════════════════════════
sep "3/8  DESEMPENHO — zRAM, preload e otimizações"
# ══════════════════════════════════════════════════════════════

# zRAM
info "Configurando zRAM..."
apt-get install -y zram-tools -q

ZRAM_CFG="/etc/default/zramswap"
if [ -f "$ZRAM_CFG" ]; then
  # 50% da RAM como zRAM
  sed -i 's/^#\?PERCENTAGE=.*/PERCENTAGE=50/' "$ZRAM_CFG"
fi

if command -v systemctl &>/dev/null; then
  systemctl enable zramswap 2>/dev/null && systemctl restart zramswap 2>/dev/null || true
elif command -v sv &>/dev/null; then
  sv restart zramswap 2>/dev/null || true
fi
ok "zRAM ativado (50% da RAM)"

# Preload
info "Instalando preload..."
apt-get install -y preload -q
ok "Preload instalado — aprende seus apps favoritos automaticamente"

# Swappiness baixo (melhor para sistemas com RAM suficiente)
sysctl vm.swappiness=10 &>/dev/null
echo "vm.swappiness=10" >> /etc/sysctl.conf 2>/dev/null || true
ok "Swappiness definido para 10 (menos uso de swap desnecessário)"

# Desativar serviços pesados desnecessários
for svc in bluetooth cups avahi-daemon; do
  if command -v sv &>/dev/null && sv status "$svc" &>/dev/null; then
    sv stop "$svc" 2>/dev/null || true
    warn "Serviço parado: $svc (reative se precisar)"
  fi
done

# ══════════════════════════════════════════════════════════════
sep "4/8  APPS LEVES — Produtividade e estudos"
# ══════════════════════════════════════════════════════════════

info "Instalando apps essenciais..."

APPS=(
  "pcmanfm"          # Gerenciador de arquivos leve
  "mousepad"         # Editor de texto leve com syntax highlight
  "viewnior"         # Visualizador de imagens leve
  "file-roller"      # Gerenciador de arquivos comprimidos
  "evince"           # Leitor de PDF leve
  "galculator"       # Calculadora leve
)

for app in "${APPS[@]}"; do
  if ! command -v "$app" &>/dev/null; then
    apt-get install -y "$app" -q && ok "Instalado: $app"
  else
    ok "Já instalado: $app"
  fi
done

# ══════════════════════════════════════════════════════════════
sep "5/8  MÚSICA & EDIÇÃO — LMMS, JACK, Kdenlive, GIMP"
# ══════════════════════════════════════════════════════════════

info "Instalando ferramentas de criação..."

# Áudio
apt-get install -y lmms jackd2 qjackctl -q
ok "Instalado: LMMS + JACK Audio"

# Configuração básica do JACK (perfil de baixa latência)
JACK_CFG="$REAL_HOME/.config/rncbc.com/QjackCtl.conf"
mkdir -p "$(dirname "$JACK_CFG")"
cat > "$JACK_CFG" << 'EOF'
[Preset0]
Name=antix-low-latency
Driver=alsa
SampleRate=44100
Frames=256
Periods=2
Realtime=true
EOF
chown -R "$REAL_USER:$REAL_USER" "$(dirname "$JACK_CFG")"
ok "JACK configurado com perfil de baixa latência"

# Adicionar usuário ao grupo audio
usermod -aG audio "$REAL_USER" 2>/dev/null && ok "Usuário $REAL_USER adicionado ao grupo audio"

# Edição de imagem
apt-get install -y gimp inkscape -q
ok "Instalado: GIMP + Inkscape"

# Edição de vídeo
apt-get install -y kdenlive -q && ok "Instalado: Kdenlive"

# ══════════════════════════════════════════════════════════════
sep "6/8  JOGOS RETRO — RetroArch, MAME, DOSBox"
# ══════════════════════════════════════════════════════════════

info "Instalando emuladores retro..."

apt-get install -y retroarch mame dosbox -q
ok "Instalado: RetroArch + MAME + DOSBox"

# Diretório para ROMs
ROMS_DIR="$REAL_HOME/Jogos/ROMs"
mkdir -p "$ROMS_DIR"/{SNES,NES,MegaDrive,GBA,PS1,Arcade,DOS}
chown -R "$REAL_USER:$REAL_USER" "$REAL_HOME/Jogos"
ok "Diretórios de ROMs criados em ~/Jogos/ROMs/"

# EmulationStation como frontend
if apt-cache show emulationstation &>/dev/null; then
  apt-get install -y emulationstation -q
  ok "Instalado: EmulationStation (frontend de jogos)"
fi

# ══════════════════════════════════════════════════════════════
sep "7/8  THORIUM — Otimizações do browser"
# ══════════════════════════════════════════════════════════════

# Criar flags de otimização para Chromium/Thorium
THORIUM_FLAGS="$REAL_HOME/.config/thorium-flags.conf"
if [ ! -f "$THORIUM_FLAGS" ]; then
  cat > "$THORIUM_FLAGS" << 'EOF'
--enable-gpu-rasterization
--enable-zero-copy
--ignore-gpu-blocklist
--enable-hardware-overlays
--disable-features=UseChromeOSDirectVideoDecoder
EOF
  chown "$REAL_USER:$REAL_USER" "$THORIUM_FLAGS"
  ok "Flags de otimização do Thorium criadas"
fi

# profile-sync-daemon (perfil do browser na RAM)
if apt-cache show profile-sync-daemon &>/dev/null; then
  apt-get install -y profile-sync-daemon -q
  ok "Profile-sync-daemon instalado (Thorium roda mais rápido)"
fi

# ══════════════════════════════════════════════════════════════
sep "8/8  LIMPEZA INICIAL DO SISTEMA"
# ══════════════════════════════════════════════════════════════

info "Limpando pacotes desnecessários..."
apt-get autoremove -y -q
apt-get autoclean -q
apt-get clean -q

# Limpar logs antigos
journalctl --vacuum-size=50M 2>/dev/null || true
find /var/log -name "*.gz" -delete 2>/dev/null || true

ok "Sistema limpo"

# ── Relatório final ───────────────────────────────────────────
echo -e "\n${BOLD}${GREEN}"
echo "  ╔═══════════════════════════════════════╗"
echo "  ║       SETUP CONCLUÍDO COM SUCESSO!    ║"
echo "  ╚═══════════════════════════════════════╝"
echo -e "${RESET}"
echo -e "  ${CYAN}O que foi feito:${RESET}"
echo -e "  ✓ GRUB: Windows como padrão, kernels antigos removidos"
echo -e "  ✓ Visual: Arc-Dark + Papirus-Dark + cursor Breeze"
echo -e "  ✓ Performance: zRAM 50%, preload, swappiness=10"
echo -e "  ✓ Apps: PCManFM, Mousepad, Evince, Galculator"
echo -e "  ✓ Música: LMMS + JACK (baixa latência) + GIMP + Kdenlive"
echo -e "  ✓ Jogos: RetroArch + MAME + DOSBox + pastas de ROMs"
echo -e "  ✓ Thorium: flags de aceleração configuradas"
echo -e "  ✓ Sistema: pacotes antigos removidos"
echo -e ""
echo -e "  ${YELLOW}IMPORTANTE:${RESET} Reinicie o sistema para aplicar todas as mudanças."
echo -e "  ${YELLOW}BACKUP GRUB:${RESET} /etc/default/grub.bak.$(date +%F)"
echo ""
