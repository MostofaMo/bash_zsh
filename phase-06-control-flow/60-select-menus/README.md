# 60 — select Menus

## What it is
**`select`** builds a simple numbered text menu from a list and loops until you
break out. The shell prints the options, shows a prompt (`PS3`), reads the user's
number, and sets your variable to the chosen item.

## Why it matters
It's the quickest way to add an interactive menu to a script without manually
printing options and validating input.

## Key concepts (in plain language)
- Structure:
  ```bash
  select choice in opt1 opt2 opt3; do
    ... use "$choice" ...
    break        # without break it loops forever
  done
  ```
- `PS3` sets the prompt text shown to the user.
- `$REPLY` holds the raw number the user typed.
- Invalid input sets `choice` to empty — handle it with a `case` and re-prompt.
- Almost always pair with `case` inside the loop.

## Examples
```bash
PS3="Pick a fruit: "
select f in apple banana cherry quit; do
  case "$f" in
    apple|banana|cherry) echo "you chose $f" ;;
    quit) break ;;
    *) echo "invalid: $REPLY" ;;
  esac
done
```

## Bash vs Zsh Differences
- **`select` exists in both** with the same basic behavior and `PS3`/`$REPLY`.
- Minor cosmetic/edge differences exist (how the menu column layout and EOF are
  handled), but for everyday menus the syntax and usage are the same.

