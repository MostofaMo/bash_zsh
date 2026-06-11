#!/usr/bin/env zsh
# 109 — Security Best Practices (Zsh) — note zsh doesn't word-split unquoted vars, but quote anyway.
setopt err_exit no_unset pipe_fail
base="$(mktemp -d)"; cd "$base"

weird='two words'
mkdir -p "$weird"; print "made: ${weird}"

cmd=(ls -1 --)
: > "a.txt"; : > "b.txt"
"${cmd[@]}" *.txt

umask 077
print "secret" > token; chmod 600 token
ls -l token | awk '{print "perms:", $1}'

print "Reminder: never 'eval' untrusted data; verify downloads before running."
cd / && rm -rf "$base"

