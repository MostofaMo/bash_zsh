# 92 — Oh My Zsh & Frameworks

## What it is
**Frameworks** that bundle Zsh configuration, plugins, and themes so you don't start
from a blank `.zshrc`. The most popular is **Oh My Zsh**; lighter alternatives include
**Prezto**, **zinit**, **zplug**, and the minimal **Starship** prompt (shell-agnostic).

## Why it matters
A framework gives you sensible defaults, an easy plugin system, and good-looking
prompts in minutes — instead of hand-wiring completion, history, and git status.

## Key concepts (in plain language)
- **Oh My Zsh**: installs to `~/.oh-my-zsh`; you set `ZSH_THEME` and a `plugins=(...)`
  array in `~/.zshrc`, then `source $ZSH/oh-my-zsh.sh`.
- **Plugin manager** (zinit, antidote, zplug): load plugins lazily/fast from GitHub.
- **Prezto**: a modular, faster-to-load alternative to Oh My Zsh.
- **Starship**: a single prompt binary that works in Zsh *and* Bash/fish.
- Frameworks are **opt-in** — plain Zsh works fine without any of them.

## Examples
```zsh
# Install Oh My Zsh (run once, interactively):
sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)"

# In ~/.zshrc after install:
ZSH_THEME="robbyrussell"
plugins=(git z sudo)
source "$ZSH/oh-my-zsh.sh"
```

## Bash vs Zsh Differences
**Zsh-specific.** Oh My Zsh, Prezto, and Zsh plugin managers are *Zsh-only*. Bash's
nearest equivalents are **bash-it** (framework) and **Starship** (the prompt, which
works in both). The framework concept exists in both worlds, but the tooling differs.

