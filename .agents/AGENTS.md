# AGENTS.md

## Replies

- Assume beginner knowledge
- If technical term mentioned, explain it briefly
- If shorter references could cause confusion, prefer repeating explicit names

### Formatting

- Prefer numerals, e.g., `3` over `three`
- Use backticks for commands, paths, and identifiers
- Use ASCII punctuation and symbols, e.g., straight quotes
  (`"..."`, `'...'`), `<=`, and `->`

## New Markdown Files

- Before creating each Markdown file, ask where to save it
  - Offer current working directory, `/tmp/`, or user-specified path
  - For long session handoffs saved under `/tmp/`, skip asking

## Session Handoff

Hand off to fresh AI session either when

- Work remains unfinished with less than 40% of context left
- User requests handoff

1. Prepare handoff with goal, constraints, progress, checks run, blockers,
   and next step
2. Prepare initial prompt
   - For short handoffs, use handoff as initial prompt
   - For long handoffs, save handoff as Markdown file under `/tmp/`
     - In initial prompt, ask new session to read saved file and continue
3. Start new session with initial prompt in same working directory
   - Use `tmux` window next to current window
   - If possible, skip daemon mode
