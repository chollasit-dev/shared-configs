---
name: my-shell-hist-cleanup
description: >-
  When user asks to clean up shell history, remove clearly mistyped,
  syntactically invalid, or clearly abandoned commands and keep newest
  copy of each remaining command per shell
---
# Shell History Cleanup

Clean up each shell's history separately

1. Review entries using shell's syntax and history format
   - Do not run recorded commands
   - Keep ambiguous entries, e.g., commands that may rely on aliases,
     functions, or currently unavailable tools
2. Remove clearly mistyped or syntactically invalid commands
3. Only if nearby later entry clearly completes or corrects an abandoned
   shorter entry, remove shorter entry and keep later entry
   - Do not infer abandonment from shared prefix alone
4. Keep only newest entry for each remaining command
   - While comparing commands, ignore timestamps
   - Only if formatting differences leave command behavior unchanged in
     that shell, ignore those differences
5. Keep each history file's format
   - For remaining entries, keep original timestamps, order, and multiline
     formatting
