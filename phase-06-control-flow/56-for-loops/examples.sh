#!/usr/bin/env bash
# 56 — for Loops (Bash)
set -uo pipefail
base="$(mktemp -d)"; cd "$base"
touch a.txt b.txt c.txt

echo "=== loop over a word list ==="
for color in red green blue; do echo "color: $color"; done

echo "=== loop over files (quote the variable!) ==="
for f in *.txt; do echo "file: $f"; done

echo "=== numeric range with braces ==="
for i in {1..5}; do printf '%d ' "$i"; done; echo

echo "=== C-style countdown ==="
for (( i=3; i>=1; i-- )); do echo "T-minus $i"; done

echo "=== loop over command output (line by line is safer) ==="
while IFS= read -r line; do echo "user: $line"; done < <(cut -d: -f1 /etc/passwd | head -3)

echo "=== safe empty-glob handling ==="
shopt -s nullglob
for f in *.nomatch; do echo "won't run"; done
echo "(nullglob made the empty glob skip cleanly)"

cd / && rm -rf "$base"

