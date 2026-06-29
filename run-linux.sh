#!/usr/bin/env bash
set -Eeuo pipefail
IFS=$'\n\t'

ROOT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
FLUTTER_DIR="${PUSHQUEST_FLUTTER_DIR:-$ROOT_DIR/.tooling/flutter}"
FLUTTER_BIN="$FLUTTER_DIR/bin/flutter"
FLUTTER_REPO="https://github.com/flutter/flutter.git"

log() {
  printf '\n\033[1;35m%s\033[0m\n' "$*"
}

warn() {
  printf '\n\033[1;33m%s\033[0m\n' "$*" >&2
}

has_command() {
  command -v "$1" >/dev/null 2>&1
}

install_arch_dependencies() {
  if ! has_command pacman; then
    warn "Este bootstrap automático instala dependências só em Arch/pacman."
    warn "Instale manualmente: git curl unzip xz zip clang cmake ninja pkgconf gtk3"
    return 1
  fi

  local packages=(git curl unzip xz zip clang cmake ninja pkgconf gtk3)
  local missing=()

  for package in "${packages[@]}"; do
    if ! pacman -Qi "$package" >/dev/null 2>&1; then
      missing+=("$package")
    fi
  done

  if ((${#missing[@]} == 0)); then
    log "Dependências Linux já instaladas."
    return 0
  fi

  log "Instalando dependências Linux: ${missing[*]}"
  sudo pacman -S --needed "${missing[@]}"
}

install_flutter_if_needed() {
  if [[ -x "$FLUTTER_BIN" ]]; then
    log "Flutter local encontrado em $FLUTTER_BIN"
    return 0
  fi

  if ! has_command git; then
    warn "git não encontrado. Instalando dependências primeiro."
    install_arch_dependencies
  fi

  log "Baixando Flutter stable em $FLUTTER_DIR"
  mkdir -p "$(dirname "$FLUTTER_DIR")"
  git clone --depth 1 --branch stable "$FLUTTER_REPO" "$FLUTTER_DIR"
}

clean_stale_linux_build() {
  local cache_file="$ROOT_DIR/build/linux/x64/debug/CMakeCache.txt"
  local expected_source="CMAKE_HOME_DIRECTORY:INTERNAL=$ROOT_DIR/linux"

  if [[ ! -f "$cache_file" ]]; then
    return 0
  fi

  if grep -Fq "$expected_source" "$cache_file"; then
    return 0
  fi

  log "Removendo cache Linux gerado em outro caminho."
  rm -rf "$ROOT_DIR/build/linux"
}


main() {
  cd "$ROOT_DIR"

  install_arch_dependencies
  install_flutter_if_needed

  log "Configurando Flutter desktop Linux."
  "$FLUTTER_BIN" --disable-analytics >/dev/null
  "$FLUTTER_BIN" config --enable-linux-desktop

  log "Baixando dependências do projeto."
  "$FLUTTER_BIN" pub get

  clean_stale_linux_build

  log "Abrindo PushQuest no Linux. Hot reload: aperte r no terminal."
  exec "$FLUTTER_BIN" run -d linux "$@"
}

main "$@"
