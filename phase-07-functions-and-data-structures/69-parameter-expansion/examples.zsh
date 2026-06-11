#!/usr/bin/env zsh
# 69 — Parameter Expansion (Zsh)
set -uo pipefail

echo "default: ${name:-stranger}"
: "${dir:=/tmp/work}"; echo "dir=$dir"
flag=1; echo "alt: ${flag:+ON}"

s="abcdefgh"; echo "len=${#s} sub=${s:2:3}"

# DIFFERENCE: indirection uses (P) flag in Zsh, not ${!ref}:
greeting="hi there"; ref=greeting
echo "indirect: ${(P)ref}"

# Zsh expansion flags (bonus):
echo "upper: ${(U)s}   split: ${(s:c:)s}"

