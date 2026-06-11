#!/usr/bin/env zsh
# 51 — Conditional Tests (Zsh) — [ ] and [[ ]] behave like Bash for everyday use.
set -uo pipefail

x="yes"
[ "$x" = "yes" ] && echo "POSIX test ok"
[[ $x == y* ]]   && echo "[[ ]] glob match ok"

n=15
[[ $n -gt 10 && $n -lt 20 ]] && echo "in range"
[[ -z "" ]] && echo "empty detected"
echo "Prefer [[ ]] and quote variables — same advice as Bash."

