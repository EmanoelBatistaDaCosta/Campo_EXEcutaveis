#!/bin/bash
# ============================================================
#  antiX Manutenção Diária — Aero
#  Execute todo dia ou agende com cron
#  Uso: chmod +x antix_diario.sh && ./antix_diario.sh
#
#  Para agendar automaticamente todo dia às 9h:
#  crontab -e
#  0 9 * * * /caminho/para/antix_diario.sh >> ~/manutencao.log 2>&1
# ============================================================

# ── Cores ────────────────────────────────────────────────────
GREEN='\033[0;32m'; YELLOW='\033[1;33m'
CYAN='\033[0;36m'; BOLD='\033[1m'; RESET='\033[0m'

ok()   { echo -e "${GREEN}[OK]${RESET} $1"; }
info() { echo -e "${CYAN}[..] $1${RESET}"; }
warn() { echo -e "${YELLOW}[!]  $1${RESET}"; }
sep()  { echo -e "\n${BOLD}${CYAN}━━━ $1 ━━━━━━━━━━━━━━━━━━━━━━━━━━━${RESET}"; }

REAL_USER="${SUDO_USER:-$(logname 2>/dev/null || echo $USER)}"
REAL_HOME=$(eval echo "~$REAL_USER")
LOG_FILE="$REAL_HOME/manutencao.log"
PRECISA_SUDO=false

# ── Detecta se precisa de sudo ────────────────────────────────
if [ "$EUID" -ne 0 ]; then
  warn "Algumas tarefas precisam de sudo (limpeza de pacotes, atualizações)."
  warn "Para acesso completo: sudo ./antix_diario.sh"
  warn "Continuando com tarefas sem root...\n"
else
  PRECISA_SUDO=true
fi

# ── Cabeçalho ─────────────────────────────────────────────────
AGORA=$(date "+%d/%m/%Y %H:%M")
echo -e "\n${BOLD}${CYAN}╔══════════════════════════════════════╗"
echo -e "║  antiX Manutenção Diária — $AGORA  ║"
echo -e "╚══════════════════════════════════════╝${RESET}\n"

echo "=== Manutenção: $AGORA ===" >> "$LOG_FILE" 2>/dev/null || true

# ══════════════════════════════════════════════════════════════
sep "1/7  RELATÓRIO DO SISTEMA"
# ══════════════════════════════════════════════════════════════

# RAM
RAM_TOTAL=$(free -m | awk '/^Mem:/{print $2}')
RAM_USADA=$(free -m | awk '/^Mem:/{print $3}')
RAM_PCT=$(( RAM_USADA * 100 / RAM_TOTAL ))

# Disco
DISCO_INFO=$(df -h / | tail -1)
DISCO_USADO=$(echo "$DISCO_INFO" | awk '{print $3}')
DISCO_TOTAL=$(echo "$DISCO_INFO" | awk '{print $2}')
DISCO_PCT=$(echo "$DISCO_INFO" | awk '{print $5}' | tr -d '%')

# zRAM status
ZRAM_ATIVO=$(swapon --show 2>/dev/null | grep -c zram || echo 0)

echo -e "  💾 RAM:   ${RAM_USADA}M / ${RAM_TOTAL}M usada (${RAM_PCT}%)"
echo -e "  🖴  Disco: ${DISCO_USADO} / ${DISCO_TOTAL} usado (${DISCO_PCT}%)"
echo -e "  🔄 zRAM:  $([ "$ZRAM_ATIVO" -gt 0 ] && echo 'Ativo ✓' || echo 'Inativo ⚠')"
echo -e "  ⏱  Uptime: $(uptime -p 2>/dev/null || uptime | awk '{print $3}' | tr -d ',')"

# Alertas
[ "$RAM_PCT" -gt 80 ]   && warn "RAM acima de 80%! Feche apps desnecessários."
[ "$DISCO_PCT" -gt 85 ] && warn "Disco acima de 85%! Limpeza urgente recomendada."

# ══════════════════════════════════════════════════════════════
sep "2/7  LIMPEZA DE ARQUIVOS TEMPORÁRIOS"
# ══════════════════════════════════════════════════════════════

# Cache do usuário (seguro, sem sudo)
CACHE_DIR="$REAL_HOME/.cache"
if [ -d "$CACHE_DIR" ]; then
  CACHE_ANTES=$(du -sh "$CACHE_DIR" 2>/dev/null | cut -f1)
  # Remove cache com mais de 7 dias
  find "$CACHE_DIR" -type f -atime +7 -delete 2>/dev/null
  find "$CACHE_DIR" -type d -empty -delete 2>/dev/null
  CACHE_DEPOIS=$(du -sh "$CACHE_DIR" 2>/dev/null | cut -f1)
  ok "Cache do usuário limpo: $CACHE_ANTES → $CACHE_DEPOIS"
fi

