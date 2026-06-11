#!/usr/bin/env bash
# 73 — getopts (Bash)
set -uo pipefail

# A self-contained parser we call with sample argument lists.
parse() {
  local verbose=0 outfile="" name=""
  local OPTIND=1 opt          # reset OPTIND for each call
  while getopts ":vo:n:" opt; do
    case "$opt" in
      v) verbose=1 ;;
      o) outfile="$OPTARG" ;;
      n) name="$OPTARG" ;;
      \?) echo "  unknown option: -$OPTARG" >&2; return 1 ;;
      :)  echo "  option -$OPTARG requires an argument" >&2; return 1 ;;
    esac
  done
  shift $((OPTIND-1))
  echo "  verbose=$verbose outfile='$outfile' name='$name' remaining='$*'"
}

echo "=== -v flag plus -o with an argument ==="
parse -v -o result.txt file1 file2

echo "=== bundled flags and inline arg ==="
parse -vn Sam extra

echo "=== a missing argument is reported ==="
parse -o || true

echo "=== an unknown option is reported ==="
parse -x || true

