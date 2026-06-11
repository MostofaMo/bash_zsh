#!/usr/bin/env zsh
# 31 — awk (Zsh) — awk is its own language; identical to Bash usage.
set -euo pipefail
base="$(mktemp -d)"; cd "$base"
printf 'a 10\nb 20\nc 30\n' > nums.txt

awk '{ print $1 }' nums.txt
echo "sum:"; awk '{ s += $2 } END { print s }' nums.txt
echo "avg:"; awk '{ s += $2; n++ } END { print s/n }' nums.txt
cd / && rm -rf "$base"

