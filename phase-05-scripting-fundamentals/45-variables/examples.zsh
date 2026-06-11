#!/usr/bin/env zsh
# 45 — Variables (Zsh)
set -uo pipefail

greeting="Hello"; name="Sam"
echo "$greeting, $name!"
echo "${name}'s report"
echo "default: ${missing:-fallback}"
count=5; echo "next: $((count + 1))"

# Zsh case modification differs from Bash:
echo "upper (Zsh): ${name:u}"   # SAM   (Bash would use ${name^^})
echo "lower (Zsh): ${name:l}"   # sam
readonly PI=3.14; echo "PI=$PI"

