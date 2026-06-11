#!/usr/bin/env zsh
# 26 — grep (Zsh) — grep is external, so identical to Bash.
set -euo pipefail
base="$(mktemp -d)"; cd "$base"
printf 'ERROR a\ninfo b\nERROR c\n# note\n' > app.log

grep ERROR app.log
echo "---"; grep -i info app.log
echo "---"; grep -v '^#' app.log
echo "---"; grep -c ERROR app.log

# Zsh flavor: select files with globbing, then grep them.
mkdir sub; echo "TODO here" > sub/x.txt
grep -rn TODO **/*.txt
cd / && rm -rf "$base"

