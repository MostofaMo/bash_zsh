#!/usr/bin/env bash
# 99 — Hooks & Widgets (Bash view) — Bash's closest analogues, runnable.
set -uo pipefail

echo "Bash analogues to Zsh hooks:"
echo "  precmd   ~ PROMPT_COMMAND (runs before each prompt)"
echo "  preexec  ~ trap '...' DEBUG (runs before each command)"
echo "  chpwd    ~ (none built in; people override 'cd' with a function)"
echo
echo "=== demo: a DEBUG trap firing before commands (in a subshell) ==="
(
  trap 'echo "[debug] about to run: $BASH_COMMAND"' DEBUG
  x=1
  echo "real command output"
)
echo
echo "Bash keybindings use readline: bind -x '\"\\C-g\":some_function'"
echo "Zsh's richer ZLE widget system is shown in examples.zsh."

