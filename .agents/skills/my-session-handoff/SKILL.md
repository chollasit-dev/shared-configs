---
name: my-session-handoff
description: >-
  Use to transfer ongoing work to a new Codex session in an adjacent
  `tmux` window, with an optional focus for the next session
arguments:
  - focus
argument-hint: "[<next-session-focus>]"
---
# Session handoff

1. Create handoff document using [Matt Pocock's handoff process](~/.agents/skills/handoff/SKILL.md)
   - If user supplies `focus`, tailor document to that focus
2. Open a new `tmux` window next to the current window in the same working directory
3. In the new window, run `codex --no-daemon`
4. In the initial prompt, include the absolute path to the handoff document
   and ask Codex to read it and continue work
