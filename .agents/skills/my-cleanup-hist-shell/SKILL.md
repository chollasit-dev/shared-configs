---
name: my-cleanup-hist-shell
description: >-
  Use on request to clean shell history, correct formatting, remove
  invalid, clearly mistyped, or clearly abandoned commands, and keep
  only the newest copy of each remaining command per shell
---
# Shell history cleanup

For each shell, review history separately using its syntax and history format.

1. Remove syntactically invalid or clearly mistyped commands
2. Correct unnecessary spacing and other formatting issues without
   changing command meaning
3. Only if a nearby later command clearly completes or corrects an
   abandoned shorter command, remove the shorter command and keep
   the later command
4. For each remaining command, keep only its newest entry
