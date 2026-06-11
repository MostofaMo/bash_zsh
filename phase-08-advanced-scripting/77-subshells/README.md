# 77 — Subshells

## What it is
A **subshell** is a child copy of the current shell. Anything you do inside it —
change variables, `cd`, set options — is discarded when it ends, leaving the
parent shell untouched. You create one with `( ... )`.

## Why it matters
Subshells isolate side effects (great), but they also *silently* swallow variable
changes (a classic bug, especially with pipes). Knowing when a subshell is created
explains many "why didn't my variable change?" mysteries.

## Key concepts (in plain language)
- **`( commands )`** — run in a subshell; `cd`, `export`, var changes don't leak out.
- **`{ commands; }`** — run in the *current* shell (no subshell); changes persist.
- Subshells are also created by: each side of a **pipe** (in Bash), command
  substitution `$(...)`, and backgrounding `&`.
- **`$BASHPID`** (Bash) differs in a subshell; `$$` stays the parent's PID.
- Use `( )` deliberately for "do this without affecting my session."

## Examples
```bash
x=1
( x=99; cd /tmp )      # subshell: changes vanish
echo "$x"; pwd          # x is still 1, dir unchanged

{ x=99; }              # current shell: persists
echo "$x"               # 99

(cd build && make)      # build without changing your directory
```

## Bash vs Zsh Differences
- **`( )` subshell and `{ }` grouping** — same in both.
- **Pipes:** in **Bash** *every* pipe stage is a subshell; in **Zsh** the **last**
  stage runs in the current shell. So `echo x | read v; echo $v` is empty in Bash
  but set in Zsh. (Same fact as topics 24/57.) Bash can use `shopt -s lastpipe`.

