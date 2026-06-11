#!/usr/bin/env zsh
# 05 — Getting Help (Zsh)

echo "=== ls --help (first lines) ==="
ls --help 2>&1 | head -n 5

echo "=== what kind of thing is 'cd'? ==="
type cd

echo "=== what kind of thing is 'ls'? ==="
type ls

# DIFFERENCE: Zsh has NO `help` builtin. Use run-help (Alt+h interactively) or man.
echo "=== Zsh way to read about builtins ==="
echo "Run:  run-help cd     (interactive)"
echo "Or:   man zshbuiltins (documents all Zsh builtins)"

echo "=== is there a man page for grep? ==="
man -w grep 2>/dev/null && echo "yes, run: man grep"

