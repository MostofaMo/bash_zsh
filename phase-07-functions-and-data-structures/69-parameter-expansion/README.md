# 69 — Parameter Expansion (Defaults & Tricks)

## What it is
The full toolbox of `${...}` forms for handling variables: defaults for unset
values, required-value errors, conditional substitution, length, and indirection.
This generalizes topic 68's string tricks into the complete set.

## Why it matters
Robust scripts must cope with missing or empty variables gracefully. Parameter
expansion lets you supply defaults, enforce requirements, and transform values —
concisely and without extra processes.

## Key concepts (in plain language)
- **`${var:-default}`** — use `default` if `var` is unset/empty (doesn't assign).
- **`${var:=default}`** — same, but also **assigns** `default` to `var`.
- **`${var:?message}`** — error out with `message` if unset/empty.
- **`${var:+alt}`** — use `alt` only if `var` IS set (else empty).
- **`${#var}`** — length. **`${var:offset:len}`** — substring.
- **`${!ref}`** — indirect: value of the variable *named by* `$ref` (Bash).
- The `:` makes the test treat empty as unset; without `:` only truly-unset matches.

## Examples
```bash
echo "Hello, ${1:-world}"        # default if no arg
: "${CONFIG:=/etc/app.conf}"     # assign a default
: "${API_KEY:?must be set}"      # required
log_level=${DEBUG:+verbose}      # 'verbose' only if DEBUG set
echo "${#PATH}"                  # length of PATH
```

## Bash vs Zsh Differences
- **`:-`, `:=`, `:?`, `:+`, `${#x}`, substrings** — identical in both.
- **Indirection:** Bash uses `${!ref}`; **Zsh** uses `${(P)ref}`. Same idea,
  different flag.
- Zsh adds many expansion **flags** (`${(U)x}`, `${(L)x}`, `${(s::)x}`, `${(j::)x}`,
  `${(f)x}`) for case/split/join — extra power Bash lacks (Bash uses `^^`/`,,`,
  `read`/`IFS`).

