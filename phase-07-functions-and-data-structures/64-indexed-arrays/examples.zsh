#!/usr/bin/env zsh
# 64 — Indexed Arrays (Zsh, 1-indexed)
set -uo pipefail

fruits=(apple banana cherry)

# DIFFERENCE: Zsh arrays start at index 1!
echo "first  [1] = ${fruits[1]}"   # apple
echo "second [2] = ${fruits[2]}"   # banana
echo "ALL  = ${fruits[@]}"
echo "or just \$fruits = $fruits"  # Zsh: bare name expands to all elements
echo "count = ${#fruits[@]}  (or \$#fruits = $#fruits)"

for f in "${fruits[@]}"; do echo " - $f"; done

fruits+=(date); fruits[2]=blueberry
echo "now: $fruits"

# Build from lines:
lines=( ${(f)"$(printf 'x\ny\nz\n')"} )
echo "lines: $lines (count $#lines, first ${lines[1]})"

