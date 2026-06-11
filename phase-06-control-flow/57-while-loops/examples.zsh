#!/usr/bin/env zsh
# 57 — while Loops (Zsh)
set -uo pipefail

i=1; while (( i <= 5 )); do printf '%d ' $i; (( i++ )); done; echo

# DIFFERENCE: in Zsh the pipeline's last stage runs in the current shell,
# so a variable changed inside the while DOES persist:
count=0
printf 'x\ny\nz\n' | while read -r _; do (( count++ )); done
echo "after pipe, count = $count  (3 in Zsh!)"

k=0; while true; do (( k++ )); (( k >= 3 )) && break; done
echo "broke at k=$k"

