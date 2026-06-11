#!/usr/bin/env bash
# 36 — Config Files (Bash)
# This script INSPECTS your config files safely (it does not modify your real ones).

echo "=== Bash startup files and whether they exist ==="
for f in /etc/profile ~/.bash_profile ~/.bash_login ~/.profile ~/.bashrc; do
  if [ -e "$f" ]; then echo "  EXISTS: $f"; else echo "  (none): $f"; fi
done

echo
echo "=== how to add an alias and apply it ==="
cat <<'HOW'
  echo 'alias ll="ls -lah"' >> ~/.bashrc
  source ~/.bashrc          # apply now, no logout needed
HOW

echo
echo "=== demo in a throwaway rc file (does NOT touch your real ~/.bashrc) ==="
demo_rc="$(mktemp)"
{ echo 'export DEMO_VAR=configured'; echo 'alias hi="echo hello"'; } > "$demo_rc"
# Load it into a fresh bash and prove it took effect:
bash --rcfile "$demo_rc" -ic 'echo "DEMO_VAR=$DEMO_VAR"; type hi'
rm -f "$demo_rc"

