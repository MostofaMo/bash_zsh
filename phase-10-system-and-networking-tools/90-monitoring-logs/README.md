# 90 — Monitoring & Logs

## What it is
Watching system **resources** in real time and reading **logs** to understand what
happened: **`top`/`htop`**, **`vmstat`**, **`df`/`du`**, **`journalctl`**, and the
files under **`/var/log`**.

## Why it matters
When something is slow, broken, or "just stopped", logs and live metrics are where
the answers live. Tailing a log while reproducing a bug is a core skill.

## Key concepts (in plain language)
- **`top` / `htop`** — live CPU/memory per process.
- **`free -h`**, **`vmstat 1`** — memory and system-wide activity over time.
- **`df -h`** — disk space per filesystem; **`du -sh dir`** — size of a directory.
- **`tail -f file`** — follow a growing log live (Ctrl-C to stop).
- **`journalctl`** — the systemd journal: `-u svc` (one unit), `-f` (follow),
  `-b` (this boot), `--since "1 hour ago"`.
- Classic log files: `/var/log/syslog`, `/var/log/messages`, `/var/log/auth.log`.

## Examples
```bash
tail -f /var/log/syslog          # follow a log
journalctl -u ssh -n 50          # last 50 lines for the ssh unit
journalctl -f                    # follow the whole journal
df -h
du -sh ~/Downloads
```

## Bash vs Zsh Differences
**Same in both** — all external tools. The only shell angle is convenience: in Zsh
you might alias `journalctl -f` to a short word in `.zshrc`, but the commands are
identical.

