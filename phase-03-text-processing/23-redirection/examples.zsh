#!/usr/bin/env zsh
# 23 — Redirection (Zsh)
set -euo pipefail
base="$(mktemp -d)"; cd "$base"

echo "line 1" > log.txt; echo "line 2" >> log.txt; cat log.txt
printf 'b\na\nc\n' > in.txt; echo "sorted:"; sort < in.txt

# DIFFERENCE: Zsh MULTIOS writes to multiple targets from one redirection:
echo "=== Zsh MULTIOS: one output, two files ==="
echo "written to both" > a.txt > b.txt
echo "a.txt:"; cat a.txt
echo "b.txt:"; cat b.txt

{ echo ok; echo bad 1>&2; } > combined.txt 2>&1
echo "combined:"; cat combined.txt

cd / && rm -rf "$base"

