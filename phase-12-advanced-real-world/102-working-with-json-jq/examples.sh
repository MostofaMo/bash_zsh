#!/usr/bin/env bash
# 102 — Working with JSON / jq (Bash) — falls back gracefully if jq is missing.
set -uo pipefail
base="$(mktemp -d)"; cd "$base"

cat > people.json <<'JSON'
[
  {"id":1,"name":"Ada","lang":"bash","active":true},
  {"id":2,"name":"Linus","lang":"zsh","active":false},
  {"id":3,"name":"Grace","lang":"bash","active":true}
]
JSON

if ! command -v jq >/dev/null 2>&1; then
  echo "jq is not installed; install it to run these. Commands shown below:"
  echo "  jq -r '.[].name' people.json"
  cd / && rm -rf "$base"; exit 0
fi

echo "=== all names (raw) ==="
jq -r '.[].name' people.json

echo "=== only active people, as 'id name' ==="
jq -r '.[] | select(.active) | "\(.id) \(.name)"' people.json

echo "=== group: how many use each language? ==="
jq -r 'group_by(.lang)[] | "\(.[0].lang): \(length)"' people.json

echo "=== reshape into a new object ==="
jq -c 'map({person: .name, uses: .lang})' people.json

echo "=== TSV table ==="
jq -r '.[] | [.id, .name, .lang] | @tsv' people.json

echo "=== pass a shell variable in safely with --arg ==="
want="bash"
jq -r --arg L "$want" '.[] | select(.lang==$L) | .name' people.json

echo "=== feed jq into a Bash loop ==="
while IFS= read -r name; do echo "  hello, $name"; done < <(jq -r '.[].name' people.json)

cd / && rm -rf "$base"

