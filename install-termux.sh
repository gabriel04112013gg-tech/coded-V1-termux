#!/usr/bin/env bash
# CODE (coded-V1) para Termux — instalador somente terminal.
# Não instala systemd, desktop, ícones, pets, voz, X11 nem anti-hack.
# Uso: ./install-termux.sh [--yes]
set -euo pipefail

REPO_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
TARGET_HOME="${HOME:-/data/data/com.termux/files/home}"
YES=0
for arg in "$@"; do
  case "$arg" in
    -y|--yes) YES=1 ;;
    *) echo "Argumento desconhecido: $arg" >&2; exit 2 ;;
  esac
done

STAMP="$(date +%Y%m%d-%H%M%S)"
BACKUP_DIR="${TARGET_HOME}/.config/coded-v1-backups/${STAMP}"
BIN="${TARGET_HOME}/.opencode/bin/opencode"
STATE="${TARGET_HOME}/.local/share/coded"
STATE_DIR="${STATE}/release"

log() { printf '%s\n' "$*"; }

confirm() {
  local msg="$1" ans
  [ "$YES" -eq 1 ] && return 0
  read -r -p "$msg [s/N] " ans || return 1
  case "$ans" in s|S|sim|SIM|yes|YES) return 0 ;; *) return 1 ;; esac
}

backup_if_exists() {
  local dest="$1" rel target
  if [ -e "$dest" ]; then
    rel="${dest#${TARGET_HOME}/}"
    target="${BACKUP_DIR}/${rel}"
    mkdir -p "$(dirname "$target")"
    cp -a "$dest" "$target"
  fi
}

install_file() {
  local src="$1" dest="$2"
  mkdir -p "$(dirname "$dest")"
  backup_if_exists "$dest"
  sed -e "s|__HOME__|${TARGET_HOME}|g" -e 's|__ROOM_ID__|termux|g' "$src" > "$dest"
  chmod --reference="$src" "$dest" 2>/dev/null || true
}

install_exec() {
  install_file "$1" "$2"
  chmod +x "$2"
}

install_tree() {
  local src="$1" dst="$2" item rel dest
  while IFS= read -r -d '' item; do
    rel="${item#${src}/}"
    dest="${dst}/${rel}"
    install_file "$item" "$dest"
  done < <(find "$src" -type f -print0)
}

log "CODE Termux — instalação em ${TARGET_HOME}"
log "Backup dos arquivos substituídos: ${BACKUP_DIR}"
confirm "Instalar/substituir os arquivos do CODE Termux?" || { log "Cancelado."; exit 1; }

# 1. OpenCode (oficial). O CODE reaplica o rebrand sobre o binário.
if [ ! -x "$BIN" ]; then
  log "Binário do OpenCode ausente."
  if confirm "Instalar o OpenCode pelo script oficial (curl ... | bash)?"; then
    curl -fsSL https://opencode.ai/v2/install | bash
  else
    log "Instale o OpenCode primeiro e rode este instalador novamente."
    exit 1
  fi
fi
[ -x "$BIN" ] || { log "ERRO: binário ainda ausente: $BIN" >&2; exit 1; }

# 2. Rebrand (backup antes).
if python3 "${REPO_ROOT}/share/coded/rebrand.py" --check "$BIN" >/dev/null 2>&1; then
  log "Rebrand já presente."
else
  backup_if_exists "$BIN"
  python3 "${REPO_ROOT}/share/coded/rebrand.py" "$BIN"
fi

# 3. Executáveis de terminal.
for s in coded coded-preserve coded-update coded-unlock coded-id coded-data coded-discreet; do
  install_exec "${REPO_ROOT}/bin/${s}" "${TARGET_HOME}/.local/bin/${s}"
done

# 4. Estado, rebrand e testes.
install_exec "${REPO_ROOT}/share/coded/rebrand.py" "${STATE}/rebrand.py"
install_tree "${REPO_ROOT}/share/coded/tests" "${STATE}/tests"
install_file "${REPO_ROOT}/VERSION" "${STATE}/VERSION"

# 5. Configuração do OpenCode (agents, commands, plugins, skills, tema).
install_tree "${REPO_ROOT}/config/opencode" "${TARGET_HOME}/.config/opencode"

# 6. Documentação.
install_tree "${REPO_ROOT}/docs" "${TARGET_HOME}/.local/share/doc/coded-v1"

# 7. Token de propriedade (modo 600), se ainda não existir.
TOKEN_FILE="${TARGET_HOME}/.config/opencode/.coded-token"
if [ ! -f "$TOKEN_FILE" ]; then
  mkdir -p "$(dirname "$TOKEN_FILE")"
  ( umask 077; python3 -c 'import secrets; print(secrets.token_hex(16))' > "$TOKEN_FILE" )
  chmod 600 "$TOKEN_FILE"
  log "Token gerado em $TOKEN_FILE (não vai para o GitHub)."
fi

# 8. Pacote local + versão registrada — base do coded-preserve.
mkdir -p "$STATE_DIR"
cp -a "${REPO_ROOT}/." "${STATE_DIR}/"
find "$STATE_DIR" \( -name '.git' -o -name '.env' -o -name '.env.*' \
  -o -name '*.db' -o -name '*.db-*' -o -name '.coded-token' -o -name '.coded-auth' \
  -o -name '.coded-dev-license.json' -o -name 'CODE-TOKEN.txt' -o -name '*.pristine-*' \
  -o -name '*.bak-*' -o -name '__pycache__' -o -name '*.pyc' -o -name 'node_modules' \
  \) -exec rm -rf {} + 2>/dev/null || true
"$BIN" --version 2>&1 | head -1 > "${STATE}/.opencode-version"

log ""
log "==> Verificação"
"$BIN" --version || true
"${TARGET_HOME}/.local/bin/coded" --version || true
python3 "${STATE}/rebrand.py" --check "$BIN" || true
log "Versão registrada: $(cat "${STATE}/.opencode-version")"
case ":${PATH}:" in
  *":${TARGET_HOME}/.local/bin:"*) ;;
  *) log "Adicione ao PATH: export PATH=\"\$HOME/.local/bin:\$PATH\"" ;;
esac
log "Concluído. Reinicie o OpenCode/TUI."
