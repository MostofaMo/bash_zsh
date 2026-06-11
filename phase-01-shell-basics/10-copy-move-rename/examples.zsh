#!/usr/bin/env zsh
# 10 — Copy, Move, Rename (Zsh)
set -euo pipefail

base="$(mktemp -d)"; cd "$base"
echo "original content" > file.txt
mkdir folder

cp file.txt backup.txt
mv backup.txt renamed.txt
mv renamed.txt folder/
cp -r folder folder-copy
echo "after basic ops:"; find . | sort

echo "=== Zsh SUPERPOWER: zmv for mass rename ==="
autoload -U zmv          # load the zmv function
touch one.txt two.txt
# Capture the stem with (*) and reuse it as $1:
zmv '(*).txt' '$1.md'
echo "renamed to .md:"; ls *.md

cd / && rm -rf "$base"

