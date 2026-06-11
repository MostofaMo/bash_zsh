# 30 — sed (Stream Editor)

## What it is
**`sed`** edits text as it streams by, applying rules line by line. Its most
famous use is **search-and-replace**: `s/old/new/`. It can also delete lines,
print ranges, and insert text — all without opening an editor.

## Why it matters
Bulk-editing config files, transforming logs, and scripted find-and-replace are
everyday tasks. `sed` does them in one line and works great in pipelines.

## Key concepts (in plain language)
- **Substitute:** `sed 's/old/new/'` (first match per line); add **`g`** for all:
  `s/old/new/g`. Add **`I`** for case-insensitive.
- **In-place edit:** `sed -i 's/.../.../' file` (GNU). Make a backup with
  `sed -i.bak`.
- **Delete lines:** `sed '/pattern/d'`, or by number `sed '2d'`, range `sed '2,4d'`.
- **Print specific lines:** `sed -n '5,10p'` (with `-n` to suppress default).
- Use a different delimiter when the text has slashes: `sed 's#/old#/new#'`.

## Examples
```bash
echo "hello world" | sed 's/world/there/'   # hello there
sed 's/foo/bar/g' file.txt                  # replace all foo→bar
sed -n '10,20p' big.txt                      # print lines 10–20
sed '/^#/d' config.conf                      # delete comment lines
sed -i.bak 's/DEBUG/INFO/g' app.conf         # in-place, with backup
```

## Bash vs Zsh Differences
**Same in both** — `sed` is an external program. One *platform* caveat (not a
shell one): GNU sed uses `sed -i 's/.../.../'`; BSD/macOS sed needs an explicit
backup arg: `sed -i '' 's/.../.../'`. That difference is OS-based, not Bash-vs-Zsh.

