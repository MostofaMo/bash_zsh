#!/usr/bin/env bash
# 69 — Parameter Expansion (Bash)
set -uo pipefail

echo "=== :- default when unset/empty (no assignment) ==="
unset name
echo "Hello, ${name:-stranger}"
echo "name is still: ${name:-<unset>}"

echo "=== := default AND assign ==="
unset dir
: "${dir:=/tmp/work}"
echo "dir was assigned: $dir"

echo "=== :+ use alt only if set ==="
flag=1
echo "verbose mode: ${flag:+ENABLED}"
unset flag
echo "verbose mode: ${flag:+ENABLED}<-(empty because flag unset)"

echo "=== :? required value (caught here so the demo continues) ==="
( unset token; echo "${token:?token is required}" ) 2>&1 || echo "  -> errored as designed"

echo "=== length and substring ==="
s="abcdefgh"
echo "len=${#s}  sub(2,3)=${s:2:3}"

echo "=== indirection: \${!ref} (Bash) ==="
greeting="hi there"
ref="greeting"
echo "indirect: ${!ref}"

echo "=== practical: config with sensible defaults ==="
PORT=${PORT:-8080}
HOST=${HOST:-0.0.0.0}
echo "serving on $HOST:$PORT"

