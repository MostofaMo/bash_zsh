#!/usr/bin/env bash
# 30 — sed (Bash)
set -euo pipefail
base="$(mktemp -d)"; cd "$base"
cat > config.conf <<'CONF'
# main config
host = localhost
port = 8080
# debugging
level = DEBUG
CONF

echo "=== simple substitution (stream) ==="
echo "hello world" | sed 's/world/sed/'

echo "=== replace ALL occurrences with g ==="
echo "a a a a" | sed 's/a/b/g'

echo "=== print only lines 2-3 ==="
sed -n '2,3p' config.conf

echo "=== delete comment lines ==="
sed '/^#/d' config.conf

echo "=== change a value, then show file ==="
sed -i 's/DEBUG/INFO/' config.conf
cat config.conf

echo "=== in-place with backup ==="
sed -i.bak 's/8080/9090/' config.conf
echo "new:"; grep port config.conf
echo "backup kept:"; grep port config.conf.bak

echo "=== alternate delimiter for paths ==="
echo "/usr/local/bin" | sed 's#/usr/local#/opt#'

cd / && rm -rf "$base"

