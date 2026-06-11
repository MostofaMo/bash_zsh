# 78 — source vs Execute

## What it is
Two ways to run a script with very different effects:
- **Execute** (`./script` or `bash script`) — runs in a **new** shell process.
- **Source** (`source script` or `. script`) — runs in your **current** shell,
  so its variables, functions, aliases, and `cd` affect *your* session.

## Why it matters
This explains why "`cd` inside a script doesn't change my directory" (you
executed it) and how config files like `~/.bashrc` apply (they're sourced). It
also governs how you load shared function libraries.

## Key concepts (in plain language)
- **Execute:** new process; the script's variable/dir changes are isolated and lost
  when it ends. Needs `+x` for `./script` (or run via `bash script`).
- **Source (`.`):** no new process; everything the script sets stays in your shell.
  Used for: config files, activating virtualenvs, loading function libraries.
- A sourced script's `exit` would close *your* shell — use `return` in sourced
  files instead.
- `$0` differs: it's the script name when executed; your shell's name when sourced.

## Examples
```bash
./setup.sh            # execute: changes don't affect your shell
source setup.sh       # source: variables/functions land in your shell
. ~/.bashrc           # apply config (sourcing)
source ./lib.sh       # load shared functions, then call them
```

## Bash vs Zsh Differences
- **`source` and `.`** — both work in both shells (`.` is POSIX; `source` is a
  common alias for it in Bash and Zsh).
- Behavior (current-shell execution, variable persistence) is identical. The only
  differences are which files each shell sources at startup (topic 36) and the
  `$0` value, not the source-vs-execute mechanism itself.

