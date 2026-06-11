# 53 — String and Numeric Comparisons

## What it is
Comparing values in tests. Crucially, **strings and numbers use different
operators**. Mixing them up is one of the most common beginner bugs.

## Why it matters
`[ "10" > "9" ]` is *false* as a string comparison (alphabetical!) but *true*
numerically. Knowing which operator to use keeps your logic correct.

## Key concepts (in plain language)
**Numeric** (inside `[ ]`/`test`): `-eq -ne -lt -le -gt -ge`.
**String** (inside `[ ]`): `=` (or `==` in `[[ ]]`), `!=`, `<`, `>` (lexical),
`-z` (empty), `-n` (non-empty).
- In **`[[ ]]`** you can also use `==`/`!=` with glob patterns and `<`/`>` for
  lexical order (no escaping needed).
- For arithmetic comparisons, **`(( ))`** uses familiar `==, !=, <, >, <=, >=`.
- Always quote string operands; numbers don't strictly need quotes but it's tidy.

## Examples
```bash
[ "$a" -eq "$b" ]          # numeric equal
[ "$a" -lt "$b" ]          # numeric less-than
[ "$s" = "hello" ]         # string equal
[[ $s == h* ]]             # string glob match
[[ $a < $b ]]              # string less-than (lexical)
(( a > b ))                # arithmetic greater-than
```

## Bash vs Zsh Differences
- **All numeric (`-eq`…) and string (`=`, `!=`, `-z`, `-n`) operators** — the same.
- **`==` in `[[ ]]`** works in both. Inside `[ ]` (POSIX), use `=` for strings;
  `==` is a bashism that Zsh also accepts but POSIX `sh` doesn't.
- `(( ))` arithmetic comparisons — identical. No meaningful day-to-day difference.

