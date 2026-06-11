#!/usr/bin/env zsh
# 49 — Comments (Zsh) — same as Bash inside scripts.
set -uo pipefail

echo "runs"        # trailing comment ignored
# echo "disabled"

: <<'NOTE'
Heredoc-to-nowhere block comment works identically in Zsh.
NOTE
echo "after block"

# Note: interactive Zsh needs `setopt interactive_comments` for # at the prompt;
# in scripts (like this one) comments always work.

