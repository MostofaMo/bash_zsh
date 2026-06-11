#!/usr/bin/env zsh
# 58 — until Loops (Zsh) — identical to Bash.
set -uo pipefail

i=1
until (( i > 5 )); do printf '%d ' $i; (( i++ )); done; echo

attempt=0
until (( attempt >= 3 )); do (( attempt++ )); echo "try $attempt"; done
echo "done"

