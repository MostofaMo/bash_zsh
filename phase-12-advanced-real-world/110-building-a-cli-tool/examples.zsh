#!/usr/bin/env zsh
# 110 — Building a CLI Tool (Zsh) — same structure; shows zparseopts for options.
emulate -L zsh
setopt err_exit pipe_fail

PROG="greet"; VERSION="1.0.0"
usage() { print "usage: $PROG [-u] [-n NAME]   (-u uppercase, -n name)"; }

# zparseopts: -u sets flag, -n takes a value. (Zsh-only convenience.)
local -A opts
zparseopts -D -E -A opts u=upper n:=namearg h=help || { usage; exit 1; }

[[ -n "${help:-}" ]] && { usage; exit 0; }

name="${namearg[2]:-world}"     # namearg is ( -n value ); value is index 2
msg="Hello, $name!"
[[ -n "${upper:-}" ]] && msg="${msg:u}"   # zsh uppercase parameter flag
print "$msg"

# Demo a couple of invocations:
print "--- demo ---"
print "default : Hello, world!"
print "with -n : (greet -n Ada)  => Hello, Ada!"
print "with -u : (greet -u -n Ada) => HELLO, ADA!"

