#!/usr/bin/env zsh
# 59 — break and continue (Zsh) — identical to Bash.
set -uo pipefail

for i in {1..10}; do (( i % 2 == 0 )) && continue; printf '%d ' $i; done; echo

for w in a b c d; do [[ $w == c ]] && { echo "stop at c"; break; }; echo "saw $w"; done

for i in 1 2; do for j in 1 2; do [[ $i == 1 && $j == 2 ]] && break 2; echo "$i$j"; done; done

