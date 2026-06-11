# 49 — Comments

## What it is
A **comment** is text the shell ignores. Everything after a `#` on a line (when
`#` starts a word) is a note for humans, not the computer.

## Why it matters
Comments explain *why* code does something, document usage, and disable lines
temporarily. Future-you (and teammates) will thank present-you.

## Key concepts (in plain language)
- **`# ...`** — comment to end of line.
- The shebang `#!...` is a special first-line comment the OS reads.
- There is **no built-in block comment**; common workarounds:
  - prefix each line with `#`,
  - a "heredoc to nowhere": `: <<'NOTE' ... NOTE` (a no-op `:` reading a heredoc).
- A `#` *inside* a word or quotes is literal: `echo "a#b"` prints `a#b`.
- Comment *why*, not the obvious *what*.

## Examples
```bash
# This whole line is a comment
echo "hi"          # trailing comment
echo "a#b"         # the # here is literal (inside quotes)
url="http://x#y"   # the # is part of the value (after =, in a word)

: <<'BLOCK'
This is a fake "block comment".
None of these lines run.
BLOCK
```

## Bash vs Zsh Differences
- **`#` comments and the `: <<'X'` trick** — identical in both.
- One subtlety: by default, **interactive Zsh** does *not* treat `#` as a comment
  unless `setopt interactive_comments` is on (it usually is in modern configs).
  In **scripts**, `#` comments work normally in both. Bash enables interactive
  comments by default.

