# 21 — Compression and Archives

## What it is
- **Archiving** = bundling many files into one (`tar`).
- **Compression** = shrinking data (`gzip`, `bzip2`, `xz`, `zip`).
Usually combined: a `.tar.gz` is a tar archive that's been gzip-compressed.

## Why it matters
Backups, downloads, sending project folders, and deployment all use archives.
`tar` is the universal tool on Unix; `zip` is handy for cross-platform sharing.

## Key concepts (in plain language)
- **Create:** `tar -czf out.tar.gz files...` (`c`reate `z`gzip `f`ile).
- **Extract:** `tar -xzf out.tar.gz` (`x`tract).
- **List contents:** `tar -tzf out.tar.gz` (`t`able of contents).
- Mnemonics: **c**reate, e**x**tract, lis**t**; `z`=gzip, `j`=bzip2, `J`=xz;
  `f`=the filename (always last among flags), `v`=verbose.
- **zip/unzip:** `zip -r out.zip folder/`, `unzip out.zip`.
- Plain compress a single file: `gzip file` (→ `file.gz`), `gunzip file.gz`.

## Examples
```bash
tar -czf project.tar.gz project/     # create gzip archive
tar -tzf project.tar.gz              # list what's inside
tar -xzf project.tar.gz              # extract here
tar -xzf project.tar.gz -C /tmp/out  # extract to a folder
zip -r site.zip site/                # zip a folder
unzip site.zip -d ./restored         # unzip into a dir
```

## Bash vs Zsh Differences
**Same in both.** `tar`, `gzip`, `zip`, `xz` are external programs — identical
regardless of shell.

