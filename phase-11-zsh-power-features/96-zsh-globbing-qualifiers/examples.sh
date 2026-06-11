#!/usr/bin/env bash
# 96 — Globbing (Bash) — show Bash's options and the find-based equivalents.
set -uo pipefail
shopt -s globstar extglob nullglob
base="$(mktemp -d)"; cd "$base"

mkdir -p a/b
: > top.txt; : > note.log; : > keep.bak; : > a/b/deep.log; chmod +x top.txt

echo "=== recursive **: all .log files (needs globstar) ==="
printf '%s\n' **/*.log

echo "=== extglob: everything except *.bak ==="
printf '%s\n' !(*.bak)

echo "=== Bash has NO size/time qualifiers — use find instead ==="
echo "largest regular files:"; find . -type f -printf '%s %p\n' | sort -nr | head -n 2
echo "modified in last day:"; find . -type f -mtime -1 | head -n 3

cd / && rm -rf "$base"

