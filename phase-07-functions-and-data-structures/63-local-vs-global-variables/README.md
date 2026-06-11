# 63 — Local vs Global Variables

## What it is
By default, variables in the shell are **global** — a variable set inside a
function leaks out and can clobber others. **`local`** confines a variable to the
function where it's declared.

## Why it matters
Without `local`, functions accidentally overwrite each other's variables (and the
caller's), causing maddening bugs. `local` makes functions safe and reusable.

## Key concepts (in plain language)
- **Global by default:** `x=5` inside a function changes the global `x`.
- **`local x`** (Bash/Zsh) — a fresh `x` that vanishes when the function returns.
- Always `local` your loop counters and temporaries in functions.
- Globals are fine for genuinely shared config; just be intentional.
- Functions *can read* outer variables (dynamic scope) but should declare what
  they modify.

## Examples
```bash
counter=0
bump() { local counter=100; counter=$((counter+1)); echo "inside: $counter"; }
bump            # inside: 101
echo "$counter" # 0  (global untouched)

# Without local — the leak:
leak() { tmp="oops"; }
leak; echo "$tmp"   # prints 'oops' — tmp leaked to global scope
```

## Bash vs Zsh Differences
- **`local`** works in both shells to scope a variable to a function.
- Zsh also has **`typeset`** (and `local` is essentially `typeset` inside a
  function). Bash uses `local`/`declare`. Functionally equivalent for scoping.
- Both use **dynamic scope**: a called function can see the caller's locals. This
  is the same in both (and differs from languages with lexical scope).

