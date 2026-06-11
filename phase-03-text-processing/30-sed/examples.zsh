#!/usr/bin/env zsh
# 30 — sed (Zsh) — identical external tool.
set -euo pipefail
base="$(mktemp -d)"; cd "$base"
printf '# comment\nhost = local\nlevel = DEBUG\n' > c.conf

echo "hello world" | sed 's/world/zsh/'
echo "---"; sed '/^#/d' c.conf
echo "---"; sed -i 's/DEBUG/INFO/' c.conf; cat c.conf
cd / && rm -rf "$base"

