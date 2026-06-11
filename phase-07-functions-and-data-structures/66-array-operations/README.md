# 66 — Array Operations

## What it is
The common things you do with arrays once you have one: length, slicing,
appending, removing, searching, joining, and splitting.

## Why it matters
Real scripts build and reshape lists constantly — collecting matching files,
filtering, joining into a command line. Knowing the idioms keeps it safe and
readable.

## Key concepts (in plain language)
- **Length:** `${#arr[@]}`.
- **Slice:** `${arr[@]:start:count}` (Bash, 0-based offset); Zsh `${arr[start,end]}`.
- **Append:** `arr+=(x)`. **Prepend:** `arr=(x "${arr[@]}")`.
- **Remove an element:** `unset 'arr[i]'` (leaves a gap; re-pack if needed).
- **Join with a delimiter:** `IFS=,; echo "${arr[*]}"`.
- **Split a string into an array:** Bash `IFS=, read -ra arr <<<"$s"`; Zsh
  `arr=(${(s:,:)s})`.
- **Iterate safely:** always `"${arr[@]}"`.

## Examples
```bash
arr=(a b c d e)
echo "${#arr[@]}"            # 5
echo "${arr[@]:1:2}"         # b c  (Bash slice)
arr+=(f)                     # append
unset 'arr[0]'               # remove first (Bash)
IFS=- ; echo "${arr[*]}"     # join with '-'
IFS=, read -ra parts <<<"x,y,z"   # split
```

## Bash vs Zsh Differences
- **Append `+=`, length `${#a[@]}`, join via `IFS`** — same.
- **Slicing:** Bash `${a[@]:off:len}` (0-based offset); Zsh `${a[start,end]}`
  (1-based inclusive range). Different syntax, same goal.
- **Splitting:** Bash uses `IFS` + `read -ra` (or `mapfile`); Zsh has concise
  flags `${(s:,:)str}` (split on `,`) and `${(f)str}` (split on newlines).
- **Removing/re-packing:** Bash leaves index gaps after `unset`; `arr=("${arr[@]}")`
  re-packs. Zsh similar.

