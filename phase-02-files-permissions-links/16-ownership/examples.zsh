#!/usr/bin/env zsh
# 16 — Ownership (Zsh) — identical OS tools; no shell-specific differences.
set -euo pipefail
base="$(mktemp -d)"; cd "$base"; echo data > file.txt

id
echo "groups: $(groups)"
ls -l file.txt
stat -c '%U:%G  %n' file.txt

echo "Ownership change commands (need sudo):"
print -l "  sudo chown user file" "  sudo chown user:group file" "  sudo chgrp group file"

cd / && rm -rf "$base"

