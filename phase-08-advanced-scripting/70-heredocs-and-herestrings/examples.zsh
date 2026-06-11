#!/usr/bin/env zsh
# 70 — Heredocs and Here-strings (Zsh) — same syntax as Bash.
set -uo pipefail

cat <<EOF
expanded: $USER on $(date +%F)
EOF

cat <<'EOF'
literal: $USER not expanded
EOF

read -r a b <<< "hello world"
echo "a=$a b=$b"

