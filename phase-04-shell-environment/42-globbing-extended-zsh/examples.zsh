#!/usr/bin/env zsh
# 42 — Extended Globbing (Zsh power globs + qualifiers)
set -uo pipefail
setopt extended_glob
base="$(mktemp -d)"; cd "$base"
touch keep.txt a.bak b.bak photo.jpg notes.md
mkdir sub; touch sub/deep.txt
dd if=/dev/zero of=big.bin bs=1M count=2 status=none

echo "=== recursive ** is built in ==="
ls **/*.txt

echo "=== negation: everything except .bak ==="
ls *~*.bak

echo "=== glob qualifiers ==="
echo "regular files only  *(.):"; ls *(.)
echo "directories only    *(/):"; ls -d *(/)
echo "files > 1 MB        *(.Lm+1):"; ls **/*(.Lm+1)
echo "newest single file  *(.om[1]):"; ls *(.om[1])

cd / && rm -rf "$base"

