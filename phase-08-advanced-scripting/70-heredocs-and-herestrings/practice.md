# Practice — Heredocs and Here-strings

1. **Print a 3-line message** with a heredoc.
   <details><summary>Solution</summary>

   ```bash
   cat <<EOF
   line one
   line two
   line three
   EOF
   ```
   </details>

2. **Include a variable** in a heredoc.
   <details><summary>Solution</summary>

   ```bash
   cat <<EOF
   Hello $USER
   EOF
   ```
   </details>

3. **Prevent variable expansion** in a heredoc.
   <details><summary>Solution</summary>

   ```bash
   cat <<'EOF'
   $USER stays literal
   EOF
   ```
   </details>

4. **Write a heredoc to a file.**
   <details><summary>Solution</summary>

   ```bash
   cat > config.txt <<EOF
   key=value
   EOF
   ```
   </details>

5. **Append a heredoc** to a file.
   <details><summary>Solution</summary>

   ```bash
   cat >> log.txt <<EOF
   appended block
   EOF
   ```
   </details>

6. **Strip leading tabs** so you can indent the body.
   <details><summary>Solution</summary>

   ```bash
   cat <<-EOF
   	indented with a tab, removed by <<-
   EOF
   ```
   </details>

7. **Feed a single string** to `grep` with a here-string.
   <details><summary>Solution</summary>

   ```bash
   grep -o error <<< "an error occurred"
   ```
   </details>

8. **Do math** by feeding `bc` a here-string.
   <details><summary>Solution</summary>

   ```bash
   bc <<< "scale=2; 22/7"
   ```
   </details>

9. **Split a line into variables** with `read` + here-string.
   <details><summary>Solution</summary>

   ```bash
   read -r y m d <<< "2026 06 09"
   ```
   </details>

10. **Generate an HTML snippet** with interpolated values.
    <details><summary>Solution</summary>

    ```bash
    title="Home"
    cat <<EOF
    <h1>$title</h1>
    <p>Generated $(date +%F)</p>
    EOF
    ```
    </details>
