#!/usr/bin/env zsh
# 74 — Debugging Scripts (Zsh) — same flags as Bash.

PS4='+ %N:%i: '       # Zsh trace prefix: source name + line
set -x
x=1; y=2; echo $(( x + y ))
set +x

# Inspect a variable (Zsh uses typeset -p):
arr=(a b c)
typeset -p arr

# Strict mode is identical:
( set -euo pipefail; echo "strict ok" )
echo "Tip: run 'zsh -n script.zsh' to syntax-check without executing."

