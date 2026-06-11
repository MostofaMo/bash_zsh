# 96 — Zsh Globbing Qualifiers

## What it is
Zsh's **extended globbing** and **glob qualifiers** — a mini query language inside
filename patterns. You can match recursively, filter by file type/size/age, and sort,
all without `find`.

## Why it matters
Many `find` invocations collapse into one glob. `*.log(.mtime-1)` means "regular .log
files modified in the last day" — concise and fast.

## Key concepts (in plain language)
- **`setopt extended_glob`** — turns on `^`, `~`, `#`, and qualifiers.
- **`**/`** — recursive descent (like `find`); needs no special option in Zsh.
- **Qualifiers** in trailing `(...)`: `.` plain files, `/` dirs, `*` executable,
  `@` symlinks, `L+10` >10 bytes, `mh-1` modified <1 hour ago, `om` order by mtime,
  `[1,5]` first five, `D` include dotfiles.
- **Negation/intersection**: `^pattern` (not), `a~b` (a but not b).
- If a glob matches nothing, Zsh errors by default (`NO_MATCH`); `setopt null_glob`
  makes it expand to nothing instead.

## Examples
```zsh
setopt extended_glob
ls -d *(/)                 # only directories
ls *.txt(.)                # only regular .txt files
ls **/*.log                # all .log files, recursively
ls -lS *(.OL[1,3])         # 3 largest regular files (O=desc, L=size)
print -l *(.mh-2)          # files modified in the last 2 hours
ls ^*.bak                  # everything except *.bak  (extended_glob)
```

## Bash vs Zsh Differences
**Major difference.** Bash needs `shopt -s globstar` for `**`, `extglob` for
`!(...)`/`@(...)`, and has **no** qualifier syntax — you reach for `find` instead.
Zsh's qualifiers `(...)` are unique and replace a lot of `find`/`stat` plumbing.

