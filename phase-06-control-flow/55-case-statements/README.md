# 55 — case Statements

## What it is
**`case`** matches a value against a series of patterns and runs the first block
that matches — a clean alternative to long `if/elif` chains, especially for
string/menu choices.

## Why it matters
Argument parsing, command dispatch ("start|stop|restart"), and file-type handling
read far more clearly as a `case` than a tangle of `if`s.

## Key concepts (in plain language)
- Structure:
  ```bash
  case "$value" in
    pattern1) commands ;;
    pat2|pat3) commands ;;     # multiple patterns with |
    *) default ;;              # catch-all
  esac
  ```
- Patterns are **globs**, not regex: `*` `?` `[...]`.
- Each branch ends with **`;;`**. The **`*)`** branch is the default.
- Matching stops at the first hit.

## Examples
```bash
case "$1" in
  start) echo "starting" ;;
  stop)  echo "stopping" ;;
  restart|reload) echo "restarting" ;;
  *) echo "usage: $0 {start|stop|restart}" ;;
esac

case "$file" in
  *.jpg|*.png) echo "image" ;;
  *.txt) echo "text" ;;
  *) echo "unknown" ;;
esac
```

## Bash vs Zsh Differences
- **Core `case ... esac`** — identical.
- **Fall-through:** Bash supports `;;&` (try next patterns too) and `;&` (fall
  into next block) since Bash 4. Zsh has `;|` and `;&` for similar behavior. The
  basic `;;` form is the same in both; only these advanced terminators differ.

