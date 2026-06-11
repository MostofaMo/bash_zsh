#!/usr/bin/env bash
# 23 — Redirection (Bash)
set -euo pipefail
base="$(mktemp -d)"; cd "$base"

echo "=== > overwrites, >> appends ==="
echo "line 1" > log.txt
echo "line 2" >> log.txt
cat log.txt

echo "=== < feeds a file as input ==="
printf 'banana\napple\ncherry\n' > fruits.txt
sort < fruits.txt

echo "=== separate stdout and stderr ==="
# This command prints to BOTH streams:
{ echo "this is normal output"; echo "this is an error" 1>&2; } \
    > out.txt 2> err.txt
echo "out.txt:"; cat out.txt
echo "err.txt:"; cat err.txt

echo "=== merge: send errors to the same place as output ==="
{ echo "ok"; echo "bad" 1>&2; } > combined.txt 2>&1
cat combined.txt

echo "=== discard errors with /dev/null ==="
ls /nonexistent 2>/dev/null || echo "(error was silenced)"

cd / && rm -rf "$base"

