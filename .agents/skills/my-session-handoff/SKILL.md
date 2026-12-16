---
name: my-session-handoff
description: >-
  Use to hand off ongoing work to a new Codex session in a neighboring
  `tmux` window
---
# Resume work in a new Codex session

1. Follow [Matt Pocock's session handoff process](~/.agents/skills/handoff/SKILL.md)
2. In the same working directory, open a new `tmux` window next to current window
3. In that window, run `codex --no-daemon`
   - In initial prompt, provide absolute path to handoff document and ask
     Codex to read it and continue work
