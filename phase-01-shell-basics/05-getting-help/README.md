# 05 — Getting Help

## What it is
You will never memorize everything — and you don't need to. The shell ships with
built-in ways to look up what a command does and which options it takes:
`man`, `--help`, `help`, `tldr`, and `type`/`which`.

## Why it matters
Knowing *how to find out* beats memorizing. When you hit an unfamiliar command,
five seconds of `man` or `--help` usually answers your question.

## Key concepts (in plain language)
- **`man command`** — the full *manual page*. Press `q` to quit, `/word` to
  search, arrows/space to scroll.
- **`command --help`** — a quick usage summary printed right in the terminal.
- **`help name`** — for *shell built-ins* (like `cd`, `for`) that have no man page.
- **`type name`** — tells you whether a name is a builtin, alias, function, or
  external program.
- **`tldr command`** — community examples (needs installing), friendlier than man.
- **`apropos word`** — search man pages by keyword.

## Examples
```bash
man ls          # full manual for ls
ls --help       # quick option summary
type cd         # 'cd is a shell builtin'
apropos copy    # commands related to "copy"
```

## Bash vs Zsh Differences
- **`man`, `--help`, `apropos`, `type`** — same in both.
- **`help`** is a *Bash builtin* for documenting Bash builtins. **Zsh does not
  have `help`;** instead use `run-help` (often bound to `Alt+h`) or `man zshbuiltins`.
```bash
# Bash:
help cd
# Zsh:
run-help cd          # or:  man zshbuiltins
```

