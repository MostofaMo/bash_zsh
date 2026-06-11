# 97 — Zsh History Features

## What it is
How Zsh records, shares, and searches your command **history** — with shared sessions,
timestamps, deduplication, and a fast incremental/substring search.

## Why it matters
History is your most-used "database." Good settings mean every terminal shares the
same history, duplicates don't pile up, and you can recall a command from weeks ago in
two keystrokes.

## Key concepts (in plain language)
- **Vars**: `HISTFILE=~/.zsh_history`, `HISTSIZE` (in memory), `SAVEHIST` (on disk).
- **Options**: `share_history` (live share across terminals), `hist_ignore_dups`,
  `hist_ignore_all_dups`, `hist_ignore_space` (leading space hides a cmd),
  `extended_history` (timestamps), `inc_append_history`.
- **Search**: `Ctrl-R` incremental; or **history-substring-search** plugin for
  up/down filtering by what you've typed.
- **`fc`** — edit/re-run history; **`!!`**, **`!$`**, **`!^`** — history expansion.

## Examples
```zsh
HISTFILE=~/.zsh_history
HISTSIZE=50000
SAVEHIST=50000
setopt share_history hist_ignore_all_dups hist_ignore_space extended_history
history          # recent commands (zsh: 'history' shows recent; 'history 1' = all)
history 1 | tail # oldest-to-newest
```

## Bash vs Zsh Differences
**Different knobs, same idea.** Bash uses `HISTCONTROL=ignoredups:erasedups`,
`HISTFILESIZE`, `shopt -s histappend`, and `PROMPT_COMMAND='history -a'` to share
history. Zsh uses `setopt share_history` (cleaner) and `SAVEHIST`. Also: in Bash
`history` lists everything; in Zsh `history` lists only recent — use `history 1` for
all.

