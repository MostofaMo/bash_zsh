#!/usr/bin/env zsh
# 14 — Wildcards and Globbing (Zsh)
set -euo pipefail
base="$(mktemp -d)"; cd "$base"
touch report1.txt report2.txt notes.md img0.png img9.png data.csv
mkdir sub; touch sub/deep.txt

echo "=== basic globs are identical ==="; ls *.txt
ls report?.txt
ls img[0-9].png

echo "=== ** works out of the box in Zsh (no globstar needed) ==="
ls **/*.txt

echo "=== Zsh glob qualifiers: (.) = regular files only ==="
ls *(.)

echo "=== newest file: *(.om[1]) ==="
ls *(.om[1])

echo "=== no-match aborts by default; NULL_GLOB makes it vanish instead ==="
setopt NULL_GLOB
echo "match *.xyz ->" *.xyz "(empty)"

cd / && rm -rf "$base"

