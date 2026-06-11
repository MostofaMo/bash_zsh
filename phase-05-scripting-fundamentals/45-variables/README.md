# 45 — Variables

## What it is
A **variable** stores a value under a name so you can reuse it. In the shell you
assign with `name=value` (no spaces around `=`) and read with `$name`.

## Why it matters
Variables make scripts readable and maintainable: set a path or option once, use
it everywhere, change it in one place.

## Key concepts (in plain language)
- **Assign:** `name=value` — **no spaces** around `=` (`name = value` is wrong).
- **Read:** `$name` or `${name}` (braces clarify boundaries: `${name}s`).
- **Quote when reading:** `"$name"` to be safe.
- **Empty/default:** `${name:-default}` uses a fallback if unset/empty.
- **Read-only:** `readonly name=...`. **Delete:** `unset name`.
- Names: letters, digits, underscore; can't start with a digit. Convention:
  UPPERCASE for environment/constants, lowercase for local script vars.

## Examples
```bash
greeting="Hello"
name="Sam"
echo "$greeting, $name!"
echo "${name}'s file"        # braces delimit the name
count=5
echo "next is $((count + 1))"
echo "${nickname:-no nickname set}"   # default value
```

## Bash vs Zsh Differences
- **Basic assignment and `$name`** — identical.
- **Default-value expansions** (`${x:-d}`, `${x:=d}`, `${x:?msg}`) — identical.
- **Bash 4+ case-modification** (`${x^^}` upper, `${x,,}` lower) differs from
  **Zsh** which uses `${x:u}` / `${x:l}`. (Covered in topic 68.)
- **Word-splitting on read:** Bash splits unquoted `$x`; Zsh does not (topic 39).

