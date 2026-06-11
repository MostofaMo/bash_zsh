# 43 — Writing and Running Scripts

## What it is
A **script** is a text file containing shell commands that run top to bottom. You
write commands you'd type by hand, save them, and run the file — automating the
whole sequence.

## Why it matters
Scripts make work repeatable, shareable, and reliable. Anything you do more than
twice is a candidate for a script.

## Key concepts (in plain language)
- A script is just a text file of commands.
- Line 1 is the **shebang** (topic 44): `#!/usr/bin/env bash`.
- **Run it three ways:**
  1. `bash script.sh` — explicitly with an interpreter.
  2. `./script.sh` — directly (needs execute permission + shebang).
  3. `source script.sh` / `. script.sh` — run in *your current* shell (topic 78).
- Make it executable with `chmod +x script.sh`.
- The current directory isn't in `PATH`, so you need `./` to run a local script.

## Examples
```bash
cat > hello.sh <<'EOF'
#!/usr/bin/env bash
echo "Hello from a script!"
echo "Today is $(date +%F)"
EOF
chmod +x hello.sh
./hello.sh            # run directly
bash hello.sh         # run via interpreter
```

## Bash vs Zsh Differences
- **The mechanics are the same** — write, `chmod +x`, run with `./` or an
  interpreter.
- The **shebang** selects the interpreter, so a `#!/usr/bin/env bash` script runs
  under Bash even if your interactive shell is Zsh, and vice versa. To run a
  script under Zsh explicitly: `zsh script.zsh`.

