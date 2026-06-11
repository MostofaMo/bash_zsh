# 39 — Quoting

## What it is
Quoting tells the shell how literally to treat your text — whether to expand
variables, split on spaces, or interpret special characters. There are three
forms: **single quotes**, **double quotes**, and the **backslash** escape.

## Why it matters
Most beginner bugs (filenames with spaces, `$` not expanding, globs going wild)
are quoting bugs. Master quoting and half of shell scripting's footguns vanish.

## Key concepts (in plain language)
- **Single quotes `'...'`** — totally literal. No expansion of anything. (Can't
  contain a single quote.)
- **Double quotes `"..."`** — expand `$variables`, `$(commands)`, and `` `...` ``,
  but keep spaces intact and disable globbing. **This is the everyday default.**
- **Backslash `\`** — escape exactly one following character (`\$`, `\ `, `\"`).
- **Golden rule:** *quote your variables* — `"$var"` — to avoid word-splitting and
  glob surprises.

## Examples
```bash
name="Sam Smith"
echo $name          # two words (BAD: word-split) → Sam Smith losing structure
echo "$name"        # one argument (GOOD)
echo '$name costs $5'   # literal: $name costs $5
echo "$name costs \$5"  # Sam Smith costs $5
touch "my file.txt"     # space-safe filename
```

## Bash vs Zsh Differences
- **Single/double quotes and backslash** — identical semantics.
- **Unquoted variables behave differently!** In **Bash**, an unquoted `$var`
  containing spaces is split into multiple words and globbed. In **Zsh**, a bare
  `$var` is **not** word-split (and globs only if it looks like a pattern). This
  makes some unquoted Bash bugs "not happen" in Zsh — but you should **quote in
  both** for portable, predictable scripts.

