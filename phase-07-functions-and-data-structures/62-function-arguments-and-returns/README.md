# 62 — Function Arguments and Returns

## What it is
How functions receive input (positional parameters `$1`, `$2`, …) and report
results: an **exit status** via `return`, and **data** via printed output captured
with `$(...)`.

## Why it matters
This is the contract of every function. A common confusion — "why can't I get a
value back from `return`?" — disappears once you know `return` is for status,
output is for data.

## Key concepts (in plain language)
- **Arguments:** `$1`…`$9`, `${10}`+, `$#` count, `"$@"` all of them — exactly
  like a script's parameters (topic 47).
- **`return N`** — set the function's *exit status* (0–255). It does NOT return a
  string or number value.
- **Return data by printing** it and capturing with `result=$(func ...)`.
- **`local`** keeps variables inside the function (topic 63) — use it.
- Check a function's status with `if func; then` or `$?`.

## Examples
```bash
is_even() { (( $1 % 2 == 0 )); return; }   # status: 0 if even
is_even 4 && echo "even"

max() { (( $1 > $2 )) && echo "$1" || echo "$2"; }   # data via echo
biggest=$(max 7 3)

greet() { echo "Hi ${1:?name required}"; }   # required arg
```

## Bash vs Zsh Differences
- **Arguments, `return`, output-capture** — identical in both.
- **`local`:** Bash uses `local x`; Zsh supports `local x` too (and `typeset`).
  Both scope the variable to the function (topic 63).
- `$0` inside a function differs (script name in Bash, function name in Zsh) —
  see topic 47 — but argument handling itself is the same.

