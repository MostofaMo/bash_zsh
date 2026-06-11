# 58 — until Loops

## What it is
**`until`** is the mirror image of `while`: it repeats *until* a condition becomes
true — i.e. it loops *while the condition is false*. Handy when it reads more
naturally to describe the stopping condition.

## Why it matters
"Keep retrying until it succeeds" or "wait until the file appears" express the
goal directly with `until`, avoiding an awkward negation in a `while`.

## Key concepts (in plain language)
- Structure: `until CONDITION; do ...; done`.
- Runs the body **while the condition is false**; stops when it becomes true.
- `until cond` is equivalent to `while ! cond`.
- Often paired with `sleep` for polling, and a counter to cap retries.

## Examples
```bash
i=1
until (( i > 5 )); do echo "$i"; (( i++ )); done

until [ -f ready.flag ]; do echo "waiting..."; sleep 1; done

until ping -c1 host &>/dev/null; do sleep 2; done; echo "host up"
```

## Bash vs Zsh Differences
**Same in both** — `until` syntax and semantics are identical. (The same
pipe-subshell scope note as `while`/topic 57 applies if you pipe into an `until`
loop, but the loop construct itself doesn't differ.)

