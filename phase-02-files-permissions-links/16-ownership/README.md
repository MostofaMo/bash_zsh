# 16 — Ownership

## What it is
Besides permissions, every file has an **owner** (a user) and a **group**.
Permissions are applied based on *who you are* relative to the file's owner/group.
`chown` changes ownership; `chgrp` changes the group.

## Why it matters
Files created by `root` (e.g. via `sudo`) end up owned by root and may be
un-editable by you until ownership is fixed. Servers rely on correct ownership
(e.g. web files owned by `www-data`).

## Key concepts (in plain language)
- **`ls -l`** shows owner and group (columns 3 and 4).
- **`chown user file`** — change owner (usually needs `sudo`).
- **`chown user:group file`** — change both at once.
- **`chgrp group file`** — change just the group.
- **`-R`** — recurse into directories.
- **`id`** / **`groups`** — see your own user and group membership.

## Examples
```bash
ls -l file.txt              # see owner:group
id                          # your uid, gid, groups
sudo chown moo file.txt     # give the file to user 'moo'
sudo chown moo:devs file    # owner moo, group devs
sudo chgrp devs file.txt    # change only the group
sudo chown -R moo:moo dir/  # whole tree
```

## Bash vs Zsh Differences
**Same in both.** `chown`, `chgrp`, `id`, and `groups` are OS utilities; the
shell you use makes no difference.

