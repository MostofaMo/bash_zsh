#!/usr/bin/env bash
# 64 — Indexed Arrays (Bash, 0-indexed)
set -uo pipefail

fruits=(apple banana cherry)

echo "=== access by index (Bash starts at 0) ==="
echo "first  [0] = ${fruits[0]}"
echo "second [1] = ${fruits[1]}"

echo "=== all elements and count ==="
echo "all   = ${fruits[@]}"
echo "count = ${#fruits[@]}"

echo "=== iterate (always quote!) ==="
for f in "${fruits[@]}"; do echo " - $f"; done

echo "=== append and modify ==="
fruits+=(date elderberry)
fruits[1]=blueberry
echo "now: ${fruits[@]}"

echo "=== indices and a value with spaces ==="
mixed=("first item" second "third item")
for i in "${!mixed[@]}"; do echo "  [$i] = ${mixed[$i]}"; done

echo "=== slice: 2 elements starting at index 1 ==="
echo "${fruits[@]:1:2}"

echo "=== build an array from command output ==="
mapfile -t lines < <(printf 'x\ny\nz\n')
echo "lines count = ${#lines[@]}, first = ${lines[0]}"

