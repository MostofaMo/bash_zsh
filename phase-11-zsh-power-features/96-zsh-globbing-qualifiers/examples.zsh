#!/usr/bin/env zsh
# 96 — Globbing Qualifiers (Zsh) — the real power. Safe temp sandbox.
setopt extended_glob null_glob
base="$(mktemp -d)"; cd "$base"

mkdir -p a/b
: > top.txt; : > note.log; : > keep.bak; : > a/b/deep.log
chmod +x top.txt

echo "=== only directories: *(/) ==="
print -l *(/N)

echo "=== only regular files: *(.) ==="
print -l *(.N)

echo "=== only executable files: *(*) ==="
print -l *(*N)

echo "=== recursive .log files: **/*.log ==="
print -l **/*.log(N)

echo "=== everything EXCEPT *.bak (extended_glob ^) ==="
print -l ^*.bak(.N)

echo "=== largest regular files first, take 2: *(.OL[1,2]) ==="
echo big1 > big.txt; echo "biggerdata!!" > bigger.txt
print -l *(.OL[1,2]N)

echo "=== files modified in the last hour: *(.mh-1) ==="
print -l *(.mh-1N)

cd / && rm -rf "$base"

