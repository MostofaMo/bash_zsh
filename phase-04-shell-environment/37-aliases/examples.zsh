#!/usr/bin/env zsh
# 37 — Aliases (Zsh)

alias ll='ls -lah'
alias greet='echo "Hello from a Zsh alias!"'
greet

# DIFFERENCE 1: global aliases expand ANYWHERE on the command line.
alias -g NULL='2>/dev/null'
echo "global alias example: 'ls NULL' becomes 'ls 2>/dev/null'"
ls NULL | head -n 1

# DIFFERENCE 2: suffix aliases act on file extensions.
alias -s txt='cat'      # typing a .txt filename runs `cat` on it
print "suffix alias: typing 'notes.txt' would run 'cat notes.txt'"

echo "list global aliases:"; alias -g

