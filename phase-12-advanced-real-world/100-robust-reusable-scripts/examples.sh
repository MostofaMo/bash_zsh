#!/usr/bin/env bash
# 100 — Robust, Reusable Scripts (Bash) — the template, demonstrated.
set -euo pipefail
IFS=$'\n\t'

# --- helpers ---------------------------------------------------------------
die()  { echo "error: $*" >&2; exit 1; }
log()  { echo "[$(date +%T)] $*"; }

# --- cleanup via trap ------------------------------------------------------
workdir="$(mktemp -d)"
cleanup() { rm -rf "$workdir"; log "cleaned up $workdir"; }
trap cleanup EXIT

# --- the program -----------------------------------------------------------
process() {
  local name="$1"
  [[ -n "$name" ]] || die "process: empty name"
  local f="$workdir/$name.txt"
  printf 'record for %s\n' "$name" > "$f"
  log "wrote $f ($(wc -c < "$f") bytes)"
}

main() {
  log "starting; workdir=$workdir"
  # Simulate args (a real script would use "$@"):
  local items=(alpha beta gamma)
  for item in "${items[@]}"; do
    process "$item"
  done
  log "all done; produced $(ls "$workdir" | wc -l) files"
}

main "$@"
# trap fires here and removes the workdir.

