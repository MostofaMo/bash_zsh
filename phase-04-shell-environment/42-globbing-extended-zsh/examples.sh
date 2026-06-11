#!/usr/bin/env bash
# 42 — Extended Globbing (Bash, extglob)
set -uo pipefail
shopt -s extglob globstar
base="$(mktemp -d)"; cd "$base"
touch keep.txt a.bak b.bak photo.jpg icon.png notes.md
mkdir sub; touch sub/deep.txt

echo "=== !(...) everything EXCEPT a pattern ==="
echo "non-backup files:"; ls !(*.bak)

echo "=== @(a|b) exactly one of the alternatives ==="
echo "images:"; ls @(*.jpg|*.png)

echo "=== +(pat) one or more ==="
touch aaa.log; echo "matches +(a):"; ls +(a)*.log

echo "=== ** recursive (needs globstar in Bash) ==="
ls **/*.txt

echo "=== practical: copy all but backups ==="
mkdir out
cp -- !(*.bak|out) out/ 2>/dev/null || true
ls out

cd / && rm -rf "$base"

