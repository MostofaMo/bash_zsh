# Practice — case Statements

1. **Match `$1`** against `yes` / `no` / default.
   <details><summary>Solution</summary>

   ```bash
   case "$1" in
     yes) echo affirmative ;;
     no)  echo negative ;;
     *)   echo "unclear" ;;
   esac
   ```
   </details>

2. **Dispatch start/stop/restart.**
   <details><summary>Solution</summary>

   ```bash
   case "$1" in
     start) echo go ;; stop) echo halt ;; restart) echo cycle ;;
     *) echo "usage: start|stop|restart" ;;
   esac
   ```
   </details>

3. **Match multiple patterns** in one branch.
   <details><summary>Solution</summary>

   ```bash
   case "$x" in
     a|b|c) echo "abc" ;;
     *) echo other ;;
   esac
   ```
   </details>

4. **Classify a file by extension.**
   <details><summary>Solution</summary>

   ```bash
   case "$f" in
     *.jpg|*.png) echo image ;;
     *.txt) echo text ;;
     *) echo unknown ;;
   esac
   ```
   </details>

5. **What ends each branch?**
   <details><summary>Solution</summary>

   ```text
   ;; (double semicolon). The whole statement is closed by `esac`.
   ```
   </details>

6. **Are case patterns regex or glob?**
   <details><summary>Solution</summary>

   ```text
   Glob patterns (* ? [...]), not regular expressions.
   ```
   </details>

7. **Match any single digit** with a character class.
   <details><summary>Solution</summary>

   ```bash
   case "$c" in
     [0-9]) echo "a digit" ;;
     *) echo "not a digit" ;;
   esac
   ```
   </details>

8. **Case-insensitive** match of `quit`/`QUIT`.
   <details><summary>Solution</summary>

   ```bash
   case "$cmd" in
     [Qq][Uu][Ii][Tt]) echo "quitting" ;;
     *) : ;;
   esac
   # Bash alt: shopt -s nocasematch; case "$cmd" in quit) ... ;; esac
   ```
   </details>

9. **Provide a catch-all** default that prints usage.
   <details><summary>Solution</summary>

   ```bash
   *) echo "Usage: $0 {option}" ; exit 1 ;;
   ```
   </details>

10. **Rewrite an `if/elif`** chain for HTTP codes (2xx/3xx/4xx/5xx) as a `case`.
    <details><summary>Solution</summary>

    ```bash
    case "$code" in
      2*) echo success ;;
      3*) echo redirect ;;
      4*) echo "client error" ;;
      5*) echo "server error" ;;
      *)  echo "unknown" ;;
    esac
    ```
    </details>
