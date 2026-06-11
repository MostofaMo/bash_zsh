# 33 — tee and xargs

## What it is
Two pipeline power tools:
- **`tee`** splits a stream: it writes to a file *and* passes the data onward, so
  you can save output and keep processing it.
- **`xargs`** builds and runs commands from a list of inputs — it turns lines of
  text (like filenames) into arguments for another command.

## Why it matters
`tee` lets you log a pipeline mid-flight or write a file that needs `sudo`.
`xargs` bridges "list of things" → "run a command on each", efficiently batching
arguments — the standard partner for `find`.

## Key concepts (in plain language)
- **`... | tee file`** — save *and* display. **`tee -a`** appends.
- **`... | tee file | next`** — log between stages.
- **`sudo tee`** trick — write to a root-owned file: `echo x | sudo tee /etc/f`.
- **`... | xargs cmd`** — append the input as arguments to `cmd`.
- **`xargs -I{} cmd {} ...`** — put each item where `{}` appears.
- **`xargs -0`** with **`find -print0`** — safely handle names with spaces.
- **`xargs -n1`**, **`-P4`** — one arg per call / run 4 in parallel.

## Examples
```bash
ls | tee files.txt | wc -l            # save list AND count it
make 2>&1 | tee build.log             # log a build live
echo "127.0.0.1 dev" | sudo tee -a /etc/hosts
echo "a b c" | xargs mkdir            # mkdir a b c
find . -name '*.tmp' -print0 | xargs -0 rm
ls *.png | xargs -I{} cp {} backup/   # copy each into backup/
```

## Bash vs Zsh Differences
**Same in both** — `tee` and `xargs` are external programs, identical regardless
of shell.

