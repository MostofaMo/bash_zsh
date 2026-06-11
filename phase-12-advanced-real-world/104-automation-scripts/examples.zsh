#!/usr/bin/env zsh
# 104 — Automation Scripts (Zsh) — same idea; uses a zsh glob qualifier for cleanup.
setopt err_exit no_unset pipe_fail extended_glob
base="$(mktemp -d)"; src="$base/data"; backups="$base/backups"
mkdir -p "$src" "$backups"; print "data" > "$src/a.txt"

log() { print "[$(date +%T)] $*"; }
out="$backups/backup-$(date +%F).tar.gz"
log "backup -> $out"
tar -czf "$out.tmp" -C "$src" . && mv "$out.tmp" "$out"

# zsh: select backups older than the newest 7 via glob + order qualifier
log "newest backups (om = order by mtime):"
print -l $backups/backup-*.tar.gz(omN) | head -n 3

rm -rf "$base"

