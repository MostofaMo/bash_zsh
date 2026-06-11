#!/usr/bin/env zsh
# 102 — JSON / jq (Zsh) — identical jq usage.
set -uo pipefail
base="$(mktemp -d)"; cd "$base"

print '[{"name":"Ada","lang":"bash"},{"name":"Linus","lang":"zsh"}]' > p.json

if command -v jq >/dev/null 2>&1; then
  jq -r '.[].name' p.json
  jq -r '.[] | select(.lang=="bash") | .name' p.json
  # Capture jq output into a zsh array (one element per line):
  names=("${(@f)$(jq -r '.[].name' p.json)}")
  print "first name (1-indexed in zsh): $names[1]"
else
  echo "(jq not installed; commands are the same as Bash)"
fi

cd / && rm -rf "$base"

