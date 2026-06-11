# 17 — Special Permissions (setuid, setgid, sticky)

## What it is
Beyond rwx there are three **special permission bits**:
- **setuid (`u+s`)** — a program runs with the *owner's* identity, not yours.
- **setgid (`g+s`)** — runs with the *group's* identity; on a *directory*, new
  files inside inherit that group.
- **sticky bit (`+t`)** — on a shared directory, only a file's owner can delete
  it (this is why `/tmp` is safe for everyone to use).

## Why it matters
They explain how `passwd` lets you change a root-owned file, why shared project
folders keep a consistent group, and why nobody can delete your files in `/tmp`.
Setuid is also a classic security-audit target.

## Key concepts (in plain language)
- In `ls -l`, an `s` appears where `x` would be: `-rwsr-xr-x` (setuid),
  `drwxrwsr-x` (setgid dir), `drwxrwxrwt` (sticky, the trailing `t`).
- Numeric: prepend a 4th octal digit — **4**=setuid, **2**=setgid, **1**=sticky.
  - `chmod 4755 f` (setuid), `chmod 2775 d` (setgid dir), `chmod 1777 d` (sticky).

## Examples
```bash
ls -l /usr/bin/passwd        # -rwsr-xr-x  (setuid root)
ls -ld /tmp                  # drwxrwxrwt  (sticky)
chmod g+s shared/            # new files inherit the group
chmod +t shared/             # sticky: users delete only their own files
chmod 2775 shared/           # numeric setgid dir
```

## Bash vs Zsh Differences
**Same in both** — these are filesystem/kernel features set with `chmod`,
independent of the shell.

