#!/usr/bin/env bash
# 70 — Heredocs and Here-strings (Bash)
set -uo pipefail
base="$(mktemp -d)"; cd "$base"

echo "=== heredoc WITH expansion ==="
cat <<EOF
User: $USER
Date: $(date +%F)
Home: $HOME
EOF

echo "=== heredoc WITHOUT expansion (quoted delimiter) ==="
cat <<'EOF'
This stays literal: $USER and $(whoami) are not expanded.
EOF

echo "=== generate a config file from a heredoc ==="
cat > app.conf <<EOF
host = localhost
port = 8080
user = $USER
EOF
echo "--- app.conf ---"; cat app.conf

echo "=== <<- strips leading TABS for tidy indentation ==="
indent_demo() {
	cat <<-END
	This line had a leading tab that <<- removed.
	So did this one.
	END
}
indent_demo

echo "=== here-string: feed one line as input ==="
read -r first second <<< "alpha beta"
echo "first=$first second=$second"
grep -o root <<< "root:x:0:0" && echo "(found via here-string)"

cd / && rm -rf "$base"

