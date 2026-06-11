#!/usr/bin/env bash
# 47 — Positional Parameters (Bash)
# We DEMONSTRATE by re-invoking ourselves and via a function, so it's self-contained.
set -uo pipefail

show_args() {
  echo "function name (\$0 in Bash = script): $0"
  echo "count (\$#): $#"
  echo "first (\$1): ${1:-<none>}"
  echo "all (\"\$@\"):"
  local i=1
  for a in "$@"; do echo "   [$i] $a"; ((i++)); done
}

echo "=== call with three arguments ==="
show_args apple "banana split" cherry

echo "=== shift drops the first argument ==="
demo_shift() {
  echo "before: \$1=$1 \$#=$#"
  shift
  echo "after : \$1=$1 \$#=$#"
}
demo_shift one two three

echo "=== set -- replaces the positional parameters ==="
set -- red green blue
echo "now \$2 = $2, count = $#"

echo "=== \"\$@\" keeps args separate, \"\$*\" joins them ==="
printf 'each (@): [%s]\n' "$@"
printf 'joined (*): [%s]\n' "$*"

