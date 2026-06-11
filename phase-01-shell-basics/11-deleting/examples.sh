#!/usr/bin/env bash
# 11 — Deleting (Bash) — runs entirely inside a throwaway sandbox.
set -euo pipefail

base="$(mktemp -d)"; cd "$base"
echo "We are sandboxed in: $(pwd)  (nothing important here)"

touch a.txt b.txt c.tmp d.tmp
mkdir -p emptydir fulldir
echo x > fulldir/inside.txt

echo "=== delete a single file ==="
rm a.txt
ls

echo "=== delete by pattern (look first!) ==="
echo "Files matching *.tmp:"; ls *.tmp
rm *.tmp
ls

echo "=== rmdir removes ONLY empty dirs ==="
rmdir emptydir && echo "removed emptydir"
rmdir fulldir 2>&1 || echo "rmdir refused fulldir because it is not empty (good!)"

echo "=== to remove a non-empty folder you need -r ==="
rm -r fulldir
ls

echo "=== SAFETY DEMO: -i would prompt; we just show the idea ==="
echo "Interactive form:  rm -i b.txt   (asks y/n before deleting)"
rm -f b.txt   # -f used here only to keep the script non-interactive

cd / && rm -rf "$base"
echo "Sandbox cleaned up."

