#!/usr/bin/env bash
# 74 — Debugging Scripts (Bash)

echo "=== tracing with set -x (note the '+' lines) ==="
PS4='+ line ${LINENO}: '       # nicer trace prefix with line numbers
set -x
greeting="hello"
name="world"
echo "$greeting, $name"
set +x
echo "(tracing off again)"

echo
echo "=== strict mode catches mistakes early ==="
( set -euo pipefail
  echo "inside strict subshell"
  echo "unset var would abort here if we referenced one"
)

echo
echo "=== inspect a variable's value and type ==="
arr=(a b c)
declare -p arr
greeting="hi"
declare -p greeting

echo
echo "=== syntax check without running (run from a real shell) ==="
echo "   bash -n yourscript.sh   # reports syntax errors, runs nothing"

echo
echo "=== a debug-print helper ==="
dbg() { [[ ${DEBUG:-0} == 1 ]] && echo "DEBUG: $*" >&2; }
DEBUG=1 dbg "this only shows when DEBUG=1"

