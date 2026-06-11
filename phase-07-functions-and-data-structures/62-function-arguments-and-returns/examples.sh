#!/usr/bin/env bash
# 62 — Function Arguments and Returns (Bash)
set -uo pipefail

echo "=== arguments arrive as \$1, \$2, ... ==="
describe() {
  echo "got $# args; first='$1' second='${2:-<none>}'"
  echo "all: $*"
}
describe alpha "beta gamma"

echo "=== return sets STATUS (success/failure), not a value ==="
is_even() { (( $1 % 2 == 0 )); }   # the (( )) result becomes the status
is_even 4 && echo "4 is even"
is_even 5 || echo "5 is odd"

echo "=== to return DATA, print it and capture with \$(...) ==="
max() {
  if (( $1 > $2 )); then echo "$1"; else echo "$2"; fi
}
big=$(max 17 42)
echo "max(17,42) = $big"

echo "=== explicit return codes for richer status ==="
validate() {
  [[ -z "$1" ]] && return 2      # 2 = empty
  [[ "$1" =~ ^[0-9]+$ ]] || return 3   # 3 = not a number
  return 0
}
validate "123"; echo "validate 123 -> $?"
validate "abc"; echo "validate abc -> $?"
validate "";    echo "validate ''  -> $?"

echo "=== required argument via \${1:?} ==="
need() { echo "processing ${1:?must pass a value}"; }
need hello

