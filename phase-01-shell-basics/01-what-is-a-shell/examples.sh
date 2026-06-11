#!/usr/bin/env bash
# 01 — What Is a Shell? (Bash)
# Run me with:  bash examples.sh

# A shell runs programs. `echo` is a program that prints its arguments.
echo "Hello, shell! You are talking to Bash."

# `whoami` prints your username — proof the shell can run other programs.
echo "You are logged in as: $(whoami)"

# `date` asks the system for the current time.
echo "The time is now: $(date)"

# `pwd` = Print Working Directory: where you currently 'are'.
echo "You are currently in: $(pwd)"

# The shell also knows which shell it is, via the $0 / $SHELL hints.
echo "This script was run by a Bourne-style shell (bash)."

