# 50 — Exit Status and Codes

## What it is
Every command returns an **exit status**: a number from 0–255 reported when it
finishes. **`0` means success**; any non-zero means some kind of failure. The
special variable **`$?`** holds the status of the last command.

## Why it matters
Exit status is how the shell knows if something worked. It drives `&&`/`||`,
`if`, loops, and error handling. Your own scripts should return meaningful codes
so callers can react.

## Key concepts (in plain language)
- **`$?`** — exit status of the most recent command (check it immediately).
- **`0` = success**, non-zero = failure. Convention: `1` general error,
  `2` misuse, `126` not executable, `127` command not found, `130` Ctrl+C.
- **`exit N`** — end a script with status `N`.
- **`return N`** — end a function with status `N`.
- `true` always succeeds (0); `false` always fails (1).
- Use it in conditionals: `if cmd; then ...` tests cmd's exit status directly.

## Examples
```bash
ls /etc >/dev/null; echo "status: $?"     # 0
ls /nope 2>/dev/null; echo "status: $?"   # non-zero
grep -q root /etc/passwd && echo "found"  # uses exit status
myscript.sh; [ $? -eq 0 ] && echo ok
exit 3                                      # end script with code 3
```

## Bash vs Zsh Differences
- **`$?`, `exit`, `return`, 0=success** — identical in both.
- **`pipefail`:** by default a pipeline's status is that of the *last* command in
  both. Both shells support `set -o pipefail` to make the pipeline fail if *any*
  stage fails — same behavior. (Bash also has the `PIPESTATUS` array; Zsh has
  `pipestatus` — same idea, different name.)

