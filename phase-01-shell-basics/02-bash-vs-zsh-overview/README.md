# 02 — Bash vs Zsh Overview

## What it is
**Bash** (Bourne Again SHell) and **Zsh** (Z Shell) are two shell programs. They
do the same core job — run your commands — and share most of their syntax, so
almost everything you learn transfers between them. They differ mostly in
*interactive comfort* (completion, history, prompts) and a handful of scripting
details.

## Why it matters
You will meet both. Linux servers and most scripts assume Bash. Modern macOS
and many developers' laptops use Zsh. Knowing what is shared (almost everything)
and what differs (a few specific things) lets you move between them confidently.

## Key concepts (in plain language)
- **Shared foundation:** both descend from the original Bourne shell, so pipes,
  redirection, variables, `if`/`for`/`while`, and most commands are identical.
- **Zsh = nicer interactively:** smarter tab-completion, spelling correction,
  shared history, themeable prompts, powerful "globbing" (file matching).
- **Bash = the lingua franca:** the safe default for portable scripts and the
  one almost every Linux box already has.
- **`#!/usr/bin/env bash` vs `zsh`:** a script's *shebang* line picks which shell
  runs it, regardless of your interactive shell.

## Examples
```bash
# Identical in both:
for i in 1 2 3; do echo "number $i"; done

# A difference you will hit early — arrays are 1-indexed in Zsh, 0-indexed in Bash:
arr=(a b c)
echo "${arr[1]}"   # Bash prints 'b'  | Zsh prints 'a'
```

## Bash vs Zsh Differences
This whole topic is about the differences. The big ones you'll learn later:
| Area | Bash | Zsh |
| --- | --- | --- |
| Array first index | `0` | `1` |
| Config file | `~/.bashrc` | `~/.zshrc` |
| Word-splitting of `$var` | splits by default | does **not** split by default |
| Globbing power | basic (`extglob` optional) | very powerful, on by default |
| Frameworks | few | Oh My Zsh, Prezto, etc. |
Everything *else* (pipes, redirection, loops, conditionals, functions) is the
same in both.

