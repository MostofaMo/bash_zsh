# Practice — Combining sed, awk & grep

1. **Print only lines containing "ERROR".**
   <details><summary>Solution</summary>

   ```bash
   grep ERROR file
   ```
   </details>

2. **Count lines NOT containing "ok".**
   <details><summary>Solution</summary>

   ```bash
   grep -vc ok file
   ```
   </details>

3. **Replace every "foo" with "bar" in a stream.**
   <details><summary>Solution</summary>

   ```bash
   sed 's/foo/bar/g' file
   ```
   </details>

4. **Print only lines 10–20 of a file.**
   <details><summary>Solution</summary>

   ```bash
   sed -n '10,20p' file
   ```
   </details>

5. **Print the 3rd whitespace-separated field of each line.**
   <details><summary>Solution</summary>

   ```bash
   awk '{print $3}' file
   ```
   </details>

6. **Print usernames (field 1) of accounts with UID ≥ 1000.**
   <details><summary>Solution</summary>

   ```bash
   awk -F: '$3>=1000{print $1}' /etc/passwd
   ```
   </details>

7. **Sum all integers appearing in a file.**
   <details><summary>Solution</summary>

   ```bash
   grep -oE '[0-9]+' file | awk '{s+=$1} END{print s}'
   ```
   </details>

8. **Delete blank lines from a file (to stdout).**
   <details><summary>Solution</summary>

   ```bash
   sed '/^$/d' file
   # or: grep -v '^$' file
   ```
   </details>

9. **Find the top error message in a log, with count.**
   <details><summary>Solution</summary>

   ```bash
   grep ERROR log | sort | uniq -c | sort -nr | head -n1
   ```
   </details>

10. **In-place replace (GNU sed) "v1" with "v2" in `config`.**
    <details><summary>Solution</summary>

    ```bash
    sed -i 's/v1/v2/g' config     # macOS/BSD: sed -i '' 's/v1/v2/g' config
    ```
    </details>
