#!/usr/bin/env bash
# 08 — Absolute vs Relative Paths (Bash)
set -euo pipefail

base="$(mktemp -d)"
mkdir -p "$base/a/b/c"
echo "hello" > "$base/a/b/c/file.txt"

cd "$base/a"
echo "Current directory: $(pwd)"

echo "=== ABSOLUTE path always works regardless of where we are ==="
cat "$base/a/b/c/file.txt"

echo "=== RELATIVE path, from inside a/ ==="
cat b/c/file.txt        # relative to current dir
cat ./b/c/file.txt      # explicit 'here'

echo "=== Move into b/ and use .. to go back up ==="
cd b
cat ../b/c/file.txt     # up to a/, then down again (silly but valid)
cat c/file.txt          # simpler relative path

echo "=== Turn a relative path into an absolute one ==="
realpath c/file.txt

cd / && rm -rf "$base"

