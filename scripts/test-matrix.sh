#!/usr/bin/env bash
# Nix-only checks. No sudo, no activation, no disk formatting.
set -euo pipefail
source "$(dirname "${BASH_SOURCE[0]}")/common.sh"
cd "$ROOT"
[[ -s flake.lock ]] || fail 'Create and review flake.lock first: nix flake lock path:. '
case "${1:-eval}" in eval|build) MODE=${1:-eval};; *) fail 'Usage: test-matrix.sh [eval|build] [vm-output]';; esac
variants=(vm-base-gruvbox vm-base-catppuccin vm-main-gruvbox vm-main-catppuccin)
if [[ $# -ge 2 ]]; then case "$2" in vm-base-gruvbox|vm-base-catppuccin|vm-main-gruvbox|vm-main-catppuccin) variants=("$2");; *) fail 'Unknown VM variant';; esac; fi
for variant in "${variants[@]}"; do
  config="$FLAKE#nixosConfigurations.$variant.config"
  printf '\n== %s ==\n' "$variant"
  nix eval --no-write-lock-file --raw "$config.system.build.toplevel.drvPath"; printf '\n'
  [[ $(nix eval --no-write-lock-file --json "$config.security.pam.services" --apply 'builtins.hasAttr "hyprlock"') == true ]]
  [[ $(nix eval --no-write-lock-file --json "$config.programs.hyprland.enable") == true ]]
  [[ $(nix eval --no-write-lock-file --json "$config.services.desktopManager.plasma6.enable") == true ]]
  [[ $(nix eval --no-write-lock-file --raw "$config.services.displayManager.defaultSession") == hyprland ]]
  [[ $(nix eval --no-write-lock-file --json "$config.home-manager.users.testuser.wayland.windowManager.hyprland.settings.bind" --apply builtins.length) -ge 45 ]]
  if [[ "$variant" == vm-base-* ]]; then expected=false; else expected=true; fi
  [[ $(nix eval --no-write-lock-file --json "$config.programs.steam.enable") == "$expected" ]]
  if [[ "$MODE" == build ]]; then
    nix build --no-write-lock-file --no-link "$config.system.build.toplevel"
  fi
done
printf '\nMatrix %s succeeded. VM boot, GUI, installer and physical hardware are separate tests.\n' "$MODE"
