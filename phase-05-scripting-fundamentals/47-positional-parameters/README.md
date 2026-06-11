# 47 — Positional Parameters

## What it is
When you run a script (or a function) with arguments, the shell stores them in
**positional parameters**: `$1`, `$2`, `$3`, … plus special variables describing
all of them. This is how scripts accept input from the command line.

## Why it matters
Almost every real script takes arguments — a filename, an option, a target. These
parameters are how you read them.

## Key concepts (in plain language)
- **`$1`, `$2`, …** — the first, second, … argument. `${10}` for 10+ (braces!).
- **`$0`** — the script's own name.
- **`$#`** — the number of arguments.
- **`$@`** — all arguments, each kept separate when quoted (`"$@"`). **Use this.**
- **`$*`** — all arguments as one string when quoted (`"$*"`).
- **`shift`** — drop `$1`, so `$2` becomes `$1` (loop through args).
- **`set -- a b c`** — set the positional parameters manually.

## Examples
```bash
echo "Script: $0, first arg: $1, count: $#"
for arg in "$@"; do echo "got: $arg"; done
shift; echo "after shift, first is: $1"
```

## Bash vs Zsh Differences
- **`$1`…`$9`, `$#`, `$@`, `$*`, `shift`, `$0`** — all the same.
- **`$0` in functions:** in Bash, `$0` inside a function is still the script name;
  in **Zsh**, `$0` inside a function is the *function's* name by default. Minor,
  but worth knowing.
- Zsh also lets you index `$@` like an array (`$argv[1]`, `$#argv`), an extra
  convenience Bash lacks.

