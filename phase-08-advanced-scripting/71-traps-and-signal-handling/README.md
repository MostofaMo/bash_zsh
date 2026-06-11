# 71 — Traps and Signal Handling

## What it is
**`trap`** lets a script react to **signals** (like Ctrl+C) and to its own exit.
You register a command to run when a signal arrives — for cleanup, graceful
shutdown, or ignoring interruptions.

## Why it matters
Scripts that create temp files, lock files, or background jobs must clean up even
if interrupted. A `trap ... EXIT` guarantees cleanup no matter how the script ends.

## Key concepts (in plain language)
- **`trap 'commands' SIGNAL`** — run `commands` when SIGNAL is received.
- Common signals: **INT** (Ctrl+C), **TERM** (kill), **HUP** (terminal closed),
  **EXIT** (pseudo-signal: runs when the script exits, for any reason).
- **`trap '' SIGNAL`** ignores a signal; **`trap - SIGNAL`** resets to default.
- The classic pattern: create a temp dir, `trap 'rm -rf "$tmp"' EXIT`.
- Keep trap handlers short and safe.

## Examples
```bash
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT          # always clean up
trap 'echo "interrupted!"; exit 130' INT
trap 'echo "got HUP"' HUP
```

## Bash vs Zsh Differences
- **`trap` with named signals (INT, TERM, EXIT, …)** — works in both.
- Zsh also offers **special trap functions**: define `TRAPINT() { ... }`,
  `TRAPEXIT() { ... }`, etc., as an alternative to `trap '...' INT`. Bash has no
  such function-name convention (it uses only `trap`). The `trap` command itself
  is portable across both.

