#!/usr/bin/env zsh
# 18 — umask (Zsh) — identical builtin and math as Bash.
set -euo pipefail
base="$(mktemp -d)"; cd "$base"

umask; umask -S
umask 022; touch f1; mkdir d1; ls -l f1; ls -ld d1
umask 077; touch f2; mkdir d2; ls -l f2; ls -ld d2
echo "Set it permanently in ~/.zshrc with:  umask 022"

cd / && rm -rf "$base"

