# 01 — What Is a Shell?

## What it is
A **shell** is a program that lets you talk to your computer by typing commands
instead of clicking buttons. You type a line of text, press Enter, and the
computer does something and (usually) prints a result. The shell reads what you
type, figures out what you mean, runs the right program, and shows you the
output.

Think of it as a text-based conversation with your operating system.

## Why it matters
- **Speed & power:** one typed line can do what would take dozens of mouse clicks.
- **Automation:** you can save commands into a file (a *script*) and re-run them.
- **Remote control:** servers usually have no graphical desktop — the shell is
  how you operate them.
- **Reproducibility:** a command is exact and repeatable; a click is not.

## Key concepts (in plain language)
- **Terminal vs shell:** the *terminal* is the window; the *shell* is the program
  running inside it that interprets your commands. (More in topic 03.)
- **Command:** an instruction, e.g. `ls` (list files).
- **Prompt:** the text the shell shows when it is ready for input, often ending
  in `$`.
- **Bash / Zsh:** two popular shells. Bash is the long-time default on Linux;
  Zsh is the default on modern macOS and is loved for its interactivity.

## Examples
```bash
echo "Hello, shell!"     # print a line of text
whoami                   # who am I logged in as?
date                     # what is the current date and time?
pwd                      # where am I in the filesystem?
```

## Bash vs Zsh Differences
**Same in both** for everything on this page. `echo`, `whoami`, `date`, and `pwd`
behave identically. The *concept* of a shell is shared — Bash and Zsh are just
two different shell programs that both follow the same basic idea.

