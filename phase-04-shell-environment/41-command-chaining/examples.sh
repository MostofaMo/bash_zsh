#!/usr/bin/env bash
# 41 — Command Chaining (Bash)
set -uo pipefail
base="$(mktemp -d)"; cd "$base"

echo "=== ; runs both regardless ==="
echo "first"; echo "second"

echo "=== && runs the second only on success ==="
mkdir newdir && echo "mkdir succeeded, so this prints"
mkdir newdir 2>/dev/null && echo "won't print" || echo "second mkdir failed (dir exists)"

echo "=== || runs the second only on failure ==="
ls /definitely/not/here 2>/dev/null || echo "ls failed, handled gracefully"

echo "=== if/then/else idiom ==="
[ -d newdir ] && echo "newdir exists" || echo "newdir missing"

echo "=== grouping: { } in current shell ==="
{ echo "line A"; echo "line B"; } > grouped.txt
cat grouped.txt

echo "=== grouping: ( ) in a subshell — cd doesn't leak ==="
(cd /tmp && echo "inside subshell, pwd=$(pwd)")
echo "back outside, pwd=$(pwd)"

cd / && rm -rf "$base"

