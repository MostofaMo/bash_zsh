# 08 — Absolute vs Relative Paths

## What it is
A **path** is the address of a file or folder. There are two ways to write one:
- **Absolute path** — starts from the root `/` and gives the full address:
  `/home/moo/notes/todo.txt`. It always points to the same place, no matter
  where you are.
- **Relative path** — starts from *where you currently are*:
  `notes/todo.txt` or `../sibling/file`. It depends on your current directory.

## Why it matters
Mixing these up is the #1 source of "file not found" errors. Absolute paths are
unambiguous (great in scripts); relative paths are shorter (great when typing).

## Key concepts (in plain language)
- **Leading `/`** ⇒ absolute. No leading `/` ⇒ relative.
- **`.`** = current directory, **`..`** = parent directory.
- **`~`** = your home directory (an absolute shortcut).
- **`pwd`** shows your current directory, the anchor for relative paths.

## Examples
```bash
cd /etc                 # absolute
cat hostname            # relative → /etc/hostname
cat ./hostname          # same thing, explicit "here"
cat ../tmp/             # relative, going up then down
cat ~/notes.txt         # ~ expands to your home (absolute)
realpath ./hostname     # show the absolute form of a relative path
```

## Bash vs Zsh Differences
**Same in both.** Path resolution is handled by the operating system, so `/`,
`.`, `..`, and `~` work identically. (Zsh adds extra *tilde shortcuts* like
`~+`/`~-` for the directory stack, and named directories — a convenience, not a
change to how paths fundamentally work.)

