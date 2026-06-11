#!/usr/bin/env zsh
# 12 — Viewing Files (Zsh)
# All viewers are external programs → identical to Bash.
set -euo pipefail

base="$(mktemp -d)"; cd "$base"
for i in $(seq 1 50); do echo "line $i"; done > data.txt

echo "=== head ==="; head -n 5 data.txt
echo "=== tail ==="; tail -n 5 data.txt
echo "=== nl  ==="; nl data.txt | head -n 3

# Zsh-only convenience (optional): suffix aliases open files by extension.
echo "=== Zsh extra: suffix alias idea ==="
echo "  alias -s txt=less   then typing  data.txt  opens it in less"

cd / && rm -rf "$base"

