#!/usr/bin/env zsh
# 28 — wc (Zsh) — identical external tool.
set -euo pipefail
base="$(mktemp -d)"; cd "$base"
printf 'one two\nthree four five\n' > t.txt
wc t.txt
echo "lines: $(wc -l < t.txt)"
echo "words: $(wc -w < t.txt)"
touch a b c; echo "entries: $(ls | wc -l)"
cd / && rm -rf "$base"

