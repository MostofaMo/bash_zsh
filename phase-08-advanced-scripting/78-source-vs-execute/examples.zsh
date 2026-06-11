#!/usr/bin/env zsh
# 78 — source vs Execute (Zsh) — same mechanism as Bash.
set -uo pipefail
base="$(mktemp -d)"; cd "$base"

cat > lib.zsh <<'EOF'
MY=1
hi() { echo "sourced function says hi" }
EOF

echo "=== execute: isolated ==="
zsh ./lib.zsh; echo "MY after execute: ${MY:-unset}"

echo "=== source: persists ==="
source ./lib.zsh
echo "MY after source: $MY"
hi
cd / && rm -rf "$base"

