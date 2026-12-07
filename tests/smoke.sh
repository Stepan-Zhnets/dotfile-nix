#!/usr/bin/env bash
# No privileges, no Nix, no networking and no disk operations.
set -euo pipefail
source "$(dirname "${BASH_SOURCE[0]}")/../scripts/common.sh"
source "$ROOT/scripts/wifi.sh"
count=0
expect_ok() { "$@" || { printf 'FAIL expected success: %s\n' "$*"; exit 1; }; count=$((count+1)); }
expect_fail() { if "$@"; then printf 'FAIL expected rejection: %s\n' "$*"; exit 1; fi; count=$((count+1)); }
expect_ok valid_user zhnets
expect_ok valid_user user-01
for u in root nixos nobody 'name;id' 'bad name' '../foo' 'UPPER' ''; do expect_fail valid_user "$u"; done
expect_ok valid_state 26.11
expect_ok valid_state 24.05
expect_fail valid_state 26.12
expect_fail valid_state 26.11.123
expect_ok valid_profile main
expect_ok valid_profile base
expect_fail valid_profile minimal
[[ $(normalize_profile minimal) == base ]]
[[ $(normalize_profile main) == main ]]
count=$((count+2))
marker=$(mktemp)
printf "minimal\n" > "$marker"
[[ $(active_profile "$marker") == base ]]
rm -f "$marker"
count=$((count+1))
expect_fail valid_profile full
expect_fail valid_profile makenike-s16-fresh
expect_ok valid_disk_path /dev/disk/by-id/nvme-SAMPLE_123
for d in /dev/sda /dev/disk/by-id/REPLACE-ME /dev/disk/by-id/disk-part1 '/dev/disk/by-id/x;id' '/dev/disk/by-id/../sda'; do expect_fail valid_disk_path "$d"; done
# Mock nmcli; test status detection only, no connection commands.
nmcli() {
  if [[ "$*" == '-t -f RUNNING general status' ]]; then printf 'running\n';
  elif [[ "$*" == '-t -f TYPE,STATE device status' ]]; then printf 'ethernet:connected\nwifi:%s\n' "$MOCK_WIFI";
  else return 99; fi
}
MOCK_WIFI=connected; expect_ok wifi_connected
MOCK_WIFI=disconnected; expect_fail wifi_connected
MOCK_WIFI=connecting; expect_fail wifi_connected
unset -f nmcli
while IFS= read -r -d '' f; do bash -n "$f"; count=$((count+1)); done < <(find "$ROOT" -type f -name '*.sh' -print0)
expect_ok bash "$ROOT/install.sh" --help
expect_fail bash "$ROOT/install.sh" --unknown
printf 'PASS: %d static and mocked checks (not an installation test).\n' "$count"
