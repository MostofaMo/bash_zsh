# 64 — Indexed Arrays

## What it is
An **indexed array** holds an ordered list of values under one name, accessed by
a numeric index. Great for lists of files, options, hostnames, etc.

## Why it matters
Arrays let you store and iterate collections safely — far better than cramming a
list into one space-separated string (which breaks on spaces).

## Key concepts (in plain language)
- **Create:** `arr=(one two three)`.
- **Access one:** `${arr[i]}`. **All:** `"${arr[@]}"`. **Count:** `${#arr[@]}`.
- **Indices:** `"${!arr[@]}"` (Bash). **Append:** `arr+=(four)`.
- **THE BIG GOTCHA — first index:** **Bash starts at 0**, **Zsh starts at 1**.
- Always quote `"${arr[@]}"` when iterating to preserve elements with spaces.

## Examples
```bash
fruits=(apple banana cherry)
echo "${fruits[0]}"        # Bash: apple | Zsh: (empty / first is [1])
echo "${fruits[@]}"        # all
echo "${#fruits[@]}"       # 3 (count)
fruits+=(date)             # append
for f in "${fruits[@]}"; do echo "$f"; done
```

## Bash vs Zsh Differences
**This is the headline difference of the whole course:**
| Operation | Bash | Zsh |
| --- | --- | --- |
| First element | `${arr[0]}` | `${arr[1]}` |
| All elements | `"${arr[@]}"` | `"${arr[@]}"` (also `$arr` works) |
| Count | `${#arr[@]}` | `${#arr[@]}` or `$#arr` |
| Indices | `"${!arr[@]}"` (0-based) | `"${(k)arr}"` (1-based) |
| Append | `arr+=(x)` | `arr+=(x)` |
Covered in depth in topic 67. Writing portable code means never assuming the
starting index — iterate with `"${arr[@]}"` instead.

