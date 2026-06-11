#!/usr/bin/env zsh
# 67 — Array Indexing Deep Dive (Zsh, 1-based)
set -uo pipefail

arr=(a b c d)
echo "=== Zsh is 1-based ==="
echo "arr[1] = ${arr[1]}   (first)"
echo "arr[2] = ${arr[2]}   (second)"
echo "arr[0] = '${arr[0]}'  (EMPTY — index 0 is unused in Zsh)"

echo "=== negative index works too ==="
echo "arr[-1] = ${arr[-1]}  (last)"

echo "=== bare \$arr expands to ALL elements in Zsh ==="
echo "bare \$arr = '$arr'   (a b c d — unlike Bash!)"

echo "=== portable iteration ==="
for x in "${arr[@]}"; do printf '[%s] ' "$x"; done; echo

echo "=== keys/indices in Zsh ==="
echo "indices: ${(k)arr}"   # 1 2 3 4

