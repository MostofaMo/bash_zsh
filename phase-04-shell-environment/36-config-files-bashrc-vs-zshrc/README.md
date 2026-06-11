# 36 — Config Files (.bashrc vs .zshrc)

## What it is
When a shell starts, it runs **startup files** that set up your environment:
aliases, prompt, PATH, options. Bash and Zsh read *different* files, and which
file runs depends on whether the shell is a **login** shell and/or an
**interactive** shell.

## Why it matters
"Why doesn't my alias work in this terminal?" / "Why is PATH wrong over SSH?" —
almost always a config-file question. Knowing which file runs when is essential
for a reliable setup.

## Key concepts (in plain language)
- **Interactive** = you type at it. **Login** = started at sign-in (or `ssh`).
- Put **aliases, prompt, interactive options** in the *interactive* rc file.
- Put **environment variables / PATH** somewhere that runs for *all* shells.
- After editing, apply changes with `source <file>` (no need to log out).

## Bash startup files
| Shell type | Files read |
| --- | --- |
| Login | `/etc/profile` → first of `~/.bash_profile`, `~/.bash_login`, `~/.profile` |
| Interactive non-login | `~/.bashrc` |
A common trick: `~/.bash_profile` sources `~/.bashrc` so both cases work.

## Zsh startup files (in order)
| File | When |
| --- | --- |
| `~/.zshenv` | **always** (every shell) — good for env vars/PATH |
| `~/.zprofile` | login shells |
| `~/.zshrc` | **interactive** shells — aliases, prompt, options |
| `~/.zlogin` | login shells (after zshrc) |
| `~/.zlogout` | on logout |

## Examples
```bash
echo 'alias ll="ls -lah"' >> ~/.bashrc   # add an alias (Bash)
echo 'alias ll="ls -lah"' >> ~/.zshrc    # add an alias (Zsh)
source ~/.bashrc                         # apply without restarting
source ~/.zshrc
```

## Bash vs Zsh Differences
This whole topic is the difference. Summary:
- **Interactive config:** `~/.bashrc` (Bash) vs `~/.zshrc` (Zsh).
- **Always-run env file:** Bash has no exact equivalent (use `~/.profile` for
  login); Zsh has **`~/.zshenv`** which runs for *every* invocation.
- Zsh has a clearer, well-ordered set of files; Bash's login/non-login split is
  the classic gotcha.

