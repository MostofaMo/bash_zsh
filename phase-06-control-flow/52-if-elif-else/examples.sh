#!/usr/bin/env bash
# 52 — if / elif / else (Bash)
set -uo pipefail

classify() {
  local n="$1"
  if   (( n < 0 )); then echo "$n is negative"
  elif (( n == 0 )); then echo "$n is zero"
  elif (( n < 10 )); then echo "$n is a small positive"
  else                    echo "$n is large"
  fi
}

echo "=== numeric branching ==="
for v in -3 0 7 42; do classify "$v"; done

echo "=== file-type decision ==="
base="$(mktemp -d)"; touch "$base/afile"; mkdir "$base/adir"
check() {
  if   [[ -f $1 ]]; then echo "$1 is a regular file"
  elif [[ -d $1 ]]; then echo "$1 is a directory"
  else                   echo "$1 does not exist"
  fi
}
check "$base/afile"
check "$base/adir"
check "$base/nope"
rm -rf "$base"

echo "=== condition can be ANY command ==="
if echo "hello world" | grep -q world; then
  echo "the word 'world' was found"
fi

