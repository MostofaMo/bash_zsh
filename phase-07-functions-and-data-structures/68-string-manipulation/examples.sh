#!/usr/bin/env bash
# 68 — String Manipulation (Bash)
set -uo pipefail

f="/path/to/archive.tar.gz"

echo "=== length ==="
echo "${#f}"

echo "=== substring (offset 6, length 2) ==="
echo "${f:6:2}"           # 'to'

echo "=== basename / dirname via expansion ==="
echo "basename: ${f##*/}"   # archive.tar.gz (longest prefix up to last /)
echo "dirname:  ${f%/*}"    # /path/to       (shortest suffix from last /)

echo "=== strip extensions ==="
echo "drop .gz:        ${f%.gz}"      # ...archive.tar
echo "drop all .*.*:   ${f%%.*}"      # /path/to/archive

echo "=== replace ==="
echo "first / -> _:  ${f/\//_}"
echo "all  / -> _:   ${f//\//_}"

echo "=== prefix/suffix matching ==="
url="https://example.com/page"
echo "no scheme: ${url#https://}"     # example.com/page
echo "host only: ${url#https://}"; host=${url#https://}; echo "${host%%/*}"

echo "=== case (Bash uses ^^ and ,,) ==="
s="Hello"
echo "upper: ${s^^}   lower: ${s,,}   firstcap: ${s^}"

