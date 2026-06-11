#!/usr/bin/env zsh
# 39 — Quoting (Zsh)
set -uo pipefail
name="Sam Smith"; price=5

echo "Hi $name, that costs \$$price"
echo 'literal: $name $price'

# DIFFERENCE: bare $name is NOT word-split in Zsh.
set -- $name
echo "Zsh unquoted arg count: $#  (Zsh kept 'Sam Smith' as 1 — Bash would say 2)"
set -- "$name"
echo "quoted arg count:       $#"

# Still: ALWAYS quote for portability — a script meant for Bash relies on it.
touch "my report.txt"; ls -l "my report.txt"
rm -f "my report.txt"

