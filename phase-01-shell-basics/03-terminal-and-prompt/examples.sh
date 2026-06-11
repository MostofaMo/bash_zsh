#!/usr/bin/env bash
# 03 — Terminal and Prompt (Bash)

# Show the current prompt definition. The \u \h \w you see are Bash escape codes.
echo "Current PS1 is: $PS1"

# Build a Bash prompt string (we just print it here so the example is safe to run;
# to actually use it, run:  PS1='\u@\h:\w\$ '  in your interactive shell).
example_ps1='\u@\h:\w\$ '
echo "A typical Bash prompt definition: $example_ps1"
echo "  \\u = username   \\h = hostname   \\w = working dir   \\\$ = \$ or #"

# The prompt only appears in interactive shells; scripts don't show one.
echo "Scripts run without showing a prompt — the prompt is for humans typing."

