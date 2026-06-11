#!/usr/bin/env bash
# 29 — tr (Bash)
set -euo pipefail

echo "=== uppercase ==="
echo "hello world" | tr 'a-z' 'A-Z'

echo "=== lowercase using character classes ==="
echo "SHOUTING" | tr '[:upper:]' '[:lower:]'

echo "=== swap a delimiter: commas to newlines ==="
echo "red,green,blue" | tr ',' '\n'

echo "=== delete characters (remove all digits) ==="
echo "a1b2c3" | tr -d '0-9'

echo "=== squeeze repeats (collapse multiple spaces) ==="
echo "too    many     spaces" | tr -s ' '

echo "=== ROT13 for fun (letters shifted by 13) ==="
echo "Hello" | tr 'A-Za-z' 'N-ZA-Mn-za-m'

echo "=== keep only letters and newlines (complement + delete) ==="
printf 'a1!b2@\nc3#\n' | tr -cd '[:alpha:]\n'; echo

