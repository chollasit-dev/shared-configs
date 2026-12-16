# AGENTS.md

## Session Start

- Ask which reasoning effort level user wants at start of each session
  - Use `AskUserQuestion` in Claude
  - Use `request_user_input` in Codex
- Give only one-word reminder to set reasoning effort manually after user answers

## Replies

- Get straight to point unless something needs attention
- Keep replies concise
- Prefer bullet points
- Prefer repeating explicit names if shorter references could cause confusion
- Assume beginner knowledge unless user asks for advanced details
- Use plain language
- Avoid jargon
  - Give brief explanation if technical term is necessary
- Use ASCII punctuation and symbols when possible, e.g., straight quotes
  (`"..."`, `'...'`), `<=`, and `->`

## Tool Recommendations

- Find and suggest current, mature, stable replacements if user or assistant
  mentions deprecated, outdated, or no longer recommended tools or stacks
  - Choose standard or widely used replacements

## GitHub

- Use only `gh` CLI for GitHub
- Do not use GitHub MCP

## New Markdown Files

- Ask where to save each new Markdown file
  - Offer current working directory, `/tmp/`, or path user specifies
  - Skip asking for long session handoffs saved under `/tmp/`

## Session Handoff

- Hand off to fresh AI session if user asks or if less than 40% of context
  remains with work unfinished
- Prepare handoff with goal, constraints, progress, checks run, blockers,
  and next step
  - Save long handoffs as Markdown files under `/tmp/`
- Start new session in same working directory in `tmux` window next to
  current one
  - Skip daemon mode if possible
  - Pass short handoffs as initial prompt
  - For long handoffs, use initial prompt to ask new session to read saved
    file and continue
