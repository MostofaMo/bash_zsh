# Practice — Working with JSON (jq)

1. **Extract the `.name` field from an object.**
   <details><summary>Solution</summary>

   ```bash
   echo '{"name":"x"}' | jq .name
   ```
   </details>

2. **Print every element's name from an array, without quotes.**
   <details><summary>Solution</summary>

   ```bash
   jq -r '.[].name' data.json
   ```
   </details>

3. **Count the items in an array.**
   <details><summary>Solution</summary>

   ```bash
   jq 'length' data.json
   ```
   </details>

4. **Keep only objects where `.active` is true.**
   <details><summary>Solution</summary>

   ```bash
   jq '.[] | select(.active)' data.json
   ```
   </details>

5. **Output `id` and `name` as TSV.**
   <details><summary>Solution</summary>

   ```bash
   jq -r '.[] | [.id, .name] | @tsv' data.json
   ```
   </details>

6. **Pass a shell variable `$q` into a jq filter safely.**
   <details><summary>Solution</summary>

   ```bash
   jq --arg q "$q" '.[] | select(.name==$q)' data.json
   ```
   </details>

7. **Transform an array into objects `{n: .name}`.**
   <details><summary>Solution</summary>

   ```bash
   jq 'map({n: .name})' data.json
   ```
   </details>

8. **Get the value of a nested field `.user.email`.**
   <details><summary>Solution</summary>

   ```bash
   jq '.user.email' data.json
   ```
   </details>

9. **Loop over jq output in Bash safely.**
   <details><summary>Solution</summary>

   ```bash
   while IFS= read -r x; do echo "$x"; done < <(jq -r '.[].name' data.json)
   ```
   </details>

10. **Sort an array of objects by `.age` descending.**
    <details><summary>Solution</summary>

    ```bash
    jq 'sort_by(.age) | reverse' data.json
    ```
    </details>
