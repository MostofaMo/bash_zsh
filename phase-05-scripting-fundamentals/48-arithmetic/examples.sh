#!/usr/bin/env bash
# 48 — Arithmetic (Bash)
set -uo pipefail

echo "=== basic integer math ==="
echo "3 + 4 * 2 = $(( 3 + 4 * 2 ))"
echo "17 / 5    = $(( 17 / 5 ))   (integer division)"
echo "17 % 5    = $(( 17 % 5 ))   (remainder)"
echo "2 ** 10   = $(( 2 ** 10 ))"

echo "=== modify a variable in place ==="
n=10
(( n += 5 )); echo "n after += 5: $n"
(( n++ ));    echo "n after ++:   $n"

echo "=== arithmetic in a condition ==="
x=7
if (( x > 5 )); then echo "$x is greater than 5"; fi

echo "=== a counting loop ==="
for (( i = 1; i <= 3; i++ )); do echo "i=$i"; done

echo "=== DECIMALS: Bash needs an external tool ==="
echo "10/3 via bc:  $(echo "scale=4; 10/3" | bc)"
echo "10/3 via awk: $(awk 'BEGIN { printf "%.4f\n", 10/3 }')"