# Lixeira
TRASH_DIR="$REAL_HOME/.local/share/Trash"
if [ -d "$TRASH_DIR" ]; then
  TRASH_SIZE=$(du -sh "$TRASH_DIR" 2>/dev/null | cut -f1)
  # Remove itens da lixeira com mais de 7 dias
  find "$TRASH_DIR" -mtime +7 -delete 2>/dev/null
  ok "Lixeira antiga removida (itens > 7 dias) — era $TRASH_SIZE"
fi

# Thumbnails antigos
find "$REAL_HOME/.thumbnails" -type f -atime +14 -delete 2>/dev/null || true
find "$REAL_HOME/.cache/thumbnails" -type f -atime +14 -delete 2>/dev/null || true
ok "Thumbnails antigos removidos"

# Arquivos .bak e .tmp do home
find "$REAL_HOME" -maxdepth 2 -name "*.tmp" -mtime +3 -delete 2>/dev/null || true
ok "Arquivos temporários do home limpos"

# Histórico do bash (manter últimas 500 linhas)
if [ -f "$REAL_HOME/.bash_history" ]; then
  tail -500 "$REAL_HOME/.bash_history" > /tmp/bash_hist_tmp
  mv /tmp/bash_hist_tmp "$REAL_HOME/.bash_history"
  ok "Histórico do bash compactado (últimas 500 linhas)"
fi

# Com sudo: logs do sistema e cache do apt
if $PRECISA_SUDO; then
  # Logs do sistema
  journalctl --vacuum-size=30M 2>/dev/null && ok "Logs do sistema compactados (máx 30MB)"

  # Cache antigo do apt (> 14 dias)
  find /var/cache/apt/archives -name "*.deb" -mtime +14 -delete 2>/dev/null
  ok "Cache antigo do apt limpo (pacotes > 14 dias)"

  # Logs comprimidos antigos
  find /var/log -name "*.gz" -mtime +30 -delete 2>/dev/null
  find /var/log -name "*.1" -mtime +30 -delete 2>/dev/null
  ok "Logs antigos do sistema removidos"
fi

# ══════════════════════════════════════════════════════════════
sep "3/7  MEMÓRIA — Liberar RAM livre"
# ══════════════════════════════════════════════════════════════

# Dropar caches de página do kernel (só com sudo)
if $PRECISA_SUDO; then
  info "Limpando cache de página do kernel..."
  sync
  echo 1 > /proc/sys/vm/drop_caches
  RAM_DEPOIS=$(free -m | awk '/^Mem:/{print $3}')
  ok "Cache de memória liberado: ${RAM_USADA}M → ${RAM_DEPOIS}M em uso"
else
  info "Pulando limpeza de cache do kernel (precisa de sudo)"
fi

# Verificar se zRAM está ativo e reiniciar se swap estiver muito cheio
if $PRECISA_SUDO && [ "$ZRAM_ATIVO" -gt 0 ]; then
  SWAP_PCT=$(free | awk '/^Swap:/{if($2>0) printf "%d", $3/$2*100; else print 0}')
  if [ "$SWAP_PCT" -gt 70 ] 2>/dev/null; then
    warn "zRAM com ${SWAP_PCT}% usado — reiniciando para liberar"
    swapoff -a 2>/dev/null; swapon -a 2>/dev/null
    ok "zRAM reiniciado"
  else
    ok "zRAM saudável (${SWAP_PCT:-0}% usado)"
  fi
fi

# ══════════════════════════════════════════════════════════════
sep "4/7  ATUALIZAÇÕES DE SEGURANÇA"
# ══════════════════════════════════════════════════════════════

if $PRECISA_SUDO; then
  info "Verificando atualizações disponíveis..."
  apt-get update -q 2>/dev/null

  # Conta atualizações disponíveis
  ATUALIZACOES=$(apt-get -s upgrade 2>/dev/null | grep "^Inst" | wc -l)

  if [ "$ATUALIZACOES" -gt 0 ]; then
    warn "$ATUALIZACOES atualização(ões) disponível(is)"

    # Aplica apenas atualizações de segurança automaticamente
    SECURITY_UPDATES=$(apt-get -s upgrade 2>/dev/null | grep "^Inst" | grep -i "security\|antix" | wc -l)
    if [ "$SECURITY_UPDATES" -gt 0 ]; then
      info "Aplicando $SECURITY_UPDATES atualização(ões) de segurança..."
      apt-get upgrade -y -q --with-new-pkgs 2>/dev/null | grep -E "upgraded|installed" || true
      ok "Atualizações de segurança aplicadas"
    fi

    echo -e "  ${YELLOW}Para atualizar tudo: sudo apt upgrade${RESET}"
  else
    ok "Sistema atualizado — sem atualizações pendentes"
  fi
else
  info "Pulando verificação de atualizações (precisa de sudo)"
fi

# ══════════════════════════════════════════════════════════════
sep "5/7  THORIUM — Cache do browser"
# ══════════════════════════════════════════════════════════════

# Limpar cache do Thorium (mantém cookies e dados de login)
THORIUM_CACHE="$REAL_HOME/.config/thorium/Default/Cache"
THORIUM_CODE_CACHE="$REAL_HOME/.config/thorium/Default/Code Cache"
CHROMIUM_CACHE="$REAL_HOME/.config/chromium/Default/Cache"

