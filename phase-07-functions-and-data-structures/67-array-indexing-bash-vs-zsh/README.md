# 67 — Array Indexing: Bash vs Zsh (Deep Dive)

## What it is
A focused look at *the* difference between the two shells' arrays: **where the
index starts** and how that ripples through slicing, negative indices, and
splitting. If you remember one Bash-vs-Zsh fact, make it this one.

## Why it matters
A script that works in Zsh can silently misbehave in Bash (and vice versa)
purely because of indexing. Knowing the rules — and how to write index-agnostic
code — prevents off-by-one bugs.

## Key concepts (in plain language)
- **Bash: 0-based.** `${arr[0]}` is the first element.
- **Zsh: 1-based.** `${arr[1]}` is the first element. `${arr[0]}` is empty.
- **Negative indices:** both support `${arr[-1]}` = last element (Bash 4.3+, Zsh).
- **`${arr[@]}` is safe in both** — it expands to all elements regardless of base.
- **Whole-array via bare name:** in Zsh `$arr` = all elements; in Bash `$arr` =
  only the *first* element. (Another classic trap.)

## Examples
```bash
arr=(a b c)
# Bash: arr[0]=a arr[1]=b arr[2]=c ; $arr -> a
# Zsh : arr[1]=a arr[2]=b arr[3]=c ; $arr -> a b c
echo "${arr[-1]}"   # c in both (last)
echo "${arr[@]}"    # a b c in both
```

## Bash vs Zsh Differences
| Expression | Bash result | Zsh result |
| --- | --- | --- |
| `${arr[0]}` | `a` (first) | *(empty)* |
| `${arr[1]}` | `b` (second) | `a` (first) |
| `${arr[-1]}` | `c` (last) | `c` (last) |
| `$arr` (bare) | `a` (first only) | `a b c` (all) |
| `${arr[@]}` | `a b c` | `a b c` |
| `${#arr[@]}` | `3` | `3` |
**Portable rule:** iterate with `"${arr[@]}"`, and never hardcode `[0]` or `[1]`
unless you know the shell.

