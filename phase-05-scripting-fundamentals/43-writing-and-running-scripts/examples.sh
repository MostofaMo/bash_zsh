#!/usr/bin/env bash
# 43 — Writing and Running Scripts (Bash)
set -euo pipefail
base="$(mktemp -d)"; cd "$base"

echo "=== create a script file ==="
cat > hello.sh <<'EOF'
#!/usr/bin/env bash
echo "Hello from a script!"
echo "Args received: $#"
echo "Today: $(date +%F)"
EOF
cat hello.sh

echo "=== make it executable ==="
chmod +x hello.sh
ls -l hello.sh

echo "=== run it directly with ./ ==="
./hello.sh

echo "=== run it via the interpreter (no chmod needed) ==="
bash hello.sh one two

echo "=== why ./ ?  the current dir isn't in PATH ==="
echo "Running 'hello.sh' (without ./) would fail: command not found"

cd / && rm -rf "$base"

