#!/usr/bin/env bash
set -euo pipefail
source "$(dirname "${BASH_SOURCE[0]}")/common.sh"
cd "$ROOT"
PROFILE=${1:-$(active_profile)}
valid_profile "$PROFILE" || fail 'Use main or base.'
# Preserve old lock if updating or building fails. Do not apply a generation here.
TMP=$(mktemp -d)
OLD=false
if [[ -f flake.lock ]]; then cp flake.lock "$TMP/flake.lock"; OLD=true; fi
cleanup() { local rc=$?; if (( rc != 0 )); then if [[ "$OLD" == true ]]; then cp "$TMP/flake.lock" flake.lock; else rm -f flake.lock; fi; printf 'Ошибка: прежний lock восстановлен.\n' >&2; fi; rm -rf "$TMP"; }
trap cleanup EXIT
nix flake update --flake "$FLAKE"
check_build "$PROFILE"
printf '\nСборка успешна; lock обновлён. Проверьте git diff. Примените вручную через nixos-rebuild test/switch.\n'
