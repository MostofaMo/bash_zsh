#!/usr/bin/env bash
# 60 — select Menus (Bash)
# select is interactive; we DRIVE it with piped input so the demo runs on its own.
set -uo pipefail

echo "=== a fruit menu, choosing option 2 then quit ==="
PS3="Choose a fruit (number): "
# Feed "2" then "4" (quit) to the menu:
printf '2\n4\n' | {
  select fruit in apple banana cherry quit; do
    case "$fruit" in
      apple|banana|cherry) echo ">> you picked: $fruit (REPLY=$REPLY)" ;;
      quit) echo ">> bye"; break ;;
      *) echo ">> invalid choice: $REPLY" ;;
    esac
  done
}

echo
echo "=== handling an invalid entry (feed 9 then quit) ==="
PS3="Action: "
printf '9\n3\n' | {
  select action in start stop quit; do
    case "$action" in
      start) echo "starting"; break ;;
      stop)  echo "stopping"; break ;;
      quit)  break ;;
      *)     echo "please enter 1, 2, or 3 (you typed $REPLY)" ;;
    esac
  done
}

