#!/usr/bin/env bash
# 75 — Error Handling (Bash)
set -uo pipefail   # (omitting -e here so the demo can show handling explicitly)

die() { echo "Error: $*" >&2; exit 1; }

echo "=== explicit check with || die ==="
( base="$(mktemp -d)"
  cp "$base/missing.txt" "$base/out.txt" 2>/dev/null || echo "  handled: copy failed (file missing)"
  rm -rf "$base"
)

echo "=== validating inputs early ==="
process() {
  local f="$1"
  [[ -n "$f" ]]   || { echo "  no filename given" >&2; return 2; }
  [[ -f "$f" ]]   || { echo "  '$f' does not exist" >&2; return 3; }
  echo "  would process $f"
}
process ""            || echo "  -> returned $?"
process /no/such/file || echo "  -> returned $?"
process /etc/hostname && echo "  (real file ok)"

echo "=== ERR trap fires on any failing command ==="
( trap 'echo "  [ERR trap] a command failed (status $?)"' ERR
  false                       # triggers the trap
  echo "  continued after the failing command"
)

echo "=== strict mode demo in a subshell ==="
( set -e
  echo "  step 1 ok"
  false || true               # we neutralize this one
  echo "  step 2 ok (we handled the failure)"
)

echo "main script finished cleanly"

