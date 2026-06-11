#!/usr/bin/env zsh
# 103 — Text Reports & Pipelines (Zsh) — same external pipeline tools.
set -uo pipefail
base="$(mktemp -d)"; cd "$base"

print -l "a 200" "b 404" "a 200" "c 500" "a 404" > req.log
echo "top first-fields:"
awk '{print $1}' req.log | sort | uniq -c | sort -nr | column -t
echo "status counts:"
awk '{print $2}' req.log | sort | uniq -c | sort -nr

cd / && rm -rf "$base"

