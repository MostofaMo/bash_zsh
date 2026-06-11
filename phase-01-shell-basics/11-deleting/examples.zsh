#!/usr/bin/env zsh
# 11 — Deleting (Zsh) — sandboxed.
set -euo pipefail

base="$(mktemp -d)"; cd "$base"
touch a.txt c.tmp d.tmp
mkdir emptydir

rm a.txt
rm *.tmp
rmdir emptydir && echo "removed empty dir"

# DIFFERENCE: a glob that matches nothing aborts the command in Zsh.
echo "=== Zsh glob safety ==="
echo "If you run 'rm *.xyz' and nothing matches, Zsh says 'no matches found'"
echo "and never runs rm. Bash would instead pass '*.xyz' literally to rm."
# Demonstrate safely (the || stops set -e from killing the script):
rm *.nope 2>&1 || echo "  -> Zsh aborted before rm ran (safer)."

cd / && rm -rf "$base"
echo "Sandbox cleaned up."

