# 03 — Terminal and Prompt

## What it is
The **terminal** (or "terminal emulator") is the application window where you
type. The **prompt** is the little bit of text the shell prints to say "I'm
ready for your command." A typical prompt looks like:

```
moo@laptop:~/projects$
```
That tells you the user (`moo`), the machine (`laptop`), the current folder
(`~/projects`), and ends with `$` (a normal user) or `#` (the root/admin user).

## Why it matters
Reading the prompt at a glance — *who am I, where am I* — prevents costly
mistakes like deleting files in the wrong place or running admin commands by
accident. Customizing it later (especially in Zsh) makes you faster.

## Key concepts (in plain language)
- **Terminal emulator:** the GUI app (GNOME Terminal, Alacritty, iTerm2, …).
- **Shell:** the program inside it (Bash/Zsh) that reads your commands.
- **Prompt:** the ready-for-input text. `$` = regular user, `#` = root.
- **`PS1`:** the variable that defines what the prompt looks like.
- **Cursor:** where your next character will appear.

## Examples
```bash
echo "$PS1"          # show the raw prompt definition (looks cryptic — that's ok)
PS1='myshell> '      # temporarily change your prompt (this session only)
clear                # wipe the screen, fresh prompt at top
```

## Bash vs Zsh Differences
**Both use `PS1`**, but the *escape codes* inside differ:
| Want | Bash | Zsh |
| --- | --- | --- |
| Username | `\u` | `%n` |
| Hostname | `\h` | `%m` |
| Current dir | `\w` | `%~` |
| The `$`/`#` symbol | `\$` | `%#` |

Example prompts:
```bash
# Bash:
PS1='\u@\h:\w\$ '
# Zsh:
PS1='%n@%m:%~%# '
```
Zsh also supports `%F{color}...%f` for colors directly; Bash needs raw escape
sequences wrapped in `\[ \]`.

