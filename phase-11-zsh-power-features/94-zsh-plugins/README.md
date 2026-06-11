# 94 — Zsh Plugins

## What it is
Small Zsh scripts that add features: **syntax highlighting**, **autosuggestions**
(fish-style ghost text), smart `cd` (**z**/**autojump**), and hundreds of
command-specific completions/aliases (the Oh My Zsh `plugins=()` list).

## Why it matters
Plugins turn a bare shell into a productive one: you see typos in red before pressing
Enter, get history-based suggestions as you type, and jump to directories by name.

## Key concepts (in plain language)
- **zsh-syntax-highlighting** — colors valid/invalid commands as you type (load it
  *last*).
- **zsh-autosuggestions** — greys-out a suggestion from history; → accepts it.
- **z / zoxide / autojump** — `z proj` jumps to your most-used "proj" directory.
- **Loading**: clone the repo, then `source path/to/plugin.zsh` in `~/.zshrc`; or list
  it in Oh My Zsh's `plugins=(...)`; or let a plugin manager fetch it.
- **Order matters**: autosuggestions before highlighting; highlighting last.

## Examples
```zsh
# Manual install of two popular plugins:
git clone https://github.com/zsh-users/zsh-autosuggestions ~/.zsh/zsh-autosuggestions
git clone https://github.com/zsh-users/zsh-syntax-highlighting ~/.zsh/zsh-syntax-highlighting
# In ~/.zshrc (highlighting LAST):
source ~/.zsh/zsh-autosuggestions/zsh-autosuggestions.zsh
source ~/.zsh/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh
```

## Bash vs Zsh Differences
**Largely Zsh-specific.** Bash has `ble.sh` for highlighting/autosuggestions, but it's
far less common. The plugin *ecosystem* (zsh-users, Oh My Zsh) is a major reason
people switch to Zsh.

