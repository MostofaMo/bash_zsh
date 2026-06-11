#!/usr/bin/env zsh
# 54 — File Test Operators (Zsh) — identical operators.
set -uo pipefail
base="$(mktemp -d)"; cd "$base"
echo x > file.txt; mkdir dir; ln -s file.txt l

[[ -e file.txt ]] && echo "exists"
[[ -f file.txt ]] && echo "regular file"
[[ -d dir ]]      && echo "directory"
[[ -L l ]]        && echo "symlink"
[[ -s file.txt ]] && echo "non-empty"

# Zsh bonus: select files by these properties via glob qualifiers:
echo "directories here:"; ls -d *(/)
cd / && rm -rf "$base"

