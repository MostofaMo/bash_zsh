#!/usr/bin/env zsh
# 100 — Robust, Reusable Scripts (Zsh) — same template; note the zsh-style options.
setopt err_exit no_unset pipe_fail   # zsh's equivalent of set -euo pipefail

die() { print -u2 "error: $*"; exit 1; }
log() { print "[$(date +%T)] $*"; }

workdir="$(mktemp -d)"
cleanup() { rm -rf "$workdir"; log "cleaned up"; }
trap cleanup EXIT

process() {
  local name="$1"
  [[ -n "$name" ]] || die "empty name"
  print "record for $name" > "$workdir/$name.txt"
  log "wrote $name.txt"
}

main() {
  log "workdir=$workdir"
  local items=(alpha beta gamma)   # zsh arrays are 1-indexed
  for item in $items; do process "$item"; done
  log "produced ${#items} files"
}

main "$@"

