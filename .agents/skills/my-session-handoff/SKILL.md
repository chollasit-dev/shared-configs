---
name: my-session-handoff
description: >-
  If user requests handoff or if work remains unfinished and less than 40%
  of context remains, hand off work to new AI session in `tmux`
---
# Session Handoff

1. Summarize goal, constraints, progress, checks run, blockers, and next step
   for new AI session
2. Prepare initial prompt
   - For short handoffs, use summary as initial prompt
   - For long handoffs, save summary as Markdown file under `/tmp/`
     - In initial prompt, include file path and ask new AI session to read
       file and continue work
3. Start new AI session with initial prompt in same working directory
   - Use `tmux` window next to current window
   - If possible, skip daemon mode
4. Verify new AI session started and received initial prompt
