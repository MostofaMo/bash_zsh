# 06 — Navigation (Moving Around)

## What it is
Moving between folders ("directories") from the keyboard. The three commands you
will use constantly:
- **`pwd`** — print working directory (where am I?).
- **`ls`** — list what's here.
- **`cd`** — change directory (go somewhere).

## Why it matters
Almost everything you do happens *somewhere* in the filesystem. Navigating
fluently is the single most-used skill in the shell.

## Key concepts (in plain language)
- **`cd folder`** — go into `folder`.
- **`cd ..`** — go up one level (to the parent).
- **`cd ~` or just `cd`** — go to your home directory.
- **`cd -`** — go back to the previous directory you were in (a toggle).
- **`.`** means "here", **`..`** means "the parent".
- **`ls -a`** shows hidden files (names starting with `.`).

## Examples
```bash
pwd                 # where am I?
cd /etc             # go to /etc
ls                  # list it
cd ..               # up to /
cd ~                # home
cd -                # back to /etc
```

## Bash vs Zsh Differences
Mostly the same, with two nice Zsh extras:
- **`AUTO_CD` (Zsh):** typing just a directory name (no `cd`) changes into it.
  ```bash
  setopt auto_cd      # then:  Documents   ← same as `cd Documents`
  ```
  Bash has no built-in equivalent (you'd alias it).
- **Directory stack:** both support `pushd`/`popd`, but Zsh's `cd` integrates
  with the stack more smoothly and `cd -<TAB>` lists recent dirs.

