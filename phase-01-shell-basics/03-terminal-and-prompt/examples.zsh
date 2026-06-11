#!/usr/bin/env zsh
# 03 — Terminal and Prompt (Zsh)

# Zsh uses DIFFERENT prompt escape codes than Bash.
echo "Current PROMPT is: $PROMPT"   # Zsh also exposes the prompt as $PROMPT

example_prompt='%n@%m:%~%# '
echo "A typical Zsh prompt definition: $example_prompt"
echo "  %n = username   %m = hostname   %~ = working dir   %# = % or #"

# Zsh can color the prompt inline, no raw escape codes needed:
echo 'Colored example:  PROMPT="%F{green}%n%f@%F{blue}%~%f%# "'

