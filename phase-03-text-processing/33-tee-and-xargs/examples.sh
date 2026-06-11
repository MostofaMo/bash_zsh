#!/usr/bin/env bash
# 33 — tee and xargs (Bash)
set -euo pipefail
base="$(mktemp -d)"; cd "$base"

echo "=== tee: save a list AND count it in one pass ==="
printf 'a\nb\nc\nd\n' | tee saved.txt | wc -l
echo "saved.txt now holds:"; cat saved.txt

echo "=== tee -a appends ==="
echo "e" | tee -a saved.txt >/dev/null
echo "after append:"; cat saved.txt

echo "=== xargs: turn a list into arguments ==="
echo "dir1 dir2 dir3" | xargs mkdir
ls -d dir*

echo "=== xargs -I{}: place each item explicitly ==="
touch one.txt two.txt three.txt
mkdir backup
ls *.txt | xargs -I{} cp {} backup/
echo "backup contains:"; ls backup

echo "=== safe with spaces: find -print0 | xargs -0 ==="
touch "file with spaces.txt"
find . -maxdepth 1 -name '*spaces*' -print0 | xargs -0 -I{} echo "found: {}"

echo "=== run in parallel: -P ==="
seq 1 4 | xargs -P4 -I{} sh -c 'echo "task {} done"'

cd / && rm -rf "$base"

