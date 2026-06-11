# 87 — User Management

## What it is
Linux is multi-user. This topic covers **identifying** users and groups and the
admin commands to **create/modify** them (most require `sudo`/root).

## Why it matters
Permissions, ownership, and "who am I running as" decisions all hinge on users and
groups. Even read-only scripts often need to know the current user and their groups.

## Key concepts (in plain language)
- **`whoami`** — your username; **`id`** — your UID, GID, and groups.
- **`groups`** — groups you belong to.
- **`/etc/passwd`** — one line per account (`name:x:UID:GID:...:home:shell`).
- **`/etc/group`** — group definitions.
- Admin (need root): **`useradd`/`adduser`**, **`usermod`**, **`userdel`**,
  **`passwd`**, **`groupadd`**. We only *describe* these — running them changes the system.

## Examples
```bash
whoami
id
groups
getent passwd "$USER"        # your passwd line, portably
sudo useradd -m alice        # create user 'alice' with a home dir  (admin)
sudo usermod -aG sudo alice  # add alice to the 'sudo' group        (admin)
```

## Bash vs Zsh Differences
**Same in both** — these are external programs and system files. Both shells set
`$USER` (and Zsh also has `$USERNAME`), so you can read the current user without a
subprocess.

