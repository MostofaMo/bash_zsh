# 54 — File Test Operators

## What it is
Special test operators that ask questions about files and directories: does it
exist? is it a file or a directory? is it readable, writable, executable, empty?
Used inside `[ ]`/`[[ ]]`.

## Why it matters
Before reading, writing, or running something, scripts must check it exists and
is the right kind. File tests make scripts robust instead of crashing.

## Key concepts (in plain language)
- **`-e path`** exists (any type).
- **`-f path`** is a regular file. **`-d path`** is a directory. **`-L`** symlink.
- **`-r/-w/-x path`** readable / writable / executable (by you).
- **`-s path`** exists and is non-empty.
- **`f1 -nt f2`** f1 newer than f2; **`-ot`** older.
- Combine with `!` (not), `&&`, `||`. Always quote the path: `[ -f "$file" ]`.

## Examples
```bash
[ -e "$p" ] && echo "exists"
[ -f "$p" ] && echo "regular file"
[ -d "$p" ] && echo "directory"
[ -x "$p" ] && echo "executable"
[ -s "$p" ] && echo "non-empty"
[ "$a" -nt "$b" ] && echo "$a is newer"
```

## Bash vs Zsh Differences
**Same in both** — file test operators are part of `test`/`[[ ]]` and behave
identically. (Zsh's glob qualifiers, topic 42/96, can *select* files by these
same properties for batch work, but the test operators themselves are unchanged.)

