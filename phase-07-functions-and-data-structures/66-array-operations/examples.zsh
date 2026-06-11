#!/usr/bin/env zsh
# 66 — Array Operations (Zsh)
set -uo pipefail

arr=(alpha beta gamma delta epsilon)
echo "count: ${#arr[@]}"

# DIFFERENCE: Zsh slicing uses a 1-based inclusive range [start,end]:
echo "range [2,3]: ${arr[2,3]}"     # beta gamma

arr+=(zeta)
echo "appended: $arr"

# DIFFERENCE: concise splitting with flags
csv="red,green,blue"
colors=(${(s:,:)csv})               # split on comma
echo "split: $colors (count $#colors, 2nd ${colors[2]})"

# join with a delimiter using (j):
echo "joined: ${(j:,:)arr}"

# search:
[[ ${arr[(i)beta]} -le $#arr ]] && echo "found beta at ${arr[(i)beta]}"

