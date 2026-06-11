#!/usr/bin/env zsh
# 93 — Prompts (Zsh) — demonstrate prompt strings WITHOUT changing your live prompt.
# We expand prompt escapes with print -P so you can see the result safely.

echo "=== Zsh prompt escapes rendered with 'print -P' ==="
print -P '  user@host : %n@%m'
print -P '  cwd       : %~'
print -P '  colored   : %F{green}%n%f@%F{blue}%m%f'
print -P '  bold time : %B%*%b'

echo
echo "=== a sample PROMPT string you could put in ~/.zshrc ==="
print -r -- '  PROMPT='\''%F{green}%n@%m%f %F{blue}%~%f %# '\'
print -r -- '  RPROMPT='\''%F{yellow}%*%f'\'

echo
echo "=== conditional on last exit status ==="
print -P '  %(?.%F{green}ok%f.%F{red}fail%f)   <- green if last cmd succeeded'

echo
echo "=== list built-in prompt themes (if available) ==="
autoload -Uz promptinit 2>/dev/null && { promptinit; prompt -l 2>/dev/null | head -n 3; } || echo "  (promptinit unavailable)"

