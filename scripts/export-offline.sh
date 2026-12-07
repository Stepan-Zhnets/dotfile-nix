#!/usr/bin/env bash
set -euo pipefail

source "$(dirname "${BASH_SOURCE[0]}")/common.sh"
DEST="${1:-"$ROOT/../MACHENIKE-NIX-OFFLINE"}"
mkdir -p "$DEST"
DEST="$(realpath "$DEST")"
[[ "$DEST" != "$ROOT" && "$DEST" != "$ROOT/"* ]] || fail "Choose a destination outside the repository."
CACHE="$DEST/nix-cache"
mkdir -p "$CACHE"
cd "$ROOT"

if [[ "${UPDATE_FLAKES:-0}" == "1" ]]; then
  nix flake update --flake "$FLAKE"
fi

HOST="${HOST:-$(active_profile)}"
valid_profile "$HOST" || fail "Use main or base."
lock_flake
nix build "$FLAKE#nixosConfigurations.$HOST.config.system.build.toplevel" --out-link "$DEST/system-result"
nix build "$FLAKE#devShells.x86_64-linux.default" --out-link "$DEST/devshell-result"

# Materialize all flake input sources into the local Nix store.
ARCHIVE_JSON="$DEST/flake-archive.json"
nix flake archive --json "$FLAKE" > "$ARCHIVE_JSON"
mapfile -t INPUT_PATHS < <(jq -r '.. | objects | .path? // empty' "$ARCHIVE_JSON" | sort -u)

SYSTEM_PATH="$(readlink -f "$DEST/system-result")"
DEVSHELL_PATH="$(readlink -f "$DEST/devshell-result")"
printf '%s\n' "$SYSTEM_PATH" > "$DEST/system-path.txt"
mapfile -t SYSTEM_CLOSURE < <(nix path-info -r "$SYSTEM_PATH")
mapfile -t DEVSHELL_CLOSURE < <(nix path-info -r "$DEVSHELL_PATH")

printf '%s\n' "${INPUT_PATHS[@]}" "${SYSTEM_CLOSURE[@]}" "${DEVSHELL_CLOSURE[@]}" \
  | sed '/^$/d' | sort -u > "$DEST/store-paths.txt"

mapfile -t ALL_PATHS < "$DEST/store-paths.txt"
nix copy --to "file://$CACHE" "${ALL_PATHS[@]}"

# Keep the locked source tree alongside the local binary cache.
tar --exclude-vcs --exclude='./result' --exclude='./result-*' --exclude='./.installer.lock' --exclude='./.direnv' --exclude='./legacy/source' \
  -czf "$DEST/dotfiles.tar.gz" -C "$ROOT" .

printf '\nOffline bundle created at: %s\n' "$DEST"
printf 'Store paths exported: %s\n' "${#ALL_PATHS[@]}"
printf 'Remember to keep flake.lock with the dotfiles archive.\n'
