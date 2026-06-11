#!/usr/bin/env zsh
# 55 — case Statements (Zsh) — identical core syntax to Bash.
set -uo pipefail

action() {
  case "$1" in
    start) echo starting ;;
    stop)  echo stopping ;;
    *)     echo "unknown: $1" ;;
  esac
}
for a in start stop xyz; do action "$a"; done

case "photo.PNG" in
  *.png|*.PNG) echo "image (case patterns are globs)" ;;
  *) echo other ;;
esac

