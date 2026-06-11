#!/usr/bin/env bash
# 28 — wc (Bash)
set -euo pipefail
base="$(mktemp -d)"; cd "$base"
cat > essay.txt <<'TXT'
the quick brown fox
jumps over the lazy dog
again and again
TXT

echo "=== lines, words, bytes (default) ==="
wc essay.txt

echo "=== just lines ==="
wc -l essay.txt

echo "=== just words ==="
wc -w essay.txt

echo "=== count entries in a directory ==="
touch a b c d
ls | wc -l

echo "=== count matches from grep ==="
grep -c the essay.txt
grep the essay.txt | wc -l    # same idea via pipe

echo "=== longest line length ==="
wc -L essay.txt

cd / && rm -rf "$base"

