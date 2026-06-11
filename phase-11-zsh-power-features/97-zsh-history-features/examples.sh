#!/usr/bin/env bash
# 97 — History (Bash) — explains Bash settings; uses a temp HISTFILE (no real history touched).
set -uo pipefail
base="$(mktemp -d)"; cd "$base"

echo "Bash history settings you'd put in ~/.bashrc:"
cat <<'CFG'
  HISTSIZE=50000
  HISTFILESIZE=100000
  HISTCONTROL=ignoredups:erasedups   # drop dup lines
  shopt -s histappend                # append, don't overwrite
  PROMPT_COMMAND='history -a'        # share across terminals
CFG
echo
echo "Demonstration with an isolated history file:"
export HISTFILE="$base/demo_history"
history -c                       # clear in-memory history for this demo
history -s "echo hello"          # push a fake entry
history -s "ls -la"
history -w                       # write to our temp HISTFILE
echo "wrote $(wc -l < "$HISTFILE") entries to a throwaway file:"
cat "$HISTFILE"

cd / && rm -rf "$base"

