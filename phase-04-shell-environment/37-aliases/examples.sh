#!/usr/bin/env bash
# 37 — Aliases (Bash)
# NOTE: by default aliases are disabled in non-interactive scripts. We enable
# them here just to demonstrate; in real life you put aliases in ~/.bashrc.
shopt -s expand_aliases

echo "=== define and use an alias ==="
alias ll='ls -lah'
alias greet='echo "Hello from an alias!"'
greet

echo "=== list a specific alias ==="
alias greet

echo "=== bypass an alias with a backslash ==="
alias ls='ls --color=always'
\ls >/dev/null && echo "(\\ls ran the real ls, ignoring the alias)"

echo "=== remove an alias ==="
unalias greet
type greet 2>/dev/null || echo "greet is no longer an alias"

echo "=== for scripts, prefer a function over an alias ==="
say() { echo "function says: $*"; }
say hi there

