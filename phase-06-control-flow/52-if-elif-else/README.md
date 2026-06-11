# 52 — if / elif / else

## What it is
The **`if`** statement runs commands based on a condition's exit status. Add
**`elif`** for more branches and **`else`** for a fallback. It's the fundamental
decision structure.

## Why it matters
Almost every non-trivial script makes decisions: file exists or not, argument
valid or not, value in range or not. `if` is how you express them.

## Key concepts (in plain language)
- Structure:
  ```bash
  if CONDITION; then
    ...
  elif OTHER; then
    ...
  else
    ...
  fi
  ```
- The CONDITION is *any command*; `if` checks its **exit status** (0 = run the
  `then` branch).
- Common conditions use `[[ ]]`/`[ ]` tests, but `if grep -q ...; then` works too.
- `then` can go on the next line or after `;`. Always close with `fi`.

## Examples
```bash
if [[ $age -ge 18 ]]; then
  echo "adult"
else
  echo "minor"
fi

if [[ -f config ]]; then echo "found"; elif [[ -d config ]]; then echo "dir"; else echo "missing"; fi

if grep -q ERROR log; then echo "errors present"; fi
```

## Bash vs Zsh Differences
**Same in both.** `if/elif/else/fi` syntax and semantics are identical. The only
variation is *inside* the condition (the test differences from topics 51/53), not
the `if` structure itself.

