# 51 — Conditional Tests

## What it is
A **conditional test** evaluates something and yields success (true) or failure
(false) so the shell can decide what to do. The main tools: the `test` command
(`[ ... ]`) and the more modern `[[ ... ]]`.

## Why it matters
Every `if`, `while`, and `&&`/`||` decision rests on a test. Knowing the forms —
and the safer `[[ ]]` — prevents a whole class of scripting bugs.

## Key concepts (in plain language)
- **`[ expr ]`** is the same as **`test expr`** — POSIX, portable. Needs spaces:
  `[ "$x" = "y" ]`.
- **`[[ expr ]]`** — Bash/Zsh keyword: safer (no word-split/glob surprises),
  supports `&&`, `||`, `<`, `>`, pattern matching (`==` with globs), and `=~` regex.
- A test's *exit status* is what `if` reads (0 = true).
- **Quote your variables** inside `[ ]` to avoid errors with empty/spaced values.

## Examples
```bash
[ "$x" = "yes" ] && echo "matched"        # string equality (POSIX)
[[ $name == a* ]] && echo "starts with a" # pattern match ([[ ]] only)
[[ $n -gt 10 && $n -lt 20 ]]              # combined numeric
[ -f file.txt ] && echo "file exists"     # file test (topic 54)
test -z "$s" && echo "string is empty"
```

## Bash vs Zsh Differences
- **`[ ]`/`test` and `[[ ]]`** — both available in both shells with the same core
  behavior; `[[ ]]` is preferred in both.
- Tiny differences exist in exotic corners (e.g. how `[[ ]]` handles `=~` capture
  storage — `BASH_REMATCH` vs `$match`, topic 32), but for everyday tests they're
  the same. Use `[[ ]]` and quote variables for portability.

