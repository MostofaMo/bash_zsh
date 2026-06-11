# 48 — Arithmetic

## What it is
Doing math in the shell. The main tool is **`$(( ... ))`** (arithmetic expansion)
for integers, plus **`(( ... ))`** for arithmetic *evaluation* (great in `if`/loops).
For decimals you need an external tool like `bc` or `awk`.

## Why it matters
Counters, indexes, totals, percentages, and conditions ("if count > 10") all need
arithmetic. It's everywhere in loops and scripts.

## Key concepts (in plain language)
- **`$(( a + b ))`** — compute and substitute the integer result.
- Operators: `+ - * / %` (modulo), `**` (power), comparisons, `&& || !`.
- **`(( x++ ))`, `(( x += 5 ))`** — modify a variable in place.
- Inside `(( ))` you can drop the `$`: `(( total = a + b ))`.
- **Integers only.** For decimals: `echo "scale=2; 10/3" | bc` or `awk 'BEGIN{print 10/3}'`.
- `((expr))` returns success if the result is non-zero — handy in conditions.

## Examples
```bash
echo $(( 3 + 4 * 2 ))        # 11
n=5; (( n++ )); echo "$n"    # 6
(( 7 % 3 ))                  # 1 (and exits success since non-zero)
echo $(( 2 ** 10 ))          # 1024
echo "scale=3; 22/7" | bc    # 3.142
awk 'BEGIN { printf "%.2f\n", 10/3 }'   # 3.33
```

## Bash vs Zsh Differences
- **`$(( ))` and `(( ))`** — work in both, identical for integers.
- **Floating point!** **Zsh** supports floats natively in `$(( ))` (e.g.
  `echo $(( 10.0 / 3 ))` → 3.333…), while **Bash** is integer-only and would need
  `bc`/`awk`. This is a genuine, handy difference.
  ```bash
  echo $(( 10 / 3 ))      # Bash: 3   | Zsh: 3
  echo $(( 10.0 / 3 ))    # Bash: error/3 | Zsh: 3.3333333333333335
  ```

