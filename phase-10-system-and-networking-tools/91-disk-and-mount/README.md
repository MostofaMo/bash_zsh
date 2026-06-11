# 91 — Disk & Mount

## What it is
How storage is structured and attached: **block devices** (`lsblk`), **filesystems**,
**mounting** (`mount`/`umount`), free space (`df`), and what's defined in
**`/etc/fstab`**.

## Why it matters
Adding a USB drive, checking why a partition is full, or understanding why a path is
"on a different disk" all require reading the block/mount layout.

## Key concepts (in plain language)
- **`lsblk`** — tree of disks, partitions, and where they're mounted.
- **`df -h`** — free/used space per mounted filesystem; **`df -i`** — inodes.
- **`mount`** (no args) — currently mounted filesystems; **`findmnt`** — nicer tree.
- **`sudo mount /dev/sdX1 /mnt`** / **`sudo umount /mnt`** — attach/detach (root).
- **`/etc/fstab`** — filesystems mounted automatically at boot.
- **`blkid`** — UUIDs and types of block devices (used in fstab).

## Examples
```bash
lsblk
df -h
findmnt
sudo mount /dev/sdb1 /mnt        # mount a partition (admin)
sudo umount /mnt                 # unmount (admin)
```

## Bash vs Zsh Differences
**Same in both** — all external programs. No shell-specific behavior.

