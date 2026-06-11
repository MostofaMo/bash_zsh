#!/usr/bin/env zsh
# 19 — Hard and Symbolic Links (Zsh) — same OS tools as Bash.
set -euo pipefail
base="$(mktemp -d)"; cd "$base"
echo "original data" > original.txt
ln -s original.txt softlink
ln original.txt hardlink
ls -li original.txt hardlink softlink
echo "Zsh can select symlinks with a glob qualifier:"
ls -l *(@)      # @ = symlinks only
cd / && rm -rf "$base"

