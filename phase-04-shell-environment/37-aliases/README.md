# 37 — Aliases

## What it is
An **alias** is a short nickname for a longer command. Type the nickname, the
shell expands it to the full command before running. Great for commands you type
constantly or with the same flags.

## Why it matters
Less typing, fewer mistakes, consistent flags. `ll` for `ls -lah`, `gs` for
`git status` — small conveniences that add up over thousands of commands a week.

## Key concepts (in plain language)
- **Define:** `alias name='command --flags'`.
- **List:** `alias` (all) or `alias name`.
- **Remove:** `unalias name`.
- **Bypass an alias** once: prefix with `\` (`\ls`) or use `command ls`.
- Aliases are *not* expanded inside scripts by default — they're an interactive
  convenience. For reusable logic in scripts, use **functions** (topic 61).
- Make them permanent by adding them to your rc file (topic 36).

## Examples
```bash
alias ll='ls -lah'
alias ..='cd ..'
alias grep='grep --color=auto'
alias gs='git status'
alias                       # list all aliases
unalias ll                  # remove one
\ls                         # run the real ls, ignoring the alias
```

## Bash vs Zsh Differences
- **Basic `alias`/`unalias`** — identical.
- **Zsh adds two special kinds:**
  - **Global aliases** (`alias -g`): expand *anywhere* on the line, not just at
    the start. e.g. `alias -g G='| grep'` lets you write `ls G txt`.
  - **Suffix aliases** (`alias -s`): act on filename extensions. e.g.
    `alias -s txt=less` makes typing `notes.txt` open it in `less`.
  Bash has neither.

