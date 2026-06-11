#!/usr/bin/env bash
# 13 — History and Clear (Bash)
# NOTE: command history is an INTERACTIVE feature. In a non-interactive script
# the history list is usually empty, so this file mostly EXPLAINS the commands.

echo "=== Where Bash stores history ==="
echo "File: ${HISTFILE:-~/.bash_history}"
echo "Max in-memory entries (HISTSIZE): ${HISTSIZE:-unset in scripts}"

echo
echo "=== Try these INTERACTIVELY (not in a script) ==="
cat <<'TIPS'
  history            # numbered list of past commands
  history 5          # last 5
  !!                 # rerun the previous command
  sudo !!            # rerun previous command as root
  !42                # rerun command number 42
  !grep              # rerun last command starting with grep
  Ctrl+R             # interactive reverse search (type a few letters)
  Ctrl+L  or  clear  # clear the screen
TIPS

echo
echo "=== Useful Bash history settings for ~/.bashrc ==="
cat <<'CFG'
  HISTSIZE=10000
  HISTFILESIZE=20000
  HISTCONTROL=ignoredups:erasedups   # drop duplicate entries
  HISTTIMEFORMAT='%F %T '            # add timestamps to `history`
  shopt -s histappend                # append rather than overwrite on exit
CFG

