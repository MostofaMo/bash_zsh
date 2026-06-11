# 42 — Extended Globbing (Bash extglob & Zsh power globs)

## What it is
Beyond `* ? [ ]`, both shells offer *extended* pattern matching — but they do it
differently. **Bash** has `extglob` patterns (opt-in). **Zsh** has the most
powerful globbing of any shell, on by default-ish, including recursive `**`,
negation, and *glob qualifiers*.

## Why it matters
Extended globs let you express "all files except backups", "any of these
extensions", or "files larger than 1 MB modified today" — often replacing `find`
or extra `grep`/`if` logic.

## Key concepts (in plain language)
**Bash (`shopt -s extglob`):**
- `?(pat)` 0 or 1, `*(pat)` 0+, `+(pat)` 1+, `@(pat)` exactly one, `!(pat)` *not*.
- e.g. `!(*.bak)` = everything except `.bak` files; `@(jpg|png)` = jpg or png.

**Zsh:**
- `**/` recursive match across directories (no `globstar` needed).
- `^pat` negation, `pat1~pat2` "pat1 but not pat2" (with `EXTENDED_GLOB`).
- **Glob qualifiers** in parentheses select by type/size/time:
  `*(.)` files, `*(/)` dirs, `*(@)` symlinks, `*(*)` executables,
  `*(.L+1M)`(>1MB), `*(.mh-1)` (modified <1h), `*(om[1,3])` newest 3.

## Examples
```bash
# Bash:
shopt -s extglob
ls !(*.bak)            # all but backups
rm -- !(keep.txt)      # delete everything except keep.txt
cp @(*.jpg|*.png) imgs/

# Zsh:
setopt extended_glob
ls **/*.txt            # recursive
ls *~*.bak             # all except .bak
ls *(.)                # regular files only
ls **/*(.Lm+1)         # files > 1 MB anywhere below
ls *(.om[1])           # the single newest file
```

## Bash vs Zsh Differences
This topic *is* the difference:
- **Bash** needs `shopt -s extglob`; syntax is `@()/!()/+()` etc., plus
  `shopt -s globstar` for `**`.
- **Zsh** has richer, more concise power globs and unique **glob qualifiers**
  (size/time/type selection) that Bash simply lacks. For complex selections,
  Zsh often replaces `find`.

