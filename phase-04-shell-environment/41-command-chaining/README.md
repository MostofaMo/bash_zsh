# 41 — Command Chaining

## What it is
Running several commands together on one line, with operators that control
whether the next one runs based on success or failure:
`;`, `&&`, `||`, and grouping with `( )` / `{ }`.

## Why it matters
Chaining expresses logic compactly: "do A then B", "do B only if A succeeded",
"do B only if A failed". It's the backbone of robust one-liners and scripts.

## Key concepts (in plain language)
- **`a ; b`** — run `a`, then `b`, regardless of outcome.
- **`a && b`** — run `b` *only if* `a` succeeded (exit status 0).
- **`a || b`** — run `b` *only if* `a` failed (non-zero).
- **`a && b || c`** — common "if a then b else c" idiom (with a caveat).
- **`{ a; b; }`** — group in the current shell; **`( a; b )`** — group in a subshell.
- Exit status (topic 50) is what `&&`/`||` test: `0` = success.

## Examples
```bash
mkdir build && cd build           # cd only if mkdir worked
cmd || echo "it failed"           # report failure
ping -c1 host && echo up || echo down
make && make test && make install # stop at the first failure
{ echo a; echo b; } > out.txt     # group output to one file
(cd /tmp && ls)                   # subshell: dir change doesn't leak out
```

## Bash vs Zsh Differences
**Same in both.** `;`, `&&`, `||`, `( )`, `{ }`, and exit-status semantics are
POSIX and behave identically. (The subshell-scope note from topic 24/77 applies
equally, but the chaining operators themselves don't differ.)

