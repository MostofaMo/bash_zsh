# 18 — umask (Default Permissions)

## What it is
When you create a file or directory, it gets default permissions. The **umask**
is a filter that *removes* permission bits from those defaults. It answers "what
permissions do brand-new files get?"

## Why it matters
It quietly controls the security of everything you create. A wrong umask can make
all your new files world-readable (or world-writable!). Understanding it lets you
harden a system or share files deliberately.

## Key concepts (in plain language)
- Base defaults: **files 666** (`rw-rw-rw-`), **directories 777** (`rwxrwxrwx`).
- The umask is **subtracted** (bitwise removed) from the base.
- Common umask `022` → files become `644`, dirs `755`.
- Stricter umask `077` → files `600`, dirs `700` (private to you).
- Files never get execute by default (that's why base is 666, not 777).

## Examples
```bash
umask                 # show current umask (e.g. 0022)
umask -S              # show it symbolically (u=rwx,g=rx,o=rx)
umask 077             # new files now private to you
touch t.txt; ls -l t.txt   # observe the resulting mode
umask 022             # back to a common default
```

## Bash vs Zsh Differences
**Same in both** — `umask` is a POSIX shell builtin with identical behavior. You
set it in `~/.bashrc` or `~/.zshrc` respectively; the value and math are the same.

