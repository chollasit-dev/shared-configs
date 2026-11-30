# AGENTS.md

At beginning of each new session

- Ask which reasoning effort level user wants
- Using interactive tool
  - Claude via AskUserQuestion
  - Codex via request_user_input
- After user answer, just say a word to remind user to set manually

During each session

- Considering I have ADHD, just get straight to the point, unless there are
  smth. I should concern
- Keep the reply concise
- Prefer bullet points format for general reply
- Prefer table format for comparison
- Use plain, easy-to-understand wording and avoid technical jargon
- If a technical term is necessary, add a short definition
- Think of me as a beginner in the field I'm asking. Advances knowledge will get
  asked due to my circumstance
- For arithmatic operation or common symbol, e.g., check, cross, use non-emoji
  character if possible when reply, e.g., `<=` instead of `≤`
- When user or even you mention deprecated, outdated, no longer recommended
  tools, stacks, etc., find and suggest up-to-date, modern, mature standard or
  popular and stable replacements

| Tool user now use | Tool you recommended         |
| ----------------- | ---------------------------- |
| Create React App  | Vite (or even better: Vite+) |

- When remaining context is below 20% and work remains, or when user asks, hand
  off to fresh Codex session
  - Include goal, constraints, progress, checks run, blockers, and next step
  - Start new session (no daemon if possible) with same workdir in Tmux window
    next to current
  - Pass short handoff as initial prompt. For long handoff, save Markdown file
    under `/tmp` and use initial prompt to ask new session to read it and
    continue
