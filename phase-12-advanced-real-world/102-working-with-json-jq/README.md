# 102 — Working with JSON (jq)

## What it is
**`jq`** is a command-line JSON processor: a tiny language for filtering, reshaping,
and extracting data from JSON — the lingua franca of APIs and config.

## Why it matters
Shells can't parse JSON safely on their own (grep/sed break on nested structures).
`jq` does it correctly, so you can wire API responses into scripts.

## Key concepts (in plain language)
- **`.`** — the whole input; **`.key`** — a field; **`.a.b`** — nested; **`.[]`** —
  iterate an array/object's values.
- **`-r`** — raw output (strings without quotes), great for shell loops.
- **`select(cond)`** — keep matching items; **`map(...)`** — transform an array.
- **Build objects**: `{name: .name, n: (.items | length)}`.
- **`-c`** — compact (one JSON per line); **`@csv`/`@tsv`** — tabular output.
- **`--arg name val`** — pass a shell value in safely.

## Examples
```bash
echo '{"name":"ada","langs":["bash","zsh"]}' | jq .name
jq -r '.users[] | .email' data.json
curl -s api/url | jq '.items | length'
jq -r '.[] | [.id, .name] | @tsv' people.json
jq --arg q "bash" '.[] | select(.lang==$q)' data.json
```

## Bash vs Zsh Differences
**Same in both** — `jq` is an external program. The only shell angle is quoting the
jq program string; single quotes work identically in Bash and Zsh.

