#!/usr/bin/env zsh
# 73 — getopts (Zsh) — POSIX getopts works the same.
set -uo pipefail

parse() {
  local verbose=0 outfile=""
  local OPTIND=1 opt
  while getopts ":vo:" opt; do
    case "$opt" in
      v) verbose=1 ;;
      o) outfile="$OPTARG" ;;
      \?) echo "unknown -$OPTARG"; return 1 ;;
      :)  echo "-$OPTARG needs arg"; return 1 ;;
    esac
  done
  shift $((OPTIND-1))
  echo "verbose=$verbose out=$outfile rest=$*"
}
parse -v -o out.txt a b

# Zsh bonus: zparseopts also supports LONG options (Zsh-only):
echo "Zsh also has zparseopts for --long-style options."

