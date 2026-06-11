# 13 — History and Clear

## What it is
Your shell remembers the commands you type. **History** lets you recall, search,
and re-run them. **`clear`** wipes the visible screen for a fresh start.

## Why it matters
You rarely type a command only once. History saves keystrokes, helps you recall
"what did I run yesterday?", and powers fast re-execution. A clean screen reduces
mistakes.

## Key concepts (in plain language)
- **`history`** — list past commands (numbered).
- **Up/Down arrows** — step through previous commands.
- **`Ctrl+R`** — reverse-search history as you type (the single best shortcut).
- **`!!`** — run the previous command again (great with `sudo !!`).
- **`!42`** — run command number 42 from history.
- **`!foo`** — run the most recent command starting with `foo`.
- **`clear`** (or `Ctrl+L`) — clear the screen.
- History is saved to a file between sessions: `~/.bash_history` / `~/.zsh_history`.

## Examples
```bash
history | tail -n 5      # last 5 commands
!!                       # repeat last command
sudo !!                  # repeat last command with sudo
!ls                      # repeat last command starting with "ls"
clear                    # fresh screen
```

## Bash vs Zsh Differences
| Feature | Bash | Zsh |
| --- | --- | --- |
| History file | `~/.bash_history` | `~/.zsh_history` |
| Shared across open tabs | off by default | `setopt SHARE_HISTORY` (common) |
| Inline event expansion (`!!`, `!42`) | yes | yes |
| Smart prefix search | Up arrow (basic) | `history-search` + Up is more flexible |
| Dedup / timestamps | via `HISTCONTROL`, `HISTTIMEFORMAT` | via `setopt HIST_*` options |

Zsh has many `HIST_*` options (`HIST_IGNORE_DUPS`, `HIST_REDUCE_BLANKS`,
`SHARE_HISTORY`) that make history much nicer than Bash's defaults. The `!!`,
`!n`, `!prefix` shortcuts work in both.

