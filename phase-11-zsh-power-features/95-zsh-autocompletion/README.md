# 95 — Zsh Autocompletion

## What it is
Zsh's powerful **programmable completion** system (`compsys`): press **Tab** to
complete commands, paths, options, and even argument *values* — with a navigable menu.

## Why it matters
Completion is one of Zsh's killer features: it's smarter than Bash's by default
(menu selection, descriptions, fuzzy/case-insensitive matching) with very little
configuration.

## Key concepts (in plain language)
- **Enable it**: `autoload -Uz compinit; compinit` in `~/.zshrc`.
- **Menu selection**: `zstyle ':completion:*' menu select` — arrow through matches.
- **Case-insensitive / fuzzy**: a matcher-list `zstyle`.
- **`compdef`** — attach a completion to a command/alias.
- **Tab twice** cycles the menu; descriptions show what each candidate is.

## Examples
```zsh
autoload -Uz compinit && compinit
zstyle ':completion:*' menu select
# Case-insensitive + partial-word matching:
zstyle ':completion:*' matcher-list 'm:{a-zA-Z}={A-Za-z}' 'r:|=*' 'l:|=* r:|=*'
# Then: type 'cd /u/lo/b<Tab>' -> completes /usr/local/bin
```

## Bash vs Zsh Differences
**Different systems.** Bash uses `bash-completion` + `complete`/`compgen`. Zsh uses
`compinit` + `compdef` + `zstyle`, which provides menu selection, candidate
descriptions, and richer matching out of the box. Completion scripts are *not*
interchangeable between the two.

