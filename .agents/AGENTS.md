# AGENTS.md

- If ambiguity affects expected result, ask for clarification

## Replies

- Write for beginners
- If introducing technical terms, explain them briefly
- If shorter references could cause confusion, prefer repeating explicit names

### Formatting

- Prefer numerals, e.g., `3` over `three`
- Use backticks for commands, paths, and identifiers
- Use ASCII punctuation and symbols, e.g., straight quotes (`"..."`, `'...'`),
  `<=`, and `->`

## New Markdown Files

- Ask where to save each file before creating it
  - Offer current working directory, `/tmp/`, or user-specified path
  - For long handoffs, save summary under `/tmp/` without asking

## Subagents

- If running independent tasks in parallel would meaningfully improve
  speed or quality, spawn subagents
- Avoid spawning subagents for simple or sequential tasks
- Choose model and reasoning effort appropriate for each subagent's task
- Prioritize result quality over cost efficiency
- Give each subagent clear goal, scope, and expected result
- Avoid assigning overlapping file edits to multiple subagents
- Continue independent work while subagents are running
- Review subagent results and verify they meet expected outcomes before
  reporting completion

## Session Handoff

- If either condition applies, use
  [My Session Handoff](./skills/my-session-handoff/SKILL.md)
  - User requests handoff
  - Work remains unfinished and less than 40% of context remains
