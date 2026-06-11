# 22 — echo and printf

## What it is
Two ways to print text. **`echo`** is simple and prints its arguments with a
newline. **`printf`** is precise and formats text like C's printf — you control
exactly what's printed, including padding, numbers, and escape sequences.

## Why it matters
Output is how scripts communicate. `echo` is fine for quick messages; `printf`
is the reliable, portable choice for formatted output and anything tricky (no
surprises with `-n`, `-e`, or special characters).

## Key concepts (in plain language)
- **`echo text`** — print with a trailing newline.
- **`echo -n`** — no trailing newline. **`echo -e`** — interpret `\n`, `\t` (Bash).
- **`printf 'FORMAT' args`** — `%s` string, `%d` integer, `%f` float, `\n` newline.
- `printf` does **not** add a newline automatically — you add `\n`.
- `printf` reuses the format for extra args (handy for tables/loops).

## Examples
```bash
echo "Hello"
echo -n "no newline"; echo
printf '%s is %d years old\n' "Sam" 30
printf '%-10s %5d\n' "apples" 3       # left-pad name, right-pad number
printf '%.2f\n' 3.14159               # 3.14
printf '%s\n' one two three           # format reused: 3 lines
```

## Bash vs Zsh Differences
- **`printf`** — identical and the recommended portable choice in both.
- **`echo` differs!** In **Bash**, `echo -e` is needed to interpret `\n`/`\t`.
  In **Zsh**, `echo` interprets escapes by **default** (no `-e` needed), so
  `echo "a\tb"` shows a tab in Zsh but literal `\t` in Bash.
  ```bash
  echo "a\tb"        # Zsh: a<TAB>b   |  Bash: a\tb
  echo -e "a\tb"     # Bash: a<TAB>b
  ```
  **Rule of thumb:** use `printf` when you need escapes to behave the same way
  in both shells.

