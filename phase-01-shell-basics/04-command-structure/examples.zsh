#!/usr/bin/env zsh
# 04 — Command Structure (Zsh)
# The command/option/argument structure is IDENTICAL to Bash. Only Zsh's
# interactive tab-completion of options is fancier; the typed syntax is the same.
set -euo pipefail

sandbox="$(mktemp -d)"
cd "$sandbox"
printf 'banana\napple\ncherry\n' > fruits.txt

echo "command only:";          ls
echo "command + option:";      ls -l
echo "command + argument:";    cat fruits.txt
echo "option + argument:";     sort -r fruits.txt
echo "long option:";           sort --reverse fruits.txt
echo "bundled options:";       ls -la

cd / && rm -rf "$sandbox"

