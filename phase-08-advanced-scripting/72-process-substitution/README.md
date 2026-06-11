# 72 — Process Substitution

## What it is
**Process substitution** lets a command's output be used *as if it were a file*.
Written `<(command)` (reads from the command) or `>(command)` (writes to it). The
shell creates a temporary file-like path connected to the command.

## Why it matters
Some tools (`diff`, `comm`, `paste`) need *files*, not pipes. Process substitution
lets you feed them command output directly — and it solves the Bash "pipe into
while loses variables" problem.

## Key concepts (in plain language)
- **`<(cmd)`** — a readable handle to `cmd`'s output (use where a filename goes).
- **`>(cmd)`** — a writable handle that pipes into `cmd`.
- **`diff <(cmd1) <(cmd2)`** — compare two commands' outputs with no temp files.
- **`while read ...; done < <(cmd)`** — keep loop variables in the current shell
  (avoids the subshell of `cmd | while`).
- It's not a pipe; it's a temporary `/dev/fd/...` path the shell manages.

## Examples
```bash
diff <(ls dirA) <(ls dirB)            # compare directory listings
comm <(sort a.txt) <(sort b.txt)      # set operations
while read -r l; do echo "$l"; done < <(grep error log)   # var-safe loop
tee >(gzip > out.gz) < input.txt      # write to a compressor
```

## Bash vs Zsh Differences
- **`<(...)` and `>(...)`** — supported in both Bash and Zsh, same syntax.
- Zsh additionally has **`=(cmd)`**, which uses a *real temp file* instead of a
  named pipe (helpful for tools that seek or open the path multiple times). Bash
  lacks `=(...)`.
- Note: process substitution is **not** POSIX `sh` — needs Bash or Zsh.

