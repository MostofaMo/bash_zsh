#!/usr/bin/env zsh
# 75 — Error Handling (Zsh)
set -uo pipefail

die() { echo "Error: $*" >&2; exit 1 }

# Explicit checks are the most portable approach:
need_file() {
  [[ -f "$1" ]] || { echo "missing: $1" >&2; return 1 }
  echo "ok: $1"
}
need_file /etc/hostname
need_file /nope || echo "handled missing file"

# Zsh supports an ERR trap too:
( trap 'echo "ERR trap fired"' ERR; false; echo "after" )

