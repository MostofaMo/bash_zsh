#!/usr/bin/env bash
# 12 — Viewing Files (Bash)
set -euo pipefail

base="$(mktemp -d)"; cd "$base"
# Make a 50-line file to view.
for i in $(seq 1 50); do echo "line $i"; done > data.txt

echo "=== cat: whole file (showing it's 50 lines) ==="
cat data.txt | tail -n 2     # show last couple to prove it's all there

echo "=== head: first 5 lines ==="
head -n 5 data.txt

echo "=== tail: last 5 lines ==="
tail -n 5 data.txt

echo "=== nl: numbered lines (first 3) ==="
nl data.txt | head -n 3

echo "=== cat -n also numbers (first 3) ==="
cat -n data.txt | head -n 3

echo "=== less is interactive; in a real terminal run: less data.txt ==="
echo "   (inside less:  q quit, / search, G end, g start, Space page down)"

cd / && rm -rf "$base"

