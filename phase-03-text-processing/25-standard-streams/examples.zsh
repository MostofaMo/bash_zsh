#!/usr/bin/env zsh
# 25 — Standard Streams (Zsh) — identical 0/1/2 model as Bash.
set -euo pipefail
base="$(mktemp -d)"; cd "$base"
demo() { echo "RESULT on stdout"; echo "DIAGNOSTIC on stderr" >&2; }

demo
demo 1> out.txt 2> err.txt
echo "out.txt: $(cat out.txt)"
echo "err.txt: $(cat err.txt)"
echo "writing my own error:"; echo "boom" >&2
cd / && rm -rf "$base"

