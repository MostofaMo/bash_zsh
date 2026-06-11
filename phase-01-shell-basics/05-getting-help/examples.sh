#!/usr/bin/env bash
# 05 — Getting Help (Bash)

# --help gives a fast summary (we send it through `head` so output stays short):
echo "=== ls --help (first lines) ==="
ls --help 2>&1 | head -n 5

# `type` classifies a name:
echo "=== what kind of thing is 'cd'? ==="
type cd        # -> cd is a shell builtin

echo "=== what kind of thing is 'ls'? ==="
type ls        # -> ls is /usr/bin/ls (an external program)

# `help` is a Bash builtin for builtins:
echo "=== help for the 'pwd' builtin (first lines) ==="
help pwd 2>&1 | head -n 5

# man pages are interactive; here we just confirm one exists:
echo "=== is there a man page for grep? ==="
man -w grep 2>/dev/null && echo "yes, run: man grep"

