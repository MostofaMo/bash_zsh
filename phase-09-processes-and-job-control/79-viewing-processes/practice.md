# Practice — Viewing Processes

1. **Show a snapshot** of all processes.
   <details><summary>Solution</summary>

   ```bash
   ps aux
   ```
   </details>

2. **Find your own shell's PID.**
   <details><summary>Solution</summary>

   ```bash
   echo "$$"
   ```
   </details>

3. **Find all processes named `ssh`.**
   <details><summary>Solution</summary>

   ```bash
   pgrep -a ssh
   # or: ps -ef | grep ssh
   ```
   </details>

4. **Open a live process viewer.**
   <details><summary>Solution</summary>

   ```bash
   top      # or htop
   ```
   </details>

5. **List the top 5 CPU-consuming processes.**
   <details><summary>Solution</summary>

   ```bash
   ps -eo pid,%cpu,comm --sort=-%cpu | head -n 6
   ```
   </details>

6. **Get the PID of a specific program.**
   <details><summary>Solution</summary>

   ```bash
   pidof bash
   ```
   </details>

7. **Count the total number of processes.**
   <details><summary>Solution</summary>

   ```bash
   ps -e --no-headers | wc -l
   ```
   </details>

8. **Show a process's parent PID.**
   <details><summary>Solution</summary>

   ```bash
   ps -o pid,ppid,comm -p "$$"
   ```
   </details>

9. **What does the STAT column 'Z' mean?**
   <details><summary>Solution</summary>

   ```text
   Zombie — a finished process whose parent hasn't reaped it yet.
   ```
   </details>

10. **List the top 5 memory consumers.**
    <details><summary>Solution</summary>

    ```bash
    ps -eo pid,%mem,comm --sort=-%mem | head -n 6
    ```
    </details>
