#!/usr/bin/env zsh
# 47 — Positional Parameters (Zsh)
set -uo pipefail

show() {
  # DIFFERENCE: in Zsh, $0 inside a function is the FUNCTION name by default.
  echo "\$0 here (Zsh = function name): $0"
  echo "count: $#  first: ${1:-none}"
  for a in "$@"; do echo "  arg: $a"; done
  # Zsh extra: positional params are also the $argv array:
  echo "via argv array: $argv[1] (total $#argv)"
}
show one "two words" three

set -- a b c
echo "after set --: \$2=$2"