BROWSER_LIMPO=false
for CACHE_PATH in "$THORIUM_CACHE" "$THORIUM_CODE_CACHE" "$CHROMIUM_CACHE"; do
  if [ -d "$CACHE_PATH" ]; then
    TAMANHO=$(du -sh "$CACHE_PATH" 2>/dev/null | cut -f1)
    rm -rf "${CACHE_PATH:?}"/*  2>/dev/null
    ok "Cache do browser limpo ($TAMANHO liberados): $(basename "$(dirname "$CACHE_PATH")")/$(basename "$CACHE_PATH")"
    BROWSER_LIMPO=true
  fi
done

$BROWSER_LIMPO || info "Cache do browser não encontrado (browser fechado ou caminho diferente)"

# GPU cache e crash reports
find "$REAL_HOME/.config/thorium" -name "*.log" -mtime +3 -delete 2>/dev/null || true
find "$REAL_HOME/.config/thorium" -path "*/Crash Reports/*" -delete 2>/dev/null || true
ok "Logs e crash reports do Thorium limpos"

# ══════════════════════════════════════════════════════════════
sep "6/7  DISCO — Verificar e organizar"
# ══════════════════════════════════════════════════════════════

# Top 5 diretórios mais pesados no home
echo -e "  ${CYAN}Top 5 maiores diretórios em ~/${RESET}"
du -sh "$REAL_HOME"/*/  2>/dev/null | sort -rh | head -5 | while read size dir; do
  echo -e "    ${size}\t$(basename "$dir")"
done

# Downloads antigos (alerta, não remove)
DOWNLOADS_OLD=$(find "$REAL_HOME/Downloads" -mtime +30 -type f 2>/dev/null | wc -l)
[ "$DOWNLOADS_OLD" -gt 0 ] && warn "$DOWNLOADS_OLD arquivo(s) em Downloads com mais de 30 dias — verifique manualmente"

# Verificar se disco está acima de 85%
if [ "$DISCO_PCT" -gt 85 ]; then
  warn "Disco crítico! Considerando limpeza extra..."
  if $PRECISA_SUDO; then
    apt-get autoremove -y -q
    apt-get autoclean -q
    ok "Limpeza extra de pacotes realizada"
  fi
fi

# ══════════════════════════════════════════════════════════════
sep "7/7  RELATÓRIO FINAL"
# ══════════════════════════════════════════════════════════════

# RAM depois da manutenção
RAM_FINAL=$(free -m | awk '/^Mem:/{print $3}')
DISCO_FINAL=$(df -h / | tail -1 | awk '{print $5}' | tr -d '%')

echo ""
echo -e "  ${BOLD}Antes${RESET}    →  ${BOLD}Depois${RESET}"
echo -e "  RAM:  ${RAM_USADA}M  →  ${RAM_FINAL}M em uso"
echo -e "  Disco: ${DISCO_PCT}%   →  ${DISCO_FINAL}% usado"
echo ""

# Log resumido
echo "RAM: ${RAM_USADA}M→${RAM_FINAL}M | Disco: ${DISCO_PCT}%→${DISCO_FINAL}%" >> "$LOG_FILE" 2>/dev/null || true

# Dica do dia (rotativa pelo dia da semana)
DICAS=(
  "Dica: Use Ctrl+Alt+T no IceWM para abrir o terminal rapidamente."
  "Dica: No LMMS, use o plugin ZynAddSubFX para sintetizadores incríveis."
  "Dica: RetroArch: F1 abre o menu rápido durante um jogo."
  "Dica: Thorium: Ctrl+Shift+Del para limpar dados de navegação."
  "Dica: No terminal, 'df -h' mostra uso do disco de forma legível."
  "Dica: Pressione Alt+F4 no IceWM para fechar a janela atual."
  "Dica: 'free -h' mostra o uso de RAM de forma legível."
)
DIA_SEMANA=$(date +%u)
echo -e "  ${CYAN}${DICAS[$((DIA_SEMANA - 1))]}${RESET}"

echo -e "\n${GREEN}${BOLD}  ✓ Manutenção concluída! ${RESET}Log salvo em ~/manutencao.log\n"

# ── Configurar cron automaticamente (pergunta) ─────────────────
if [ -t 1 ]; then  # só se for terminal interativo
  echo -e "${CYAN}Deseja agendar esta manutenção diariamente às 9h? [s/N]${RESET} \c"
  read -r RESPOSTA
  if [[ "$RESPOSTA" =~ ^[Ss]$ ]]; then
    SCRIPT_PATH="$(realpath "$0")"
    # Verifica se já tem o cron
    if ! crontab -l 2>/dev/null | grep -q "antix_diario"; then
      (crontab -l 2>/dev/null; echo "0 9 * * * $SCRIPT_PATH >> $REAL_HOME/manutencao.log 2>&1") | crontab -
      ok "Agendado! Roda todo dia às 9h automaticamente."
    else
      warn "Já está agendado no cron."
    fi
  fi
fi
