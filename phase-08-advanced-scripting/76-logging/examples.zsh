#!/usr/bin/env zsh
# 76 — Logging (Zsh) — identical to Bash; built from echo/date/redirection.
set -uo pipefail
base="$(mktemp -d)"; cd "$base"

log()  { echo "$(date '+%F %T') [INFO]  $*" }
err()  { echo "$(date '+%F %T') [ERROR] $*" >&2 }

log "starting"
err "something to note"
log "saved to file" | tee -a app.log
echo "--- app.log ---"; cat app.log
cd / && rm -rf "$base"

