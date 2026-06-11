# 11 — Deleting Files and Directories

## What it is
Removing files and folders with `rm` and `rmdir`. Important: there is **no
recycle bin** on the command line. When you delete, it's gone. So this topic is
as much about *safety* as about syntax.

## Why it matters
`rm` is the command most likely to ruin your day if misused. Learning the safe
habits now (quoting, `-i`, never blindly `rm -rf`) protects your files forever.

## Key concepts (in plain language)
- **`rm file`** — delete a file.
- **`rm -r folder`** — delete a folder and everything in it (recursive).
- **`rm -f`** — force: no prompts, ignore missing files. Powerful and dangerous.
- **`rmdir folder`** — remove an *empty* folder (safe; fails if not empty).
- **`rm -i`** — ask before each delete (good for beginners).
- **Golden rules:** always `cd` and `ls` first; never run `rm -rf /` or
  `rm -rf $VAR/` when `$VAR` might be empty; quote everything.

## Examples
```bash
rm old.txt                 # delete one file
rm -i important.txt        # ask first
rm -r build/               # delete a folder tree
rmdir emptydir             # only if truly empty
rm *.tmp                   # delete by pattern (look before you leap!)
```

## Bash vs Zsh Differences
- **`rm`/`rmdir` are external** → identical behavior in both shells.
- **Glob safety differs:** if a pattern matches nothing, **Bash** passes the
  literal pattern to `rm` (which then errors "No such file"), while **Zsh**
  aborts the command with "no matches found" *before* `rm` runs. Zsh's behavior
  is arguably safer. You can make Bash behave like Zsh with `shopt -s failglob`.
- **Recommended safety net (both):** alias `rm` to `rm -i` in your config, or
  use a `trash` utility instead of `rm`.

