#!/usr/bin/env bash
# 25 — Standard Streams (Bash)
set -euo pipefail
base="$(mktemp -d)"; cd "$base"

# A helper that writes to BOTH stdout and stderr:
demo() { echo "RESULT on stdout"; echo "DIAGNOSTIC on stderr" >&2; }

echo "=== by default both appear on screen ==="
demo

echo "=== capture only stdout; stderr still shows ==="
demo 1> out.txt
echo "(stderr appeared above) — out.txt has:"; cat out.txt

echo "=== capture only stderr ==="
demo 2> err.txt 1>/dev/null
echo "err.txt has:"; cat err.txt

echo "=== split into two files ==="
demo 1> o.txt 2> e.txt
echo "o.txt: $(cat o.txt)   e.txt: $(cat e.txt)"

echo "=== a script printing its own error to stderr ==="
echo "this is an error message" >&2

cd / && rm -rf "$base"

