# 68 — String Manipulation

## What it is
Transforming strings using the shell's built-in **parameter expansion** — no
external tools needed for length, substrings, replacing, trimming prefixes/
suffixes, and changing case.

## Why it matters
Building filenames, parsing paths, cleaning input, and formatting output are
constant. Doing it in-shell is faster and avoids spawning `sed`/`cut` for simple
jobs.

## Key concepts (in plain language)
- **Length:** `${#str}`.
- **Substring:** `${str:offset:length}` (0-based).
- **Remove prefix:** `${str#pattern}` (shortest), `${str##pattern}` (longest).
- **Remove suffix:** `${str%pattern}` (shortest), `${str%%pattern}` (longest).
- **Replace:** `${str/old/new}` (first), `${str//old/new}` (all).
- **Default/alt:** `${str:-default}`, `${str:+alt}` (topic 69 goes deeper).
- **Case:** Bash `${str^^}`/`${str,,}`; Zsh `${str:u}`/`${str:l}`.

## Examples
```bash
f="/path/to/file.tar.gz"
echo "${#f}"            # length
echo "${f##*/}"         # file.tar.gz  (basename)
echo "${f%/*}"          # /path/to     (dirname)
echo "${f%.gz}"         # strip .gz
echo "${f//\//_}"       # replace all / with _
name="report"; echo "${name:0:3}"   # rep
```

## Bash vs Zsh Differences
- **`${#}`, `${str:off:len}`, `#/##/%/%%`, `/` and `//` replace** — all the same.
- **Case conversion differs:** Bash `${s^^}` (upper) / `${s,,}` (lower) / `${s^}`
  (first char). Zsh uses `${s:u}` / `${s:l}` / `${(C)s}` (capitalize).
- Zsh adds extra expansion *flags* (`${(s::)...}` split, `${(j::)...}` join,
  `${(U)...}` upper) — powerful, Zsh-only sugar.

