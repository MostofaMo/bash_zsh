# 110 — Building a CLI Tool

## What it is
The capstone: assembling everything into a polished **command-line tool** — argument
parsing, subcommands, `--help`, good errors, and a clean exit-code contract — the way
`git`, `docker`, and `kubectl` are structured.

## Why it matters
A real CLI is discoverable (`--help`), composable (reads stdin, writes stdout, sets
exit codes), and predictable. These conventions make your tool feel professional and
scriptable by others.

## Key concepts (in plain language)
- **Usage/help**: a `usage()` function; respond to `-h`/`--help`; print usage on bad
  input.
- **Option parsing**: a `while`/`case` loop, or `getopts` for short flags (`-v -o
  file`). Zsh adds `zparseopts`.
- **Subcommands**: dispatch on `$1` (`tool add ...`, `tool list ...`).
- **Streams & exit codes**: messages to stderr, data to stdout, `exit 0` on success
  and distinct non-zero codes on failure.
- **`--version`**, sensible defaults, and `--` to end option parsing.
- **Distribution**: a single executable file on `$PATH`, made executable.

## Examples
```bash
mytool --help
mytool add "buy milk"
mytool list
echo "data" | mytool process -
```

## Bash vs Zsh Differences
**Functions, `case`, and `getopts` work in both.** Zsh offers **`zparseopts`** (richer
built-in option parsing) and 1-indexed `$argv`/arrays. For a portable tool, `getopts`
or a manual `while/case` loop is the common choice; reach for `zparseopts` only in
Zsh-only tools.

