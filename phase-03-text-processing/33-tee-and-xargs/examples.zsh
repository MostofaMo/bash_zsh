#!/usr/bin/env zsh
# 33 — tee and xargs (Zsh) — identical external tools.
set -euo pipefail
base="$(mktemp -d)"; cd "$base"

printf 'a\nb\nc\n' | tee saved.txt | wc -l
echo "saved:"; cat saved.txt

echo "make dirs via xargs:"
echo "x y z" | xargs mkdir; ls -d ?/ 2>/dev/null || ls

touch a.txt b.txt; mkdir bak
ls *.txt | xargs -I{} cp {} bak/; ls bak
cd / && rm -rf "$base"

