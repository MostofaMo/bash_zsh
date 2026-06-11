#!/usr/bin/env zsh
# 46 — Reading User Input (Zsh)
set -uo pipefail

# DIFFERENCE: Zsh prompt form is  read "var?Prompt"  (no -p flag).
echo "=== Zsh prompt form (interactive) ==="
echo '   read "name?Your name: "'

# Reading piped input works the same:
echo "Grace" | { read -r name; echo "Hello, $name" }

# Line-by-line file reading is identical:
base="$(mktemp -d)"; printf 'one\ntwo\n' > "$base/f.txt"
while IFS= read -r line; do echo "got: $line"; done < "$base/f.txt"
rm -rf "$base"

# Multiple fields:
echo "Sam 30" | { read -r who age; echo "$who/$age" }

