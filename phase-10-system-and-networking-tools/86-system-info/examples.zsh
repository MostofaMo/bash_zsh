#!/usr/bin/env zsh
# 86 — System Info (Zsh) — same external tools.
# Note: Zsh also fills $OSTYPE / $MACHTYPE, and offers $CPUTYPE.
set -uo pipefail

uname -s; uname -m
[[ -r /etc/os-release ]] && ( . /etc/os-release; echo "${PRETTY_NAME:-$NAME}" )
echo "host: $(hostname 2>/dev/null || echo unknown)"
uptime
echo "cores: $(nproc 2>/dev/null || echo '?')"
date "+%Y-%m-%d"
echo "OSTYPE=$OSTYPE  CPUTYPE=${CPUTYPE:-?}"

