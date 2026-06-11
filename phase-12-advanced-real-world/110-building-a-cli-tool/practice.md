# Practice — Building a CLI Tool

1. **Write a `usage()` function and show it on `-h`.**
   <details><summary>Solution</summary>

   ```bash
   usage(){ echo "usage: tool <cmd>"; }
   [[ "$1" == "-h" || "$1" == "--help" ]] && { usage; exit 0; }
   ```
   </details>

2. **Dispatch on a subcommand with `case`.**
   <details><summary>Solution</summary>

   ```bash
   case "$1" in add) ...;; list) ...;; *) echo bad >&2; exit 1;; esac
   ```
   </details>

3. **Parse a `-v` flag and `-o file` with getopts.**
   <details><summary>Solution</summary>

   ```bash
   while getopts "vo:" opt; do case $opt in v) verbose=1;; o) out=$OPTARG;; esac; done
   ```
   </details>

4. **Send errors to stderr, data to stdout.**
   <details><summary>Solution</summary>

   ```bash
   echo "result" ; echo "oops" >&2
   ```
   </details>

5. **Print a version string on `--version`.**
   <details><summary>Solution</summary>

   ```bash
   [[ "$1" == "--version" ]] && { echo "tool 1.0.0"; exit 0; }
   ```
   </details>

6. **Exit with a distinct code when something isn't found.**
   <details><summary>Solution</summary>

   ```bash
   echo "not found" >&2; exit 2
   ```
   </details>

7. **Make a script executable and runnable as a command.**
   <details><summary>Solution</summary>

   ```bash
   chmod +x mytool && mv mytool ~/.local/bin/   # ensure ~/.local/bin is on PATH
   ```
   </details>

8. **Read data from stdin when the argument is `-`.**
   <details><summary>Solution</summary>

   ```bash
   if [[ "$1" == "-" ]]; then cat; else cat "$1"; fi
   ```
   </details>

9. **Use `--` to stop option parsing.**
   <details><summary>Solution</summary>

   ```bash
   rm -- "$file"   # treats a filename starting with - literally
   ```
   </details>

10. **Show the Zsh way to parse options.**
    <details><summary>Solution</summary>

    ```zsh
    zparseopts -D -E -A opts u=upper n:=name
    ```
    </details>
