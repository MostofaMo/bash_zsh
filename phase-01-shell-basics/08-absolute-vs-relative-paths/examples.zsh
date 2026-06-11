#!/usr/bin/env zsh
# 08 — Absolute vs Relative Paths (Zsh)
# Path rules are an OS feature — identical to Bash. Zsh adds extra ~ shortcuts.
set -euo pipefail

base="$(mktemp -d)"
mkdir -p "$base/a/b/c"
echo "hello" > "$base/a/b/c/file.txt"

cd "$base/a"
echo "Current directory: $(pwd)"

echo "=== ABSOLUTE ==="; cat "$base/a/b/c/file.txt"
echo "=== RELATIVE ==="; cat b/c/file.txt
echo "=== with .. ==="; cd b; cat ../b/c/file.txt

# Zsh extra: ~+ is the current dir on the stack, ~- the previous (after pushd).
echo "=== Zsh-only tilde tricks exist (~+, ~-, named dirs) but paths resolve the same ==="
realpath c/file.txt

cd / && rm -rf "$base"

