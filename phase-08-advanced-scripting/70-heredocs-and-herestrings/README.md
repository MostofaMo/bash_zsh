# 70 — Heredocs and Here-strings

## What it is
- A **heredoc** (`<<`) feeds a multi-line block of text to a command as its
  standard input, right inside your script.
- A **here-string** (`<<<`) feeds a single short string as input.

## Why it matters
Generating config files, SQL, emails, or multi-line messages; passing a string
to `grep`/`bc`/`read` without echo-pipes. Cleaner than many `echo` lines.

## Key concepts (in plain language)
- **Heredoc:** `cmd <<DELIM ... DELIM`. The text between the delimiters is input.
- **Quote the delimiter** (`<<'EOF'`) to keep text *literal* (no `$var`/`$(...)`
  expansion). Unquoted (`<<EOF`) expands variables.
- **`<<-DELIM`** strips leading **tabs** (only tabs) so you can indent the body.
- **Here-string:** `cmd <<< "text"` — one line of input. Great with `read`, `bc`,
  `grep`.

## Examples
```bash
cat <<EOF
Hello $USER, today is $(date +%F)
EOF

cat <<'EOF'
Literal: $USER is NOT expanded here
EOF

grep root <<< "$(cat /etc/passwd)"
bc <<< "3 * 4"
read -r a b <<< "hello world"
```

## Bash vs Zsh Differences
- **Heredocs (`<<`, `<<-`, quoted/unquoted) and here-strings (`<<<`)** — work in
  both, same syntax and rules.
- A tiny nuance: here-strings add a trailing newline in both; behavior matches.
  No meaningful day-to-day difference.

