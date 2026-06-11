# 65 — Associative Arrays (Maps)

## What it is
An **associative array** maps **string keys** to values (like a dictionary or
hash map): `color[apple]=red`. Instead of numeric positions, you look things up
by name.

## Why it matters
Perfect for lookups and counting: config settings, name→value tables, counting
occurrences, caching. Far clearer than parallel arrays or string parsing.

## Key concepts (in plain language)
- **Declare first:** Bash `declare -A map`; Zsh `typeset -A map` (required!).
- **Set:** `map[key]=value`. **Get:** `${map[key]}`.
- **All values:** `"${map[@]}"`. **All keys:** `"${!map[@]}"` (Bash) /
  `"${(k)map}"` (Zsh). **Count:** `${#map[@]}`.
- Iterate keys, then look up values.
- Keys are strings; order is **not** guaranteed.

## Examples
```bash
declare -A capital                  # Bash (Zsh: typeset -A capital)
capital[France]=Paris
capital[Japan]=Tokyo
echo "${capital[Japan]}"            # Tokyo
for c in "${!capital[@]}"; do echo "$c -> ${capital[$c]}"; done   # Bash keys
```

## Bash vs Zsh Differences
- **Both require an explicit declaration** (`declare -A` / `typeset -A`) — you
  cannot create one by just assigning `map[k]=v` without declaring.
- **Listing keys differs:** Bash `"${!map[@]}"`; Zsh `"${(k)map[@]}"` or `${(k)map}`.
- Bash added associative arrays in **4.0** (older Bash lacks them); Zsh has long
  supported them. Values/get/set syntax is otherwise the same.

