#!/usr/bin/env bash
# 39 — Quoting (Bash)
set -uo pipefail
base="$(mktemp -d)"; cd "$base"

name="Sam Smith"
price=5

echo "=== double quotes expand, single quotes are literal ==="
echo "Hi $name, that costs \$$price"   # Hi Sam Smith, that costs $5
echo 'Hi $name, that costs $price'     # literal, no expansion

echo "=== why quoting variables matters (word-splitting) ==="
set -- $name        # UNQUOTED → Bash splits into 2 args
echo "unquoted arg count: $#  (Bash split 'Sam Smith' into 2)"
set -- "$name"      # quoted → stays 1
echo "quoted arg count:   $#"

echo "=== filenames with spaces ==="
touch "my report.txt"
ls -l "my report.txt"        # works
# ls -l my report.txt        # would look for two files!

echo "=== escaping a single character ==="
echo "A literal dollar: \$HOME and a space:\ done"

cd / && rm -rf "$base"

