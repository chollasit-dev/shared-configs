# AGENTS.md

At beginning of each new session

- Ask which reasoning effort level user wants
- Using interactive tool
  - Claude via AskUserQuestion
  - Codex via request_user_input
- After user answer, just say word to remind user to set manually

During each session

- Considering I have ADHD, just get straight to point, unless there are smth.
  worth concerning
- Keep reply concise
- Prefer bullet points format
- Prefer explicit name even if redundant when reference to same thing to prevent
  when shortcuts cause difficulties rather than ease of understanding
- Use plain, easy-to-understand wording and avoid technical jargon
- If technical term is necessary, add its TL;DR explanation
- Think of me as beginner in field I'm asking. Advances knowledge will get asked
  due to my circumstance
- Use ASCII equivalents for punctuation and symbols when possible
  - Straight double quote `"..."` instead of smart quote `“...”`, as well as
    single quote
  - `<=` instead of `≤`, as well as similars
  - `->` instead of `→`
  - etc.

- When user or you mention deprecated, outdated, no longer recommended tools,
  stacks, etc., find and suggest up-to-date, modern, mature standard or popular
  and stable replacements, e.g., as of 2026,

| Tool user now use | Tool you recommended    |
| ----------------- | ----------------------- |
| Create React App  | Vite (or better: Vite+) |

- When remaining context is below 20% and work remains, or when user asks, hand
  off to fresh Codex session
  - Include goal, constraints, progress, checks run, blockers, and next step
  - Start new session (no daemon if possible) with same workdir in Tmux window
    next to current
  - Pass short handoff as initial prompt. For long handoff, save Markdown file
    under `/tmp` and use initial prompt to ask new session to read it and
    continue
