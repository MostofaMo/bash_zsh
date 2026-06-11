# Practice — Disk & Mount

1. **List all block devices as a tree.**
   <details><summary>Solution</summary>

   ```bash
   lsblk
   ```
   </details>

2. **Show free space on all filesystems, human-readable.**
   <details><summary>Solution</summary>

   ```bash
   df -h
   ```
   </details>

3. **Find which device the root filesystem `/` lives on.**
   <details><summary>Solution</summary>

   ```bash
   df -h / | awk 'NR==2{print $1}'
   # or: findmnt /
   ```
   </details>

4. **Write the command to mount `/dev/sdb1` at `/mnt`.**
   <details><summary>Solution</summary>

   ```bash
   sudo mount /dev/sdb1 /mnt
   ```
   </details>

5. **Write the command to unmount `/mnt`.**
   <details><summary>Solution</summary>

   ```bash
   sudo umount /mnt
   ```
   </details>

6. **Show the UUID and type of every block device.**
   <details><summary>Solution</summary>

   ```bash
   sudo blkid
   ```
   </details>

7. **Print only the lines of `/etc/fstab` that aren't comments or blank.**
   <details><summary>Solution</summary>

   ```bash
   grep -vE '^\s*(#|$)' /etc/fstab
   ```
   </details>

8. **Show inode usage (not byte usage) per filesystem.**
   <details><summary>Solution</summary>

   ```bash
   df -i
   ```
   </details>

9. **List only the mountpoints of type `tmpfs`.**
   <details><summary>Solution</summary>

   ```bash
   findmnt -t tmpfs
   # or: mount | grep tmpfs
   ```
   </details>

10. **Find the single largest partition by size from `lsblk`.**
    <details><summary>Solution</summary>

    ```bash
    lsblk -b -o NAME,SIZE,TYPE | awk '$3=="part"{print $2, $1}' | sort -nr | head -n 1
    ```
    </details>
