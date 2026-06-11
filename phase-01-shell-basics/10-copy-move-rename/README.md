# 10 — Copy, Move, and Rename

## What it is
- **`cp`** — copy a file or folder (original stays).
- **`mv`** — move a file or folder (original goes away).
- **Rename** = `mv` to a new name in the same folder. There is no separate
  "rename" command; moving *is* renaming.

## Why it matters
Organizing files, making backups before edits, and restructuring projects all
rely on these three. They're powerful — and `mv`/`cp` can silently overwrite, so
a couple of safety flags matter.

## Key concepts (in plain language)
- **`cp src dst`** — copy a file. **`cp -r src dst`** — copy a folder (recursive).
- **`mv src dst`** — move/rename.
- **`-i`** — interactive: ask before overwriting (safety).
- **`-v`** — verbose: print what happened.
- **`-n`** — no-clobber: never overwrite.
- Moving *into a folder* keeps the name; moving *to a new name* renames.

## Examples
```bash
cp file.txt backup.txt          # copy
cp -r project/ project-copy/     # copy a whole folder
mv draft.txt final.txt           # rename
mv report.txt ~/Documents/       # move into a folder
cp -iv a.txt b.txt               # safe + chatty copy
```

## Bash vs Zsh Differences
- **`cp` and `mv` are external programs** → identical in both shells.
- **Zsh adds `zmv`**, a powerful built-in mass-rename tool (load with
  `autoload -U zmv`). Bash has no equivalent; people use `mv` in a loop or the
  `rename` utility.
  ```bash
  # Zsh only — rename all .txt to .md:
  autoload -U zmv
  zmv '(*).txt' '$1.md'
  # Bash equivalent:
  for f in *.txt; do mv -- "$f" "${f%.txt}.md"; done
  ```

