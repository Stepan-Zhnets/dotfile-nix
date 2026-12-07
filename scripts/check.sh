#!/usr/bin/env bash
set -euo pipefail
source "$(dirname "${BASH_SOURCE[0]}")/common.sh"
cd "$ROOT"
PROFILE=${1:-$(active_profile)}
valid_profile "$PROFILE" || fail 'Use main or base.'
lock_flake
check_build "$PROFILE"
