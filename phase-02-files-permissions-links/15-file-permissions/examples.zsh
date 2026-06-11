#!/usr/bin/env zsh
# 15 — File Permissions (Zsh)
# chmod and ls -l are OS tools → identical to Bash.
set -euo pipefail
base="$(mktemp -d)"; cd "$base"
echo 'echo hi' > script.sh
chmod +x script.sh
ls -l script.sh
./script.sh

# Zsh nicety: combine with glob qualifiers to chmod many files at once.
touch a.sh b.sh c.sh
chmod +x *.sh
echo "all .sh now executable:"; ls -l *.sh

cd / && rm -rf "$base"

