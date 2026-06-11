# Practice — Zsh Autocompletion

1. **Write the two lines that turn on completion in `.zshrc`.**
   <details><summary>Solution</summary>

   ```zsh
   autoload -Uz compinit
   compinit
   ```
   </details>

2. **Enable a navigable selection menu.**
   <details><summary>Solution</summary>

   ```zsh
   zstyle ':completion:*' menu select
   ```
   </details>

3. **Make completion case-insensitive.**
   <details><summary>Solution</summary>

   ```zsh
   zstyle ':completion:*' matcher-list 'm:{a-zA-Z}={A-Za-z}'
   ```
   </details>

4. **What key triggers completion?**
   <details><summary>Solution</summary>

   Tab.
   </details>

5. **Attach `git`'s completion to your alias `g`.**
   <details><summary>Solution</summary>

   ```zsh
   compdef g=git
   ```
   </details>

6. **Name the Bash builtin used to define completions.**
   <details><summary>Solution</summary>

   `complete` (with `compgen`).
   </details>

7. **Show descriptions/headers for completion groups.**
   <details><summary>Solution</summary>

   ```zsh
   zstyle ':completion:*' group-name ''
   zstyle ':completion:*:descriptions' format '%d'
   ```
   </details>

8. **Where does compinit cache its dump file?**
   <details><summary>Solution</summary>

   `~/.zcompdump` (by default).
   </details>

9. **Force completion to colorize like `ls`.**
   <details><summary>Solution</summary>

   ```zsh
   zstyle ':completion:*' list-colors ${(s.:.)LS_COLORS}
   ```
   </details>

10. **Why isn't a Bash completion script reusable in Zsh?**
    <details><summary>Solution</summary>

    They use entirely different APIs — Bash's `complete`/`compgen` vs Zsh's
    `compsys` (`compinit`/`compdef`/`zstyle`). Zsh can emulate some via
    `bashcompinit`, but it's a separate shim.
    </details>
