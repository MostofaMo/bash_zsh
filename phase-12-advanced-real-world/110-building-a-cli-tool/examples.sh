#!/usr/bin/env bash
# 110 — Building a CLI Tool (Bash) — a complete mini "todo" CLI, self-contained.
set -euo pipefail

PROG="todo"
VERSION="1.0.0"
# Use a temp store so the demo doesn't touch your home dir.
STORE="$(mktemp)"
trap 'rm -f "$STORE"' EXIT

usage() {
  cat <<USAGE
$PROG $VERSION — a tiny todo list

USAGE:
  $PROG add <text>     add an item
  $PROG list           show all items
  $PROG done <n>       mark item n complete
  $PROG -h | --help    show this help
  $PROG --version      show version

Exit codes: 0 ok, 1 usage error, 2 not found.
USAGE
}

die() { echo "$PROG: $*" >&2; exit 1; }

cmd_add() {
  [[ $# -ge 1 ]] || die "add: needs text"
  printf '[ ] %s\n' "$*" >> "$STORE"
  echo "added: $*"
}

cmd_list() {
  if [[ -s "$STORE" ]]; then nl -ba "$STORE"; else echo "(no items)"; fi
}

cmd_done() {
  [[ "${1:-}" =~ ^[0-9]+$ ]] || die "done: need an item number"
  local n="$1"
  [[ $(wc -l < "$STORE") -ge $n ]] || { echo "$PROG: no item $n" >&2; exit 2; }
  # Mark the nth line done.
  sed -i "${n}s/^\[ \]/[x]/" "$STORE"
  echo "completed item $n"
}

main() {
  [[ $# -ge 1 ]] || { usage; exit 1; }
  case "$1" in
    -h|--help)  usage; exit 0 ;;
    --version)  echo "$PROG $VERSION"; exit 0 ;;
    add)  shift; cmd_add "$@" ;;
    list) shift; cmd_list ;;
    done) shift; cmd_done "$@" ;;
    *)    die "unknown command '$1' (try --help)" ;;
  esac
}

# --- demo run (acts as both the tool and its own test) ---------------------
echo "=== help ==="
main --help

echo
echo "=== add a few items ==="
main add "write README"
main add "test scripts"
main add "ship it"

echo
echo "=== list ==="
main list

echo
echo "=== complete item 2 ==="
main done 2

echo
echo "=== list again ==="
main list

echo
echo "=== error handling: unknown command (exit code shown) ==="
if main bogus 2>&1; then :; fi
echo "exit code was: $?"

