#!/usr/bin/env zsh
# 77 — Subshells (Zsh)
set -uo pipefail

x=1
( x=99; cd /tmp; echo "inside: x=$x pwd=$(pwd)" )
echo "outside: x=$x pwd=$(pwd)"

# DIFFERENCE: in Zsh the LAST pipe stage runs in the current shell:
count=0
seq 1 5 | while read -r _; do (( count++ )); done
echo "after pipe: count=$count  (5 in Zsh — not a subshell for the last stage!)"

