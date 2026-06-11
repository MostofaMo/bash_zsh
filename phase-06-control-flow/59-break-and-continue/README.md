# 59 — break and continue

## What it is
Two statements that change loop flow:
- **`break`** — exit the loop immediately.
- **`continue`** — skip the rest of this iteration and go to the next one.

## Why it matters
They let loops react: stop when you've found what you need (`break`), or skip
items that don't qualify (`continue`) — cleaner than nested conditionals.

## Key concepts (in plain language)
- **`break`** leaves the innermost loop. **`break N`** leaves N levels of nested
  loops.
- **`continue`** jumps to the next iteration. **`continue N`** for outer loops.
- Use with an `if` to decide when: `if cond; then break; fi`.
- Common pattern: search a list and `break` on the first match.

## Examples
```bash
for f in *; do
  [[ -f $f ]] || continue          # skip non-files
  [[ $f == secret ]] && break      # stop if we hit 'secret'
  echo "processing $f"
done

for i in {1..100}; do (( i > 5 )) && break; echo "$i"; done
```

## Bash vs Zsh Differences
**Same in both** — `break`, `continue`, and their numeric `break N`/`continue N`
forms behave identically.

