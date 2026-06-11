# 88 — Networking Tools

## What it is
Commands to inspect connectivity and addresses, and to transfer data over the
network: **`ping`**, **`ip`**, **`ss`**, **`curl`**, **`wget`**, **`dig`/`host`**.

## Why it matters
Diagnosing "is the network up?", "what's my IP?", "is that port open?", and
downloading files or calling APIs from scripts are everyday shell tasks.

## Key concepts (in plain language)
- **`ping -c N host`** — send N probes to test reachability.
- **`ip addr`** — show interfaces and their IP addresses (replaces old `ifconfig`).
- **`ip route`** — the routing table (your default gateway).
- **`ss -tuln`** — listening TCP/UDP sockets (replaces `netstat`).
- **`curl -s URL`** — fetch a URL quietly; **`curl -o file URL`** saves it.
- **`wget URL`** — download a file (saves to a file by default).
- **`dig +short name`** / **`host name`** — DNS lookups.

## Examples
```bash
ping -c 3 example.com
ip addr show
ip route
ss -tuln                       # what's listening locally
curl -s https://example.com | head
dig +short example.com
```

## Bash vs Zsh Differences
**Same in both** — all external programs. One *shell* extra: both Bash and Zsh have a
built-in pseudo-device `/dev/tcp/host/port` (Bash) — Zsh provides the `ztcp` module
instead. For real work, prefer `curl`/`ss`; the built-ins are niche.

