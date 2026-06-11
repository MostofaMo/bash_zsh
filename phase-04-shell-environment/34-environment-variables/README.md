# 34 — Environment Variables

## What it is
An **environment variable** is a named value that the shell — and the programs it
launches — can read. `PATH`, `HOME`, `USER`, and `LANG` are examples. They
configure how your system behaves.

## Why it matters
They control where commands are found (`PATH`), where your files live (`HOME`),
your language/locale, editor preference (`EDITOR`), and countless app settings.
Configuring them is how you customize your environment.

## Key concepts (in plain language)
- **Read one:** `echo "$HOME"`, `echo "$PATH"`.
- **List all:** `printenv` or `env`.
- **Set & export:** `export NAME=value` makes it visible to child programs.
- **For one command only:** `NAME=value somecommand`.
- **`PATH`** is a colon-separated list of folders searched for commands.
- Unexported variables are *shell* variables (topic 35) — not inherited by children.

## Examples
```bash
echo "$HOME"                 # your home directory
echo "$PATH"                 # where commands are looked up
printenv | head              # all environment variables
export EDITOR=nano           # set your default editor
export PATH="$HOME/bin:$PATH"  # add a folder to PATH (front)
LANG=C sort file             # set a var for just one command
```

## Bash vs Zsh Differences
- **Reading, `export`, `printenv`, `env`, `PATH`** — all the same.
- **Setting PATH:** Bash uses the plain string `PATH="$HOME/bin:$PATH"`. Zsh also
  supports that, *and* offers a tied array **`path`** (lowercase) you can edit
  like a list: `path=("$HOME/bin" $path)`. Both keep `$PATH` in sync.
  ```bash
  # Zsh extra:
  typeset -U path           # auto-remove duplicate PATH entries
  path=("$HOME/bin" $path)  # prepend, array-style
  ```
- **Persistence:** put exports in `~/.bashrc`/`~/.profile` vs `~/.zshrc`/`~/.zshenv`
  (topic 36).

