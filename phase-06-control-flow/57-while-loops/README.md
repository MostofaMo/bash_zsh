# 57 — while Loops

## What it is
A **`while`** loop repeats *as long as* a condition stays true (exit status 0).
It's the loop for "keep going until something changes" — counters, reading input,
waiting for a condition.

## Why it matters
Reading a file line by line, polling until a service is up, processing a queue,
or counting are all natural `while` jobs.

## Key concepts (in plain language)
- Structure: `while CONDITION; do ...; done`.
- Condition is any command; loop runs while it succeeds.
- **Read a file:** `while IFS= read -r line; do ...; done < file` — the canonical
  way to process lines safely.
- **Infinite loop:** `while true; do ...; done` (use `break` to escape).
- Combine with counters and `break`/`continue` (topic 59).

## Examples
```bash
i=1
while (( i <= 5 )); do echo "$i"; (( i++ )); done

while IFS= read -r line; do echo ">> $line"; done < data.txt

while ! ping -c1 host &>/dev/null; do echo "waiting..."; sleep 1; done
```

## Bash vs Zsh Differences
- **`while` syntax and `read` loop** — identical in both.
- **Pipe-into-while scope (important):** `cmd | while read x; do count=...; done` —
  in **Bash** the loop runs in a subshell so `count` is lost afterward; in **Zsh**
  the last pipeline stage runs in the current shell, so `count` survives. To keep
  variables in Bash, feed via redirection `< <(cmd)` (process substitution) or
  `shopt -s lastpipe`. (Same root cause as topics 24/77.)

