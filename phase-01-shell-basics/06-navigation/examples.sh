#!/usr/bin/env bash
# 06 — Navigation (Bash)
set -euo pipefail

# Build a small directory tree to wander through:
base="$(mktemp -d)"
mkdir -p "$base/projects/web" "$base/projects/cli" "$base/notes"

cd "$base"
echo "I am here: $(pwd)"
echo "Contents:"; ls

echo "--- go into projects ---"
cd projects
echo "Now here: $(pwd)"; ls

echo "--- go up one level ---"
cd ..
echo "Back here: $(pwd)"

echo "--- jump straight to notes, then back ---"
cd notes
echo "At: $(pwd)"
cd -            # toggle to previous dir (prints it)
echo "Returned to: $(pwd)"

echo "--- directory stack with pushd/popd ---"
pushd projects/web >/dev/null; echo "pushed to: $(pwd)"
popd >/dev/null;               echo "popped to: $(pwd)"

cd / && rm -rf "$base"

