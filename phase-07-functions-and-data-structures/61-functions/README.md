# 61 — Functions

## What it is
A **function** is a named, reusable block of commands. Define it once, call it by
name as many times as you like — like making your own command.

## Why it matters
Functions remove repetition, give names to logic, and make scripts readable and
testable. They're the main tool for structuring anything beyond a few lines.

## Key concepts (in plain language)
- **Define (portable form):**
  ```bash
  greet() {
    echo "Hello, $1"
  }
  ```
  (The `function greet { ... }` keyword form also works in Bash/Zsh.)
- **Call:** just `greet Sam` — like a command. Arguments are `$1`, `$2`, … (topic 62).
- Functions must be **defined before** they're called.
- They return an **exit status** (topic 62), not a value; "output" is whatever
  they print.
- Keep them small and single-purpose.

## Examples
```bash
say_hi() { echo "Hi there!"; }
say_hi

add() { echo $(( $1 + $2 )); }
result=$(add 3 4)        # capture printed output
echo "sum: $result"
```

## Bash vs Zsh Differences
- **`name() { ... }`** — works in both, the recommended portable form.
- **`function name { ... }`** — also works in both (Bash and Zsh accept the
  `function` keyword). Mixing `function name() {}` is tolerated but non-portable
  to strict POSIX `sh`.
- Behavior of arguments, return, and recursion is the same; differences show up
  mainly in *local variables* (topic 63) and `$0` inside functions (topic 47).

