# Practice — System Info

1. **Print the kernel name only.**
   <details><summary>Solution</summary>

   ```bash
   uname -s
   ```
   </details>

2. **Print the machine architecture (e.g. x86_64).**
   <details><summary>Solution</summary>

   ```bash
   uname -m
   ```
   </details>

3. **Show how long the system has been up.**
   <details><summary>Solution</summary>

   ```bash
   uptime
   ```
   </details>

4. **Extract just the `PRETTY_NAME` from /etc/os-release.**
   <details><summary>Solution</summary>

   ```bash
   . /etc/os-release; echo "$PRETTY_NAME"
   # or: grep PRETTY_NAME /etc/os-release
   ```
   </details>

5. **Print the number of CPU cores.**
   <details><summary>Solution</summary>

   ```bash
   nproc
   ```
   </details>

6. **Show free and used memory in human-readable units.**
   <details><summary>Solution</summary>

   ```bash
   free -h
   ```
   </details>

7. **Print today's date as `YYY/MM/DD`.**
   <details><summary>Solution</summary>

   ```bash
   date "+%Y/%m/%d"
   ```
   </details>

8. **Branch in a script: print "linux" or "other" based on `$OSTYPE`.**
   <details><summary>Solution</summary>

   ```bash
   case "$OSTYPE" in
     linux*) echo linux ;;
     *)      echo other ;;
   esac
   ```
   </details>

9. **Print the load average for the last 1 minute only.** (hint: `uptime` output, or `/proc/loadavg`)
   <details><summary>Solution</summary>

   ```bash
   cut -d' ' -f1 /proc/loadavg
   # or: uptime | awk -F'load average:' '{print $2}' | cut -d, -f1
   ```
   </details>

10. **Write a one-liner that prints `name: <os> arch: <arch>`.**
    <details><summary>Solution</summary>

    ```bash
    printf 'name: %s arch: %s\n' "$(uname -s)" "$(uname -m)"
    ```
    </details>
