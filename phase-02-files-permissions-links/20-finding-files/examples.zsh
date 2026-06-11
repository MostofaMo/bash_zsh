#!/usr/bin/env zsh
# 20 — Finding Files (Zsh) — find works the same; Zsh globbing often replaces it.
set -euo pipefail
base="$(mktemp -d)"; cd "$base"
mkdir -p a/b; touch a/note.txt a/b/deep.log report.md
dd if=/dev/zero of=big.bin bs=1M count=2 status=none

echo "=== classic find (identical to Bash) ==="
find . -name '*.txt'

echo "=== Zsh glob replaces find for names ==="
ls **/*.txt

echo "=== Zsh size qualifier: larger than 1 MB ==="
ls **/*(.Lm+1)

echo "=== Zsh recent-files qualifier: modified < 24h ==="
ls **/*(.mh-24)

cd / && rm -rf "$base"

