# 15 — File Permissions

## What it is
Every file and folder has **permissions** controlling who may **read (r)**,
**write (w)**, and **execute (x)** it, for three classes: the **owner (u)**, the
**group (g)**, and **everyone else / others (o)**. `chmod` changes them.

## Why it matters
Permissions are the foundation of Unix security and the reason a script "won't
run" (missing `x`) or a file "can't be edited" (missing `w`). You'll set them
constantly, especially on scripts.

## Key concepts (in plain language)
- Read the 10-char string from `ls -l`: `-rwxr-xr--`
  - char 1 = type (`-` file, `d` dir, `l` link)
  - next 3 = owner, next 3 = group, last 3 = others.
- **Symbolic mode:** `chmod u+x file` (add execute for owner),
  `chmod go-w file` (remove write for group+others).
- **Numeric (octal) mode:** r=4, w=2, x=1, summed per class.
  - `chmod 755` = `rwxr-xr-x`, `chmod 644` = `rw-r--r--`, `chmod 600` = owner only.

## Examples
```bash
ls -l script.sh           # see current permissions
chmod +x script.sh        # make it executable (for all classes)
chmod u+x,go-w script.sh  # owner can exec; group/others can't write
chmod 644 notes.txt       # rw-r--r--
chmod 700 secret.sh       # rwx for owner only
```

## Bash vs Zsh Differences
**Same in both.** `chmod`, `ls -l`, and the rwx/octal model are operating-system
features, identical regardless of shell. (Zsh's `ls **/*(.)` etc. can *select*
files to chmod more cleverly, but `chmod` itself is unchanged.)

