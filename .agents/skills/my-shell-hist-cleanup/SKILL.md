---
name: my-shell-hist-cleanup
description: >-
  When user asks to clean up shell history, remove clearly mistyped or
  syntactically invalid commands
---
# Shell History Cleanup

- Do not execute history entries to check whether they work
- Remove clearly mistyped or syntactically invalid commands from
  shell history files, e.g., `~/.bash_history`, `~/.zsh_history`
  - Keep ambiguous entries, e.g., commands that may rely on aliases,
    functions, or currently unavailable tools
- Preserve history format and multiline entries
