# 19 — Hard and Symbolic Links

## What it is
A **link** is a second name for a file.
- A **hard link** is another *real* name for the same data on disk. All hard
  links are equal; the data exists as long as at least one name points to it.
- A **symbolic link (symlink)** is a tiny file that just *points to a path* —
  like a shortcut. If the target moves or is deleted, the symlink "dangles".

## Why it matters
Symlinks are everywhere: `/usr/bin/python → python3.12`, dotfile managers, "latest"
pointers (`current → release-2026-06`). Hard links power deduplicated backups.

## Key concepts (in plain language)
- **`ln target linkname`** — hard link.
- **`ln -s target linkname`** — symbolic link (the common one).
- Symlink can cross filesystems and link directories; a hard link cannot.
- `ls -l` shows symlinks as `link -> target`.
- Deleting the link never deletes the original data (for symlinks); for hard
  links the data survives until the last name is removed.

## Examples
```bash
ln -s /etc/hosts myhosts     # symlink to a file
ls -l myhosts                # myhosts -> /etc/hosts
readlink myhosts             # show where it points
ln original.txt hardcopy     # hard link (same inode)
ls -li original.txt hardcopy # same inode number = same data
```

## Bash vs Zsh Differences
**Same in both.** `ln`, `readlink`, and the link concepts are OS features. (Zsh's
glob qualifiers can *select* symlinks — `*(@)` — for batch operations, but `ln`
itself is unchanged.)

