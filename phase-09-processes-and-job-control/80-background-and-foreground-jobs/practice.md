# Practice — Background and Foreground Jobs

1. **Run a command in the background.**
   <details><summary>Solution</summary>

   ```bash
   sleep 60 &
   ```
   </details>

2. **List the current jobs.**
   <details><summary>Solution</summary>

   ```bash
   jobs
   ```
   </details>

3. **Bring job 1 to the foreground.**
   <details><summary>Solution</summary>

   ```bash
   fg %1
   ```
   </details>

4. **Suspend the current foreground job.**
   <details><summary>Solution</summary>

   ```text
   Press Ctrl+Z.
   ```
   </details>

5. **Resume a suspended job in the background.**
   <details><summary>Solution</summary>

   ```bash
   bg %1
   ```
   </details>

6. **Get the PID of the last background job.**
   <details><summary>Solution</summary>

   ```bash
   sleep 10 &
   echo "$!"
   ```
   </details>

7. **Wait for all background jobs to finish.**
   <details><summary>Solution</summary>

   ```bash
   wait
   ```
   </details>

8. **Kill a background job by job number.**
   <details><summary>Solution</summary>

   ```bash
   kill %1
   ```
   </details>

9. **Start 3 jobs in parallel and wait for all.**
   <details><summary>Solution</summary>

   ```bash
   task1 & task2 & task3 &
   wait
   ```
   </details>

10. **Run a job in the background and capture its exit status** after `wait`.
    <details><summary>Solution</summary>

    ```bash
    long_task & pid=$!
    wait "$pid"; echo "exit status: $?"
    ```
    </details>
