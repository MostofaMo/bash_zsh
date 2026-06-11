#!/usr/bin/env zsh
# 105 — Combining sed, awk & grep (Zsh) — identical external tools.
set -uo pipefail
base="$(mktemp -d)"; cd "$base"

print -l "INFO a" "ERROR b" "INFO c" "ERROR d" > log.txt
echo "errors only:";        grep ERROR log.txt
echo "error count:";        grep -c ERROR log.txt
echo "second field of each:"; awk '{print $2}' log.txt | sort | uniq -c
echo "uppercase INFO->NOTE:"; sed 's/INFO/NOTE/' log.txt

cd / && rm -rf "$base"

