# 73 — getopts (Parsing Options)

## What it is
**`getopts`** is the built-in way to parse single-letter command-line options
(`-v`, `-o file`) in a script — like a real Unix command. It handles bundling
(`-vf`), options with arguments, and errors.

## Why it matters
Hand-rolling option parsing with `case` and `shift` is error-prone. `getopts`
gives you proper, conventional flag handling with little code.

## Key concepts (in plain language)
- **Spec string:** letters you accept; a `:` after a letter means it takes an
  argument. e.g. `"vo:f"` → `-v` (flag), `-o ARG`, `-f` (flag).
- **Loop:** `while getopts "vo:f" opt; do case "$opt" in ...; esac; done`.
- **`$OPTARG`** holds an option's argument; **`$OPTIND`** tracks position.
- **`shift $((OPTIND-1))`** after the loop drops the parsed options, leaving the
  positional args.
- A leading `:` in the spec (`":vo:f"`) enables *silent* error handling you
  manage yourself (via `?` and `:` cases).

## Examples
```bash
while getopts ":vo:" opt; do
  case "$opt" in
    v) verbose=1 ;;
    o) outfile="$OPTARG" ;;
    \?) echo "unknown: -$OPTARG" >&2; exit 1 ;;
    :) echo "-$OPTARG needs an argument" >&2; exit 1 ;;
  esac
done
shift $((OPTIND-1))
```

## Bash vs Zsh Differences
- **`getopts` is POSIX** and works the same in both shells (same spec syntax,
  `$OPTARG`, `$OPTIND`, `shift`).
- It handles only **short** options (`-v`), not long ones (`--verbose`). For long
  options both shells need manual parsing or the external `getopt(1)`. Zsh also
  ships **`zparseopts`** (a richer Zsh-only parser supporting long options); Bash
  has no built-in equivalent.

