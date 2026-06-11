#!/usr/bin/env bash
# 14 — Wildcards and Globbing (Bash)
set -euo pipefail
base="$(mktemp -d)"; cd "$base"
touch report1.txt report2.txt notes.md img0.png img9.png data.csv
mkdir sub; touch sub/deep.txt

echo "=== * matches anything ==="; ls *.txt
echo "=== ? matches one char ===";  ls report?.txt
echo "=== [0-9] ranges ===";        ls img[0-9].png
echo "=== brace + glob ===";        ls *.{md,csv}

echo "=== ** needs globstar in Bash ==="
shopt -s globstar
ls **/*.txt

echo "=== nullglob: non-matching pattern disappears instead of staying literal ==="
shopt -s nullglob
echo "match *.xyz ->" *.xyz "(empty, thanks to nullglob)"

cd / && rm -rf "$base"

