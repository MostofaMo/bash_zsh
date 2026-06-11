#!/usr/bin/env bash
# 67 — Array Indexing Deep Dive (Bash, 0-based)
set -uo pipefail

arr=(a b c d)
echo "=== Bash is 0-based ==="
echo "arr[0] = ${arr[0]}   (first)"
echo "arr[1] = ${arr[1]}   (second)"
echo "arr[3] = ${arr[3]}   (last by number)"

echo "=== negative index = from the end (Bash 4.3+) ==="
echo "arr[-1] = ${arr[-1]}  (last)"
echo "arr[-2] = ${arr[-2]}  (second to last)"

echo "=== the trap: bare \$arr is only the FIRST element in Bash ==="
echo "bare \$arr = '$arr'   (just 'a' — surprising!)"
echo 'use "${arr[@]}" for all:' "${arr[@]}"

echo "=== portable iteration (works regardless of base) ==="
for x in "${arr[@]}"; do printf '[%s] ' "$x"; done; echo

echo "=== indices list (0-based in Bash) ==="
echo "indices: ${!arr[@]}"

