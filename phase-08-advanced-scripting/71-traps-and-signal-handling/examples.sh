#!/usr/bin/env bash
# 71 — Traps and Signal Handling (Bash)
set -uo pipefail

echo "=== EXIT trap guarantees cleanup ==="
tmp="$(mktemp -d)"
trap 'echo "  [cleanup] removing $tmp"; rm -rf "$tmp"' EXIT
echo "created temp dir: $tmp"
touch "$tmp/work.tmp"
echo "doing work... (the EXIT trap will clean up automatically)"

echo "=== handling Ctrl+C (INT) — here we send the signal to ourselves ==="
trap 'echo "  [INT] caught interrupt, would shut down gracefully"' INT
# Demonstrate by raising INT inside a subshell so the script keeps going:
( trap 'echo "    subshell saw INT"; exit 0' INT; kill -INT $$ 2>/dev/null; sleep 0.1 ) 2>/dev/null || true
echo "main script continues after the demo"

echo "=== ignoring a signal, then restoring it ==="
trap '' TERM            # ignore TERM
echo "TERM is now ignored"
trap - TERM             # restore default
echo "TERM handling restored to default"

echo "=== multiple signals, one handler ==="
cleanup() { echo "  [cleanup] handler ran"; }
trap cleanup INT TERM HUP
echo "registered cleanup for INT, TERM, HUP"
# (EXIT trap above will fire as the script ends)

