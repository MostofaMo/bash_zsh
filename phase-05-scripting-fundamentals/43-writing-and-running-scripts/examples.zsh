#!/usr/bin/env zsh
# 43 — Writing and Running Scripts (Zsh)
set -euo pipefail
base="$(mktemp -d)"; cd "$base"

cat > hello.zsh <<'EOF'
#!/usr/bin/env zsh
echo "Hello from a Zsh script!"
echo "Today: $(date +%F)"
EOF
chmod +x hello.zsh
./hello.zsh
zsh hello.zsh         # via interpreter
echo "The shebang decides the interpreter regardless of your login shell."
cd / && rm -rf "$base"

