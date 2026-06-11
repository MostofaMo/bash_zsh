# Practice — Copy, Move, Rename

1. **Copy `a.txt` to `b.txt`.**
   <details><summary>Solution</summary>

   ```bash
   cp a.txt b.txt
   ```
   </details>

2. **Rename `b.txt` to `c.txt`.**
   <details><summary>Solution</summary>

   ```bash
   mv b.txt c.txt
   ```
   </details>

3. **Copy an entire folder** `src` to `src-backup`.
   - *Hint:* folders need `-r`.
   <details><summary>Solution</summary>

   ```bash
   cp -r src src-backup
   ```
   </details>

4. **Move `report.txt` into `~/Documents`.**
   <details><summary>Solution</summary>

   ```bash
   mv report.txt ~/Documents/
   ```
   </details>

5. **Copy safely**, asking before overwriting and printing what happened.
   <details><summary>Solution</summary>

   ```bash
   cp -iv source.txt dest.txt
   ```
   </details>

6. **Copy without ever overwriting** an existing destination.
   <details><summary>Solution</summary>

   ```bash
   cp -n source.txt dest.txt
   ```
   </details>

7. **Move several files** `*.log` into a `logs/` folder.
   <details><summary>Solution</summary>

   ```bash
   mkdir -p logs
   mv *.log logs/
   ```
   </details>

8. **Rename all `.txt` files to `.md`** (do it the Bash way).
   <details><summary>Solution</summary>

   ```bash
   for f in *.txt; do mv -- "$f" "${f%.txt}.md"; done
   ```
   </details>

9. **Do the same mass-rename the Zsh way** with `zmv`.
   <details><summary>Solution</summary>

   ```bash
   autoload -U zmv
   zmv '(*).txt' '$1.md'
   ```
   </details>

10. **Make a timestamped backup** of `config.ini` before editing it.
    - *Hint:* use `$(date ...)` in the name.
    <details><summary>Solution</summary>

    ```bash
    cp config.ini "config.ini.$(date +%Y%m%d-%H%M%S).bak"
    ```
    </details>
