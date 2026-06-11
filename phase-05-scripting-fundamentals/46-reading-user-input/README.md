# 46 — Reading User Input

## What it is
Making scripts interactive by reading what the user types, using the **`read`**
builtin. You can prompt for a value, read silently (passwords), set a timeout,
or read a whole file line by line.

## Why it matters
Interactive prompts ("Are you sure? (y/n)", "Enter a name") and reading data
streams line by line are core to user-friendly scripts and data processing.

## Key concepts (in plain language)
- **`read var`** — read one line into `var`.
- **`read -p "Prompt: " var`** — show a prompt first (Bash; Zsh uses `read "var?Prompt"`).
- **`read -s var`** — silent (for passwords).
- **`read -r var`** — raw: don't treat backslashes specially (almost always want this).
- **`read -t 5 var`** — time out after 5 seconds.
- **Loop a file:** `while IFS= read -r line; do ...; done < file`.

## Examples
```bash
read -rp "Your name: " name; echo "Hi $name"      # Bash prompt form
read -rsp "Password: " pw; echo                    # silent
while IFS= read -r line; do echo ">> $line"; done < file.txt
```

## Bash vs Zsh Differences
- **`read -r`, `-s`, `-t`** — work in both.
- **Prompting differs:** Bash uses **`read -p "Prompt: " var`**. Zsh's `read` has
  no `-p`; instead use **`read "var?Prompt: "`** (the prompt goes after `?`).
  ```bash
  # Bash:
  read -rp "Name: " name
  # Zsh:
  read "name?Name: "
  ```
- For portability, you can print the prompt yourself then `read -r`:
  `printf 'Name: '; read -r name` (works in both).

