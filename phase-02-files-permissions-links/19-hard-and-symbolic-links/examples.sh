#!/usr/bin/env bash
# 19 — Hard and Symbolic Links (Bash)
set -euo pipefail
base="$(mktemp -d)"; cd "$base"
echo "original data" > original.txt

echo "=== symbolic link (a shortcut) ==="
ln -s original.txt softlink
ls -l softlink
echo "readlink says it points to: $(readlink softlink)"
echo "reading through it: $(cat softlink)"

echo "=== hard link (same data, same inode) ==="
ln original.txt hardlink
echo "inode numbers (same = same data):"
ls -li original.txt hardlink

echo "=== delete the original; observe each link ==="
rm original.txt
echo "hard link still works (data survives):"
cat hardlink
echo "symlink now dangles (points to a gone path):"
cat softlink 2>&1 || echo "  -> broken symlink, as expected"

cd / && rm -rf "$base"

