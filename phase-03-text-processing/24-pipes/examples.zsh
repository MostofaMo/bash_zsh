#!/usr/bin/env zsh
# 24 — Pipes (Zsh)
set -euo pipefail
base="$(mktemp -d)"; cd "$base"
printf 'apple\nbanana\napple\ncherry\nbanana\napple\n' > fruits.txt

cat fruits.txt | wc -l
echo "---"; sort fruits.txt | uniq
echo "---"; sort fruits.txt | uniq -c | sort -rn

# DIFFERENCE: Zsh runs the LAST pipe stage in the current shell, so the var sticks:
echo "value" | read v
echo "after pipe, v='$v'  (NON-empty in Zsh!)"

cd / && rm -rf "$base"

