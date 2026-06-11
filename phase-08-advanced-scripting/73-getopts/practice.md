# Practice — getopts

1. **Write a spec** accepting `-a`, `-b`, and `-c` with an argument.
   <details><summary>Solution</summary>

   ```bash
   # "abc:" — a and b are flags, c takes an argument
   ```
   </details>

2. **Loop with getopts** over `-v`.
   <details><summary>Solution</summary>

   ```bash
   while getopts "v" opt; do case "$opt" in v) verbose=1 ;; esac; done
   ```
   </details>

3. **Read an option's argument.**
   <details><summary>Solution</summary>

   ```bash
   while getopts "o:" opt; do case "$opt" in o) out="$OPTARG" ;; esac; done
   ```
   </details>

4. **Drop parsed options** to access positional args.
   <details><summary>Solution</summary>

   ```bash
   shift $((OPTIND-1))
   echo "files: $@"
   ```
   </details>

5. **Handle an unknown option.**
   <details><summary>Solution</summary>

   ```bash
   while getopts ":v" opt; do
     case "$opt" in v) ;; \?) echo "bad: -$OPTARG"; exit 1 ;; esac
   done
   ```
   </details>

6. **Handle a missing required argument.**
   <details><summary>Solution</summary>

   ```bash
   # leading ':' in spec enables the ':' case
   case "$opt" in :) echo "-$OPTARG needs an argument" ;; esac
   ```
   </details>

7. **What is `$OPTARG`?**
   <details><summary>Solution</summary>

   ```text
   The argument supplied to the option that requires one (the letter followed by
   : in the spec).
   ```
   </details>

8. **Why reset `OPTIND`** when using getopts inside a function?
   <details><summary>Solution</summary>

   ```text
   OPTIND persists across calls; resetting it (local OPTIND=1) ensures each call
   parses from the start of its own arguments.
   ```
   </details>

9. **Does getopts handle `--long` options?**
   <details><summary>Solution</summary>

   ```text
   No — only short options. Use manual parsing, getopt(1), or Zsh's zparseopts.
   ```
   </details>

10. **Write a mini CLI** accepting `-h` (help), `-v` (verbose), `-f FILE`.
    <details><summary>Solution</summary>

    ```bash
    while getopts ":hvf:" o; do
      case "$o" in
        h) echo "usage: $0 [-v] [-f file]"; exit 0 ;;
        v) verbose=1 ;;
        f) file="$OPTARG" ;;
        \?) echo "unknown -$OPTARG" >&2; exit 1 ;;
        :)  echo "-$OPTARG needs an arg" >&2; exit 1 ;;
      esac
    done
    shift $((OPTIND-1))
    ```
    </details>
