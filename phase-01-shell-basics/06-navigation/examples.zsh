#!/usr/bin/env zsh
# 06 — Navigation (Zsh)
set -euo pipefail

base="$(mktemp -d)"
mkdir -p "$base/projects/web" "$base/projects/cli" "$base/notes"

cd "$base"
echo "I am here: $(pwd)"; ls

# DIFFERENCE: Zsh's AUTO_CD lets you omit `cd` entirely.
setopt auto_cd
echo "--- AUTO_CD: just type the folder name ---"
projects        # same as: cd projects
echo "Now here: $(pwd)"

cd ..
notes           # AUTO_CD again
echo "At: $(pwd)"

cd -            # back to previous
echo "Returned to: $(pwd)"

cd / && rm -rf "$base"

