#!/usr/bin/env zsh
# 60 — select Menus (Zsh) — same construct and PS3/$REPLY as Bash.
set -uo pipefail

PS3="Pick: "
printf '1\n3\n' | {
  select c in hello bye quit; do
    case "$c" in
      hello) echo "hi!" ;;
      bye)   echo "later" ;;
      quit)  break ;;
      *)     echo "invalid: $REPLY" ;;
    esac
  done
}

