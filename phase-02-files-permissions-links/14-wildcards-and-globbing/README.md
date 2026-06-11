# 14 — Wildcards and Globbing

## What it is
**Globbing** is the shell's built-in pattern matching for filenames. Instead of
typing every name, you use *wildcards* and the shell expands them to the matching
files *before* the command runs.

## Why it matters
"Operate on all the `.txt` files" or "every file starting with `report`" becomes
a single short pattern. It's everywhere: `cp`, `rm`, `ls`, loops.

## Key concepts (in plain language)
- **`*`** — matches any number of characters (including none): `*.txt`.
- **`?`** — matches exactly one character: `file?.txt`.
- **`[abc]`** — matches one of the listed characters: `file[12].txt`.
- **`[a-z]`** — a range. **`[!a-z]`** / `[^a-z]` — *not* in the range.
- The shell expands globs; the command never sees the `*`.
- A glob that matches nothing behaves differently per shell (see below).

## Examples
```bash
ls *.txt              # all .txt files
ls report?.csv        # report1.csv, reportA.csv ...
ls img[0-9].png       # img0.png .. img9.png
ls [A-Z]*             # files starting with a capital letter
ls *.{jpg,png}        # brace + glob: jpg and png
```

## Bash vs Zsh Differences
- **`* ? [ ]`** — identical in both.
- **No-match behavior:** Bash leaves the pattern literal (`ls *.xyz` → tries to
  list a file named `*.xyz`); Zsh aborts with "no matches found". Toggle with
  `shopt -s nullglob/failglob` (Bash) or `setopt NULL_GLOB` (Zsh).
- **Power:** Zsh globbing is far richer — recursive `**/`, *glob qualifiers*
  like `*(.)` (regular files only), `*(/)` (dirs), `*(.om[1])` (newest file).
  Bash needs `shopt -s globstar` just to get `**`. (Deep dive in topics 42 & 96.)

