# 99 — Zsh Hooks & Widgets

## What it is
Two ways to extend Zsh's behavior: **hooks** (functions Zsh calls automatically at
certain moments) and **ZLE widgets** (custom commands bound to keystrokes in the
line editor).

## Why it matters
Hooks power things like "update my prompt with the git branch before each command" or
"run a command when I `cd`." Widgets let you bind a keystroke to any action — the
mechanism behind history-substring-search and fzf integration.

## Key concepts (in plain language)
- **`add-zsh-hook <hook> func`** (after `autoload -Uz add-zsh-hook`):
  - **`precmd`** — runs before each prompt is drawn.
  - **`preexec`** — runs after you hit Enter, before the command runs.
  - **`chpwd`** — runs whenever the directory changes.
  - **`periodic`** — runs every `$PERIOD` seconds.
- **ZLE widget**: `my-widget() { ... }; zle -N my-widget; bindkey '^G' my-widget`
  binds Ctrl-G to your function.
- **Trap functions**: `TRAPINT() { ... }` handles SIGINT the Zsh way.

## Examples
```zsh
autoload -Uz add-zsh-hook
show_pwd() { print -P "now in %~"; }
add-zsh-hook chpwd show_pwd          # announce every cd

# A widget bound to Ctrl-G that inserts the date:
insert-date() { LBUFFER+="$(date +%F)"; }
zle -N insert-date
bindkey '^G' insert-date
```

## Bash vs Zsh Differences
**Mostly Zsh-specific.** Bash has `PROMPT_COMMAND` (≈ `precmd`) and a `DEBUG` trap
(≈ `preexec`), but **no `chpwd`/`periodic`** and **no ZLE widget system** — Bash uses
readline (`bind -x`) for keybindings, which is far less integrated. `add-zsh-hook`
and `zle` are unique to Zsh.

