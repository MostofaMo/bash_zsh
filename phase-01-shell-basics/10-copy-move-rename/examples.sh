#!/usr/bin/env bash
# 10 — Copy, Move, Rename (Bash)
set -euo pipefail

base="$(mktemp -d)"; cd "$base"
echo "original content" > file.txt
mkdir folder

echo "=== copy a file ==="
cp file.txt backup.txt
ls

echo "=== rename (move within same dir) ==="
mv backup.txt renamed.txt
ls

echo "=== move a file into a folder ==="
mv renamed.txt folder/
ls folder

echo "=== copy a whole folder (recursive) ==="
cp -r folder folder-copy
find . -type d

echo "=== safe copy: -i asks, -v reports, -n never clobbers ==="
cp -v file.txt file2.txt
cp -n file.txt file2.txt && echo "(-n kept the existing file2.txt)"

echo "=== Bash mass-rename: .txt -> .md via a loop ==="
touch one.txt two.txt
for f in *.txt; do mv -- "$f" "${f%.txt}.md"; done
ls *.md

cd / && rm -rf "$base"

