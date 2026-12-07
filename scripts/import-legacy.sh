#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
if [[ -e legacy/source ]]; then echo 'legacy/source already exists; move it aside manually first.' >&2; exit 1; fi
TMP=$(mktemp -d)
trap 'rm -rf "$TMP"' EXIT
if [[ $# -eq 1 ]]; then SRC=$(realpath "$1"); else
  git clone --depth 1 https://github.com/Stepan-Zhnets/dotfile-nix.git "$TMP/old"
  SRC="$TMP/old"
fi
git -C "$SRC" rev-parse --verify HEAD > "$TMP/revision"
mkdir -p "$TMP/snapshot"
git -C "$SRC" archive HEAD | tar -xf - -C "$TMP/snapshot"
mkdir -p legacy
mv "$TMP/snapshot" legacy/source
cp "$TMP/revision" legacy/revision.txt
printf 'Source archived at legacy/source. Review for secrets and licenses before git add.\nDo not import old modules wholesale. See docs/MIGRATION.md.\n'
