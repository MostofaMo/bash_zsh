#!/usr/bin/env zsh
# 68 — String Manipulation (Zsh)
set -uo pipefail

f="/path/to/archive.tar.gz"
echo "length: ${#f}"
echo "basename: ${f##*/}"
echo "dirname:  ${f%/*}"
echo "drop .gz: ${f%.gz}"
echo "replace all / -> _: ${f//\//_}"

# DIFFERENCE: Zsh case conversion uses :u / :l (not ^^ / ,,):
s="Hello"
echo "upper: ${s:u}   lower: ${s:l}"
echo "capitalize (Zsh flag): ${(C)s}"

