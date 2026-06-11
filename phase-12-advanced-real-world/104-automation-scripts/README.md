# 104 — Automation Scripts

## What it is
Putting it together into scripts that **do a real chore unattended**: backups, log
rotation, batch renames, report emails — the everyday glue of system administration.

## Why it matters
Automation removes toil and human error. A 20-line backup script run nightly beats
remembering to copy files by hand.

## Key concepts (in plain language)
- **Idempotence**: running it twice shouldn't double-apply or break.
- **Dated artifacts**: name outputs with `$(date +%F)` so runs don't clobber.
- **Dry-run flag**: support `--dry-run` to print actions without doing them.
- **Logging**: append to a logfile with timestamps; capture exit status.
- **Atomic writes**: write to a temp file, then `mv` into place.
- **Exit codes**: return non-zero on failure so cron/CI notices.

## Examples
```bash
backup() {
  local src="$1" dest="$2"
  local out="$dest/backup-$(date +%F).tar.gz"
  tar -czf "$out.tmp" -C "$src" . && mv "$out.tmp" "$out"
}
```

## Bash vs Zsh Differences
**Same in both** — these scripts rely on `tar`, `rsync`, `date`, `find`, all external.
Write the script for whichever shell is in the shebang; the automation logic is
identical. (Zsh's glob qualifiers can shorten some `find` calls — see topic 96.)

