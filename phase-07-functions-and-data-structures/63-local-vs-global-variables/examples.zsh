#!/usr/bin/env zsh
# 63 — Local vs Global Variables (Zsh) — `local` works the same.
set -uo pipefail

x="global"
f() { local x="local"; echo "inside: $x" }
f
echo "outside: $x"

# typeset inside a function is also local in Zsh:
g() { typeset y=42; echo "y=$y" }
g
echo "y outside: ${y:-unset}"

