#!/usr/bin/env bash
# 44 — Shebang and Executable Bit (Bash)
set -euo pipefail
base="$(mktemp -d)"; cd "$base"

echo "=== a script WITHOUT execute permission ==="
cat > demo.sh <<'EOF'
#!/usr/bin/env bash
echo "I ran via my shebang interpreter: bash"
EOF
ls -l demo.sh
echo "Trying to run it directly:"
./demo.sh 2>&1 || echo "  -> Permission denied (no +x yet)"

echo "=== add the executable bit ==="
chmod +x demo.sh
ls -l demo.sh
./demo.sh

echo "=== the shebang chooses the interpreter ==="
cat > whichsh.sh <<'EOF'
#!/usr/bin/env bash
echo "Running under PID $$, interpreter: bash (per shebang)"
EOF
chmod +x whichsh.sh; ./whichsh.sh

echo "=== env vs hardcoded path ==="
echo "#!/usr/bin/env bash  -> searches PATH (portable)"
echo "#!/bin/bash          -> fixed path (may not exist everywhere)"

cd / && rm -rf "$base"

