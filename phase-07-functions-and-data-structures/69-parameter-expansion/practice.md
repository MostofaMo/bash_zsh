# Practice — Parameter Expansion

1. **Use a default** if `$EDITOR` is unset.
   <details><summary>Solution</summary>

   ```bash
   echo "${EDITOR:-nano}"
   ```
   </details>

2. **Assign a default** to `WORKDIR` if unset.
   <details><summary>Solution</summary>

   ```bash
   : "${WORKDIR:=/tmp}"
   ```
   </details>

3. **Error if a required var is missing.**
   <details><summary>Solution</summary>

   ```bash
   : "${API_KEY:?API_KEY must be set}"
   ```
   </details>

4. **Use an alternate value** only when a flag is set.
   <details><summary>Solution</summary>

   ```bash
   opts="${VERBOSE:+--verbose}"
   ```
   </details>

5. **Difference between `${v-d}` and `${v:-d}`?**
   <details><summary>Solution</summary>

   ```text
   Without the colon, the default applies only when v is UNSET. With the colon
   (:-), it also applies when v is set but EMPTY.
   ```
   </details>

6. **Get a string's length.**
   <details><summary>Solution</summary>

   ```bash
   echo "${#s}"
   ```
   </details>

7. **Provide defaults for a host/port config** in two lines.
   <details><summary>Solution</summary>

   ```bash
   HOST=${HOST:-localhost}
   PORT=${PORT:-3000}
   ```
   </details>

8. **Indirectly read a variable** whose name is in `$ref`.
   <details><summary>Solution</summary>

   ```bash
   echo "${!ref}"      # Bash
   echo "${(P)ref}"    # Zsh
   ```
   </details>

9. **Set `LEVEL` to "debug" if `DEBUG` is set, else "info".**
   <details><summary>Solution</summary>

   ```bash
   LEVEL=${DEBUG:+debug}; LEVEL=${LEVEL:-info}
   ```
   </details>

10. **Validate and default an argument** in a function (required name, optional greeting).
    <details><summary>Solution</summary>

    ```bash
    greet() {
      local name="${1:?name required}"
      local hi="${2:-Hello}"
      echo "$hi, $name"
    }
    greet Sam            # Hello, Sam
    greet Sam Hi         # Hi, Sam
    ```
    </details>
