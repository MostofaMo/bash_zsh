#!/usr/bin/env bash
# 104 — Automation Scripts (Bash) — a self-contained backup + cleanup demo, fully sandboxed.
set -euo pipefail

base="$(mktemp -d)"
src="$base/data"; backups="$base/backups"
mkdir -p "$src" "$backups"
echo "important" > "$src/file1.txt"
echo "config"    > "$src/file2.cfg"

log() { echo "[$(date +%T)] $*"; }
DRY_RUN="${DRY_RUN:-0}"

run() {   # run a command, or just print it in dry-run mode
  if [[ "$DRY_RUN" == "1" ]]; then echo "DRY: $*"; else "$@"; fi
}

backup() {
  local out="$backups/backup-$(date +%F).tar.gz"
  log "backing up $src -> $out"
  # Atomic: build a temp tarball, then move it into place.
  run tar -czf "$out.tmp" -C "$src" .
  run mv "$out.tmp" "$out"
  log "done: $(ls -1 "$backups" | tail -n1)"
}

# Keep only the N most recent backups (here we just demo the logic).
rotate() {
  local keep="$1"
  log "would keep newest $keep backups; deleting older ones"
  # (only one backup exists in this demo, so nothing is deleted)
  ls -1t "$backups"/backup-*.tar.gz 2>/dev/null | tail -n +"$((keep+1))" | while read -r old; do
    run rm -f "$old"
  done
}

echo "=== normal run ==="
backup
rotate 7

echo
echo "=== dry-run mode (DRY_RUN=1) — prints actions, changes nothing ==="
DRY_RUN=1 backup

echo
echo "backups present: $(ls -1 "$backups")"
rm -rf "$base"

