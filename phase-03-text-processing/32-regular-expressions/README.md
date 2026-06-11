# 32 — Regular Expressions

## What it is
A **regular expression (regex)** is a mini-language for describing text patterns:
"a digit", "starts with #", "an email-ish word". Tools like `grep`, `sed`, and
`awk` use regex to match and transform text.

## Why it matters
Regex turns vague goals ("lines that look like dates") into precise, reusable
patterns. It's the shared engine behind searching, validating, and editing text.

## Key concepts (in plain language)
- **Literals** match themselves: `cat` matches "cat".
- **`.`** any single char; **`*`** zero-or-more of the previous; **`+`** one-or-more
  (ERE); **`?`** optional.
- **Anchors:** `^` start of line, `$` end of line.
- **Classes:** `[abc]`, ranges `[0-9]`, negation `[^0-9]`, shorthands `\d \w \s`
  (in some tools), POSIX `[[:digit:]]`.
- **Groups & alternation:** `(foo|bar)`, repetition `{2,4}`.
- **BRE vs ERE:** basic regex needs `\(` `\+` `\{`; extended (`grep -E`, `sed -E`)
  uses bare `(` `+` `{`. Prefer ERE for sanity.

## Examples
```bash
grep -E '^[0-9]{4}-[0-9]{2}-[0-9]{2}' log      # ISO dates at line start
grep -E '\b[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\b' file   # emails
grep -E '(error|fail|warn)' app.log            # any of three words
sed -E 's/[0-9]+/N/g' file                     # mask numbers
grep -E '^#|^$' config                          # comment or blank lines
```

## Bash vs Zsh Differences
- The regex *engine* lives in the tools (grep/sed/awk), so patterns are the same
  regardless of shell.
- **Shell-native regex** differs slightly: **Bash** has `[[ $s =~ regex ]]` with
  `BASH_REMATCH` capture groups. **Zsh** also supports `[[ $s =~ regex ]]` and
  stores captures in `$MATCH` and the `$match` array (after `setopt`/by default).
  ```bash
  # Bash:
  [[ "$d" =~ ^([0-9]{4})-([0-9]{2}) ]] && echo "${BASH_REMATCH[1]}"
  # Zsh:
  [[ "$d" =~ '^([0-9]{4})-([0-9]{2})' ]] && echo "$match[1]"
  ```

