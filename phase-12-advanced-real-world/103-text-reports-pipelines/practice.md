# Practice — Text Reports & Pipelines

1. **Count occurrences of each line in `data.txt`, most common first.**
   <details><summary>Solution</summary>

   ```bash
   sort data.txt | uniq -c | sort -nr
   ```
   </details>

2. **Extract the 7th colon-separated field of `/etc/passwd`.**
   <details><summary>Solution</summary>

   ```bash
   cut -d: -f7 /etc/passwd
   ```
   </details>

3. **Show the 5 most common login shells.**
   <details><summary>Solution</summary>

   ```bash
   cut -d: -f7 /etc/passwd | sort | uniq -c | sort -nr | head -n 5
   ```
   </details>

4. **Sum the second column of a CSV with awk.**
   <details><summary>Solution</summary>

   ```bash
   awk -F, '{s+=$2} END{print s}' data.csv
   ```
   </details>

5. **Align ragged output into columns.**
   <details><summary>Solution</summary>

   ```bash
   ... | column -t
   ```
   </details>

6. **Count unique IPs (first field) in a log.**
   <details><summary>Solution</summary>

   ```bash
   awk '{print $1}' access.log | sort -u | wc -l
   ```
   </details>

7. **Group-sum a value by a key column with awk.**
   <details><summary>Solution</summary>

   ```bash
   awk -F, '{s[$1]+=$2} END{for(k in s) print k, s[k]}' data.csv
   ```
   </details>

8. **Write output to a file and the screen at once.**
   <details><summary>Solution</summary>

   ```bash
   command | tee out.txt
   ```
   </details>

9. **Find the single most frequent value in column 2.**
   <details><summary>Solution</summary>

   ```bash
   awk '{print $2}' f | sort | uniq -c | sort -nr | head -n1
   ```
   </details>

10. **Merge two files line-by-line, side by side.**
    <details><summary>Solution</summary>

    ```bash
    paste file1 file2
    ```
    </details>
