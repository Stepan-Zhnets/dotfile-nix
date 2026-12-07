#!/usr/bin/env bash
# Shared helpers; source from Bash scripts only.
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd -P)"
HOST_DIR="$ROOT/hosts/machenike-s16"
FLAKE="path:$ROOT"
export LC_ALL=C # stable English output from system tools
export NIX_CONFIG="experimental-features = nix-command flakes"
fail() { printf 'Ошибка: %s\n' "$*" >&2; exit 1; }
ask() { local prompt="$1" answer; read -r -p "$prompt" answer || fail 'Ввод прерван.'; printf '%s' "$answer"; }
yesno() { local answer; answer=$(ask "$1 [y/N]: "); [[ "$answer" == y || "$answer" == Y || "$answer" == yes || "$answer" == YES ]]; }
root() { if (( EUID == 0 )); then "$@"; else sudo "$@"; fi; }
root_nix() { root env NIX_CONFIG="$NIX_CONFIG" "$@"; }
need() { command -v "$1" >/dev/null || fail "Не найдена команда $1"; }
setting() { nix eval --raw --file "$HOST_DIR/settings.nix" "$1"; }
setting_json() { nix eval --json --file "$HOST_DIR/settings.nix" "$1"; }
valid_user() { [[ "$1" =~ ^[a-z_][a-z0-9_-]{0,30}$ && "$1" != root && "$1" != nobody && "$1" != nixos ]]; }
valid_state() { [[ "$1" =~ ^[0-9]{2}\.(05|11)$ ]]; }
valid_disk_path() { [[ "$1" =~ ^/dev/disk/by-id/[a-zA-Z0-9_.:+-]+$ && "$1" != *REPLACE-ME && ! "$1" =~ -part[0-9]+$ ]]; }
normalize_profile() { if [[ "$1" == minimal ]]; then printf base; else printf "%s" "$1"; fi; }
valid_profile() { [[ "$1" == main || "$1" == base ]]; }
active_profile() { local p=main marker=${1:-/etc/dotfiles-profile}; if [[ -r "$marker" ]]; then p=$(normalize_profile "$(cat "$marker")"); fi; valid_profile "$p" || fail "Неизвестный профиль: $p"; printf '%s' "$p"; }
lock_flake() { if [[ ! -s "$ROOT/flake.lock" ]]; then nix flake lock "$FLAKE"; fi; }
check_build() { valid_profile "$1" || fail 'Профиль должен быть main или base.'; nix eval --raw "$FLAKE#nixosConfigurations.$1.config.system.build.toplevel.drvPath"; printf '\n'; nix build "$FLAKE#nixosConfigurations.$1.config.system.build.toplevel" --no-link; }
