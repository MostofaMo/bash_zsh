#!/usr/bin/env bash
# 76 — Logging (Bash)
set -uo pipefail
base="$(mktemp -d)"; cd "$base"

# A small leveled logger. INFO -> stdout, WARN/ERROR -> stderr.
ts() { date '+%F %T'; }
log()  { echo "$(ts) [INFO]  $*"; }
warn() { echo "$(ts) [WARN]  $*" >&2; }
err()  { echo "$(ts) [ERROR] $*" >&2; }

echo "=== leveled logging to screen ==="
log "service starting"
warn "config file missing, using defaults"
err "could not connect (will retry)"

echo "=== log to a file AND screen with tee ==="
log "writing to both" | tee -a app.log
echo "--- app.log so far ---"; cat app.log

echo "=== redirect everything to a log for the rest of a block ==="
( exec >> session.log 2>&1
  log "this line goes only to session.log"
  echo "so does this raw echo"
)
echo "--- session.log ---"; cat session.log

echo "=== include script name + PID for context ==="
ctxlog() { echo "$(ts) [$$] ${0##*/}: $*"; }
ctxlog "started with pid $$"

echo "=== system journal (commented; needs a real system) ==="
echo "   logger -t myscript 'job finished'   # -> journalctl -t myscript"

cd / && rm -rf "$base"

