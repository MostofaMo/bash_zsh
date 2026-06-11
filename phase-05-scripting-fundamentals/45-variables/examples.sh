#!/usr/bin/env bash
# 45 — Variables (Bash)
set -uo pipefail

echo "=== assign (no spaces!) and read ==="
greeting="Hello"
name="Sam"
echo "$greeting, $name!"

echo "=== braces delimit the name ==="
file="report"
echo "${file}_2026.txt"

echo "=== default value if unset/empty ==="
echo "Nickname: ${nickname:-(none set)}"

echo "=== numbers and arithmetic ==="
count=5
echo "count=$count, next=$((count + 1))"

echo "=== readonly prevents changes ==="
readonly PI=3.14159
echo "PI=$PI"
PI=3 2>/dev/null || echo "  -> can't change a readonly variable (expected)"

echo "=== unset removes a variable ==="
temp="bye"
unset temp
echo "temp is now: ${temp:-unset}"

echo "=== common mistake ==="
echo "Wrong:  name = Sam   (spaces make the shell try to RUN 'name')"
echo "Right:  name=Sam"

