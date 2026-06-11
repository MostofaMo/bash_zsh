# 20 — Finding Files

## What it is
Locating files by name, type, size, age, or content. The workhorse is **`find`**;
faster name lookups use **`locate`**; finding *commands* uses **`which`/`type`**.

## Why it matters
"Where is that config?" / "delete all logs older than 7 days" / "find every big
file" are daily questions. `find` answers them and can act on the results.

## Key concepts (in plain language)
- **`find <where> <tests> <action>`**.
- Tests: `-name '*.txt'`, `-iname` (case-insensitive), `-type f|d|l`,
  `-size +10M`, `-mtime -7` (modified in last 7 days), `-empty`.
- Actions: default prints; `-delete`; `-exec cmd {} \;` or `... {} +`.
- **`locate name`** — instant, but uses a database (`updatedb`); may be stale.
- Combine with `grep` to search file *contents* (topic 26).

## Examples
```bash
find . -name '*.log'                 # by name
find /etc -type f -name '*.conf'     # only files
find . -size +10M                    # bigger than 10 MB
find . -mtime -1                     # changed in last 24h
find . -name '*.tmp' -delete         # find and delete
find . -name '*.sh' -exec chmod +x {} +   # act on matches
```

## Bash vs Zsh Differences
- **`find`/`locate` are external** → identical in both shells.
- **Zsh can often replace `find`** with globbing + qualifiers:
  ```bash
  ls **/*.log              # recursive name match (Zsh; Bash needs globstar)
  ls **/*(.Lm+10)          # files larger than 10 MB (Zsh glob qualifier)
  ls **/*(.mh-24)          # modified in the last 24 hours (Zsh)
  ```
  Bash sticks with `find` for these. Both approaches are valid.

