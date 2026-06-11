#!/usr/bin/env bash
# 49 — Comments (Bash)
# ^ everything on a # line is ignored by the shell.
set -uo pipefail

echo "code runs"          # this trailing note is ignored

# The next line is "commented out" so it does nothing:
# echo "you will NOT see this"

echo "=== a # inside quotes or a word is literal ==="
echo "color #42 is nice"           # printed verbatim
tag="v1.0#stable"; echo "$tag"      # # is part of the value

echo "=== block-comment trick: a heredoc fed to the no-op ':' ==="
: <<'NOTES'
Everything between the markers is ignored by the shell.
Great for a paragraph of explanation or temporarily disabling a chunk.
echo "this does NOT run"
NOTES
echo "and we continue after the block"

# GOOD comments explain WHY:
sleep 0 # placeholder: would back off here to avoid hammering the API

