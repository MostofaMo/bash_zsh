# 35 — Shell vs Environment Variables

## What it is
There are two kinds of variables:
- **Shell variables** live only inside the current shell. Child programs don't
  see them.
- **Environment variables** are shell variables that have been **exported**, so
  every program the shell launches inherits them.

Both look the same when you read them (`$NAME`); the difference is *who else can
see them*.

## Why it matters
A common bug: you set `API_KEY=...` then run a program that "can't find" it —
because you didn't `export` it. Knowing the boundary saves hours of confusion.

## Key concepts (in plain language)
- **`NAME=value`** — shell variable (local to this shell).
- **`export NAME`** or **`export NAME=value`** — promote it to the environment.
- **`set`** lists shell + function variables; **`env`/`printenv`** list only
  exported ones.
- Children inherit the environment, never the un-exported shell variables.
- Exporting is one-way per shell; children can't change the parent's variables.

## Examples
```bash
LOCAL=only-here              # shell variable
export SHARED=everyone       # environment variable
bash -c 'echo "$LOCAL / $SHARED"'   # child sees SHARED only
set | grep LOCAL             # appears in set
env | grep SHARED            # appears in env
```

## Bash vs Zsh Differences
- **The concept is identical**; `export`, `set`, `env` work the same.
- Zsh has **`typeset`/`declare`** with attributes (e.g. `typeset -x NAME` is the
  same as `export NAME`; `typeset -g` for global). Bash uses `declare`/`export`.
- Minor: `set` output formatting differs slightly between the shells, but the
  shell-vs-environment distinction is exactly the same.

