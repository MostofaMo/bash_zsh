#!/usr/bin/env zsh
# 98 — Aliases & Functions (Zsh) — including the Zsh-only alias types.

echo "=== normal alias ==="
alias ll='ls -lah'
alias ll

echo "=== global alias: expands ANYWHERE on the line ==="
alias -g NE='2>/dev/null'
# Use it: 'ls /no/such/dir NE' silences the error stream.
echo "defined: alias -g NE='2>/dev/null'  (try: ls /nope NE )"

echo "=== suffix alias: open files by extension ==="
alias -s txt=cat
echo "defined: alias -s txt=cat  -> typing 'notes.txt' runs 'cat notes.txt'"

echo "=== demo the suffix alias safely ==="
base="$(mktemp -d)"; print "hello from a .txt file" > "$base/demo.txt"
# Invoking the file name triggers the suffix alias:
"$base/demo.txt"
rm -rf "$base"

echo "=== a function ==="
mkcd() { mkdir -p "$1" && cd "$1"; }
b2="$(mktemp -d)"; ( mkcd "$b2/a/b" && echo "in: $PWD" ); rm -rf "$b2"

echo "=== list a single alias / inspect a word ==="
alias ll
whence -v ll

