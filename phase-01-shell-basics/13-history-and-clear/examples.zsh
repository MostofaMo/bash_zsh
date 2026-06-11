#!/usr/bin/env zsh
# 13 — History and Clear (Zsh)

echo "=== Where Zsh stores history ==="
echo "File: ${HISTFILE:-~/.zsh_history}"

echo
echo "=== Same event shortcuts as Bash work here ==="
cat <<'TIPS'
  history            # past commands (Zsh shows recent by default)
  !!  !42  !grep     # event designators, identical to Bash
  Ctrl+R             # reverse search
  Ctrl+L / clear     # clear screen
TIPS

echo
echo "=== Zsh's superior history options for ~/.zshrc ==="
cat <<'CFG'
  HISTSIZE=10000
  SAVEHIST=10000
  HISTFILE=~/.zsh_history
  setopt SHARE_HISTORY        # all open shells share one history live
  setopt HIST_IGNORE_DUPS     # don't record an entry that matches the last
  setopt HIST_IGNORE_ALL_DUPS # remove older duplicate of a re-run command
  setopt HIST_REDUCE_BLANKS   # tidy up whitespace
  setopt HIST_VERIFY          # expand !! but let you confirm before running
  setopt EXTENDED_HISTORY     # save timestamps
CFG

