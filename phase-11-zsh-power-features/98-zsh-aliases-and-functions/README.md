# 98 — Zsh Aliases & Functions

## What it is
Shortcuts you define yourself. Zsh has ordinary aliases (like Bash) **plus** two
extra kinds — **global aliases** (expand anywhere on the line) and **suffix aliases**
(open files by extension) — and the usual user **functions**.

## Why it matters
Aliases and functions are where you encode your personal workflow. Zsh's extra alias
types let you do things Bash simply can't, like `cat file.json J` where `J` expands to
`| jq .`.

## Key concepts (in plain language)
- **Normal alias**: `alias ll='ls -lah'` — same as Bash.
- **Global alias** (`alias -g`): `alias -g G='| grep'` → `ps aux G ssh`.
- **Suffix alias** (`alias -s`): `alias -s md=glow` → typing `README.md` opens it in
  `glow`.
- **Functions**: `name() { ... }` or `function name { ... }`; args are `$1 $@`, locals
  via `local`.
- **`alias`** with no args lists all; `unalias name` removes one; `which name` /
  `type name` shows what a word resolves to.

## Examples
```zsh
alias ll='ls -lah'
alias -g L='| less'           # ps aux L
alias -s log='tail -f'        # access.log  -> tail -f access.log
mkcd() { mkdir -p "$1" && cd "$1"; }   # make a dir and enter it
```

## Bash vs Zsh Differences
**Functions are the same**; **aliases differ**. Bash has only normal aliases. Zsh
adds **global** (`alias -g`) and **suffix** (`alias -s`) aliases, which have no Bash
equivalent. Both share `alias`, `unalias`, and `name() { ... }` function syntax.

