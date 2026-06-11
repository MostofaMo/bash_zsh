#!/usr/bin/env zsh
# 29 — tr (Zsh) — identical external tool.
echo "hello" | tr 'a-z' 'A-Z'
echo "a,b,c" | tr ',' '\n'
echo "x1y2z3" | tr -d '0-9'
echo "lots    of   space" | tr -s ' '
# Note: Zsh ALSO has built-in case conversion via parameter expansion:
v="hello"; echo "${v:u}"    # HELLO (Zsh-only ${var:u}/${var:l})

