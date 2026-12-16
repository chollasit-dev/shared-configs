---
name: my-shell-hist-cleanup
description: >-
  Use on request to clean up shell history. Remove syntactically invalid,
  clearly mistyped, or clearly abandoned commands. Keep newest copy of each
  remaining command per shell
---
# Clean up command history separately for each shell

1. Review commands using shell's syntax and history format
   - Do not run saved commands
   - Keep ambiguous entries, e.g., commands that might rely on aliases,
     functions, or tools currently unavailable
2. Remove syntactically invalid or clearly mistyped commands
3. Only if a nearby later entry clearly completes or corrects an abandoned
   shorter entry, remove shorter entry and keep later entry
   - Do not infer abandonment from shared prefix alone
4. For each remaining command, keep only newest entry
   - When comparing entries, ignore timestamps
   - Only if behavior stays unchanged in that shell, ignore formatting differences
5. Keep each history file's original format
   - Preserve timestamps, order, and multiline formatting of remaining entries
