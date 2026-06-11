#!/usr/bin/env zsh
# 48 — Arithmetic (Zsh)
set -uo pipefail

echo "3 + 4*2 = $(( 3 + 4 * 2 ))"
echo "17 % 5  = $(( 17 % 5 ))"
n=10; (( n += 5 )); echo "n=$n"

# DIFFERENCE: Zsh does floating-point arithmetic natively!
echo "=== Zsh native floats ==="
echo "10.0 / 3 = $(( 10.0 / 3 ))"          # ~3.3333  (Bash can't do this)
echo "sqrt-ish 2**0.5 = $(( 2 ** 0.5 ))"
typeset -F 2 result                          # fixed 2 decimals
(( result = 22.0 / 7 )); echo "22/7 = $result"

(( 7 > 3 )) && echo "comparison works too"
for (( i = 1; i <= 3; i++ )); do echo "i=$i"; done

