#!/usr/bin/env bash
# 20 — Finding Files (Bash)
set -euo pipefail
base="$(mktemp -d)"; cd "$base"
mkdir -p a/b
touch a/note.txt a/b/deep.log report.md
dd if=/dev/zero of=big.bin bs=1M count=2 status=none   # a 2 MB file

echo "=== by name (recursive) ==="
find . -name '*.txt'

echo "=== only files of a type ==="
find . -type f -name '*.log'

echo "=== by size: larger than 1 MB ==="
find . -type f -size +1M

echo "=== act on matches: print sizes via -exec ==="
find . -name '*.md' -exec ls -lh {} +

echo "=== find then delete (safe here, sandboxed) ==="
find . -name '*.log' -print -delete

echo "=== globstar alternative in Bash ==="
shopt -s globstar
ls **/*.txt 2>/dev/null || echo "(none after deletes)"

cd / && rm -rf "$base"

