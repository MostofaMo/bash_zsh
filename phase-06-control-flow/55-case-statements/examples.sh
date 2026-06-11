#!/usr/bin/env bash
# 55 — case Statements (Bash)
set -uo pipefail

service() {
  case "$1" in
    start)          echo "Starting the service..." ;;
    stop)           echo "Stopping the service..." ;;
    restart|reload) echo "Restarting the service..." ;;
    status)         echo "Service is running." ;;
    *)              echo "Usage: service {start|stop|restart|status}" ;;
  esac
}

echo "=== command dispatch ==="
for cmd in start reload status bogus; do
  printf '%-8s -> ' "$cmd"; service "$cmd"
done

echo "=== classify files by extension (glob patterns) ==="
classify() {
  case "$1" in
    *.jpg|*.jpeg|*.png|*.gif) echo "$1: image" ;;
    *.txt|*.md)               echo "$1: text" ;;
    *.sh|*.bash)              echo "$1: script" ;;
    *)                        echo "$1: unknown type" ;;
  esac
}
for f in photo.png notes.md run.sh data.bin; do classify "$f"; done

echo "=== character-class patterns ==="
grade() {
  case "$1" in
    [A-C]) echo "$1: passing" ;;
    [D-F]) echo "$1: failing" ;;
    *)     echo "$1: invalid grade" ;;
  esac
}
for g in A D Z; do grade "$g"; done

