#!/usr/bin/env zsh
# 44 — Shebang and Executable Bit (Zsh) — same mechanism, zsh interpreter.
set -euo pipefail
base="$(mktemp -d)"; cd "$base"
cat > demo.zsh <<'EOF'
#!/usr/bin/env zsh
echo "Ran under zsh via shebang"
EOF
chmod +x demo.zsh
./demo.zsh
echo "Use #!/usr/bin/env zsh so PATH finds zsh wherever it's installed."
cd / && rm -rf "$base"

