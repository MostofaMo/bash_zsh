# Practice — Networking Tools

1. **Send 3 pings to `127.0.0.1`.**
   <details><summary>Solution</summary>

   ```bash
   ping -c 3 127.0.0.1
   ```
   </details>

2. **Show all your IP addresses.**
   <details><summary>Solution</summary>

   ```bash
   ip addr show
   ```
   </details>

3. **Find your default gateway.**
   <details><summary>Solution</summary>

   ```bash
   ip route | awk '/default/{print $3}'
   ```
   </details>

4. **List all listening TCP ports.**
   <details><summary>Solution</summary>

   ```bash
   ss -tln
   ```
   </details>

5. **Download a URL to a file named `page.html`.**
   <details><summary>Solution</summary>

   ```bash
   curl -o page.html https://example.com
   # or: wget -O page.html https://example.com
   ```
   </details>

6. **Fetch a URL and print only the HTTP status code.**
   <details><summary>Solution</summary>

   ```bash
   curl -s -o /dev/null -w '%{http_code}\n' https://example.com
   ```
   </details>

7. **Resolve `example.com` to an IP (short output).**
   <details><summary>Solution</summary>

   ```bash
   dig +short example.com
   # or: host example.com
   ```
   </details>

8. **Check whether `curl` is installed, printing yes/no.**
   <details><summary>Solution</summary>

   ```bash
   command -v curl >/dev/null && echo yes || echo no
   ```
   </details>

9. **Count how many sockets are in the LISTEN state.**
   <details><summary>Solution</summary>

   ```bash
   ss -tln | grep -c LISTEN
   ```
   </details>

10. **POST JSON `{"a":1}` to an endpoint with curl (write the command).**
    <details><summary>Solution</summary>

    ```bash
    curl -s -X POST -H 'Content-Type: application/json' \
         -d '{"a":1}' https://httpbin.org/post
    ```
    </details>
