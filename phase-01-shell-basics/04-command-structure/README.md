# 04 — Command Structure

## What it is
Every shell command has the same shape:
```
command   [options]   [arguments]
```
- **command** — the program to run (`ls`).
- **options** (a.k.a. *flags*) — tweak behavior, usually start with `-` or `--`
  (`-l`, `--all`).
- **arguments** — what the command acts on (`/home`, `file.txt`).

Example: `ls -l /home` → run `ls`, with option `-l` (long format), on `/home`.

## Why it matters
Once you see this pattern, *every* command becomes readable, even unfamiliar
ones. You stop memorizing and start recognizing.

## Key concepts (in plain language)
- **Short options:** single dash + single letter, e.g. `-l`. Combinable: `-la`
  means `-l -a`.
- **Long options:** double dash + word, e.g. `--all`, often clearer.
- **Option with a value:** e.g. `--color=auto` or `-o output.txt`.
- **`--`** on its own means "no more options after this" (useful for filenames
  that start with `-`).
- **Whitespace separates tokens;** quote arguments that contain spaces.

## Examples
```bash
ls                       # command only
ls -l                    # command + option
ls /etc                  # command + argument
ls -l -a /etc            # command + two options + argument
ls -la /etc              # same, options bundled
sort --reverse file.txt  # long option
```

## Bash vs Zsh Differences
**Same in both.** The `command options arguments` grammar is identical. The only
indirect difference: Zsh's tab-completion is smarter at suggesting options, and
Zsh can offer descriptions for flags — but the structure you type is the same.

