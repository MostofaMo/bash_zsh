# Practice — Compression and Archives

1. **Create a gzip archive** of folder `data/`.
   <details><summary>Solution</summary>

   ```bash
   tar -czf data.tar.gz data/
   ```
   </details>

2. **List what's inside** an archive without extracting.
   <details><summary>Solution</summary>

   ```bash
   tar -tzf data.tar.gz
   ```
   </details>

3. **Extract an archive** into the current directory.
   <details><summary>Solution</summary>

   ```bash
   tar -xzf data.tar.gz
   ```
   </details>

4. **Extract into a specific folder** `/tmp/out`.
   <details><summary>Solution</summary>

   ```bash
   mkdir -p /tmp/out && tar -xzf data.tar.gz -C /tmp/out
   ```
   </details>

5. **What do the flags in `tar -czf` mean?**
   <details><summary>Solution</summary>

   ```text
   c = create, z = gzip compress, f = the archive filename follows.
   ```
   </details>

6. **Create an `xz`-compressed archive** (smaller).
   <details><summary>Solution</summary>

   ```bash
   tar -cJf data.tar.xz data/
   ```
   </details>

7. **Compress a single file** with gzip, then decompress it.
   <details><summary>Solution</summary>

   ```bash
   gzip report.csv        # -> report.csv.gz
   gunzip report.csv.gz   # back to report.csv
   ```
   </details>

8. **Create a `.zip`** of a folder (cross-platform friendly).
   <details><summary>Solution</summary>

   ```bash
   zip -r project.zip project/
   ```
   </details>

9. **Unzip an archive** into a folder named `restored`.
   <details><summary>Solution</summary>

   ```bash
   unzip project.zip -d restored
   ```
   </details>

10. **Add verbose output** to watch files as a tar is created.
    <details><summary>Solution</summary>

    ```bash
    tar -czvf backup.tar.gz mydir/   # the 'v' prints each file
    ```
    </details>
