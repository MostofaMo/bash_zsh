#!/usr/bin/env bash
# 24 — Pipes (Bash)
set -euo pipefail
base="$(mktemp -d)"; cd "$base"
printf 'apple\nbanana\napple\ncherry\nbanana\napple\n' > fruits.txt

echo "=== count lines ==="
cat fruits.txt | wc -l

echo "=== sort then de-duplicate ==="
sort fruits.txt | uniq

echo "=== count occurrences of each, most frequent first ==="
sort fruits.txt | uniq -c | sort -rn

echo "=== multi-stage: find 'a' fruits, uppercase them, number them ==="
grep a fruits.txt | sort -u | tr '[:lower:]' '[:upper:]' | nl

echo "=== Bash subshell gotcha: var set in a pipe is lost ==="
echo "value" | read v || true
echo "after pipe, v='${v:-EMPTY}'  (empty in Bash — last stage was a subshell)"

cd / && rm -rf "$base"

