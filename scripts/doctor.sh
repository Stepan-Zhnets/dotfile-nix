#!/usr/bin/env bash
# Read-only diagnostic; no sudo, no network connections and no formatting.
set -euo pipefail
source "$(dirname "${BASH_SOURCE[0]}")/common.sh"
source "$ROOT/scripts/wifi.sh"
printf '=== Host / boot ===\n'
[[ -e /etc/NIXOS ]] && printf 'NixOS marker: yes\n' || printf 'NixOS marker: no\n'
[[ -d /sys/firmware/efi ]] && printf 'UEFI: yes\n' || printf 'UEFI: no\n'
command -v nixos-version >/dev/null && nixos-version || true
command -v nix >/dev/null && nix --version || true
printf 'Profile: %s\n' "$(active_profile)"
command -v findmnt >/dev/null && findmnt / || true
printf '\n=== Disks / free space ===\n'
command -v lsblk >/dev/null && lsblk -o NAME,PATH,SIZE,MODEL,TYPE,FSTYPE,MOUNTPOINTS || true
df -h / /nix/store 2>/dev/null || true
printf '\n=== Graphics ===\n'
if command -v lspci >/dev/null; then lspci -Dnn | grep -Ei 'VGA|3D|Display' || true; fi
printf '\n=== Network (local status only) ===\n'
if wifi_connected; then printf 'Wi-Fi: connected\n'; else printf 'Wi-Fi: not confirmed\n'; fi
command -v nmcli >/dev/null && nmcli device status || true
printf '\n=== Checkout ===\n'
[[ -s "$ROOT/flake.lock" ]] && printf 'flake.lock: exists\n' || printf 'flake.lock: not generated\n'
if command -v nix >/dev/null; then
  for key in username systemStateVersion homeStateVersion storageMode; do printf '%s: ' "$key"; setting "$key" || true; printf '\n'; done
fi
printf 'No changes were made.\n'
