#!/usr/bin/env zsh
# 52 — if / elif / else (Zsh) — identical structure to Bash.
set -uo pipefail

n=7
if   (( n < 0 )); then echo neg
elif (( n == 0 )); then echo zero
else echo "positive: $n"
fi

f=/etc/hosts
if [[ -f $f ]]; then echo "$f exists"; else echo "missing"; fi

if date | grep -q 2026; then echo "it's 2026"; fi

