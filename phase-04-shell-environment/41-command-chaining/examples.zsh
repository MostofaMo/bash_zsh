#!/usr/bin/env zsh
# 41 — Command Chaining (Zsh) — identical operators and semantics as Bash.
set -uo pipefail
base="$(mktemp -d)"; cd "$base"

echo a; echo b
mkdir d && echo "made d"
ls /nope 2>/dev/null || echo "handled failure"
[ -d d ] && echo "d exists" || echo "no d"
{ echo x; echo y; } > g.txt; cat g.txt
(cd /tmp && echo "subshell pwd=$(pwd)"); echo "outer pwd=$(pwd)"
cd / && rm -rf "$base"

