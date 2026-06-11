# 93 — Zsh Themes & Prompts

## What it is
How Zsh builds the **prompt** — the text before your cursor. Zsh uses **`PROMPT`**
(aka `PS1`) with `%`-escapes, supports a **right-hand prompt** (`RPROMPT`), and has a
**`prompt`** theme system (`prompt -l`, `prompt name`).

## Why it matters
A good prompt shows you where you are, which git branch you're on, and whether the
last command failed — at a glance, without typing anything.

## Key concepts (in plain language)
- **`PROMPT`** uses `%`-escapes: `%n` user, `%m` host, `%~` cwd (with `~`), `%#`
  `#`/`%`, `%F{red}...%f` color, `%B...%b` bold.
- **`RPROMPT`** — text shown flush-right on the same line (e.g. time, exit status).
- **`%(?.ok.fail)`** — conditional: based on last exit status.
- **`setopt prompt_subst`** — allow `$(...)` and `${...}` to expand inside the prompt.
- **`autoload -Uz promptinit; promptinit; prompt -l`** — list built-in themes.

## Examples
```zsh
PROMPT='%F{green}%n@%m%f %F{blue}%~%f %# '
RPROMPT='%F{yellow}%*%f'                 # clock on the right
setopt prompt_subst
PROMPT='%~ $(git branch --show-current 2>/dev/null) %# '
```

## Bash vs Zsh Differences
**Different syntax.** Bash uses `\u \h \w` backslash escapes in `PS1` and has no
built-in `RPROMPT`. Zsh uses `%n %m %~` percent escapes, supports `RPROMPT`, color
via `%F{...}%f`, and conditionals via `%(?..)`. Both can use Starship to sidestep
the syntax entirely.

