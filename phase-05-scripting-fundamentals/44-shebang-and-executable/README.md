# 44 — Shebang and Executable Bit

## What it is
The **shebang** is the first line of a script: `#!` followed by the path to the
interpreter, e.g. `#!/usr/bin/env bash`. It tells the system which program should
run the file. The **executable bit** (`chmod +x`) lets you run the file directly.

## Why it matters
Without a shebang, running `./script` may use the wrong shell (or fail). Without
`+x`, `./script` is "Permission denied". Together they make a script behave like a
real command.

## Key concepts (in plain language)
- **`#!/usr/bin/env bash`** — find `bash` via PATH (portable, recommended).
- **`#!/bin/bash`** — hardcoded path (works, but less portable across systems).
- **`#!/usr/bin/env zsh`** — for Zsh scripts.
- The shebang is read only when you execute the file *directly* (`./script`);
  it's ignored when you do `bash script`.
- **`chmod +x script`** adds execute permission; then `./script` works.

## Examples
```bash
#!/usr/bin/env bash      # portable: searches PATH for bash
#!/bin/bash              # explicit path
#!/usr/bin/env zsh       # Zsh script
#!/usr/bin/env python3   # not just shells — any interpreter
chmod +x script.sh       # make runnable
./script.sh
```

## Bash vs Zsh Differences
- **Same mechanism.** Only the interpreter name changes: `bash` vs `zsh`.
- **Why `env`?** `#!/usr/bin/env bash` finds whichever `bash` is first in PATH —
  important on systems (like some macOS/BSD) where the shell lives in a different
  directory. The same reasoning applies to `zsh`.

