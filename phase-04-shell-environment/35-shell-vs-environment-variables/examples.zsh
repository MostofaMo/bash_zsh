#!/usr/bin/env zsh
# 35 — Shell vs Environment Variables (Zsh)
set -uo pipefail

LOCAL="only here"
export SHARED="exported"

zsh -c 'echo "child LOCAL=[${LOCAL:-EMPTY}] SHARED=[$SHARED]"'

# Zsh: typeset -x is identical to export; typeset -g makes a global.
typeset -x LOCAL                # now exported
zsh -c 'echo "after typeset -x, child LOCAL=[$LOCAL]"'
env | grep '^SHARED='

