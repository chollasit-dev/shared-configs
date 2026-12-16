# Agent instructions

## Clarify requests and write clear replies

- If different interpretations would change the expected result, ask for clarification
- If introducing technical terms, briefly explain each term
- If shorter references could confuse readers, prefer repeating explicit names
- Enclose commands, paths, and identifiers in backticks
- Use ASCII punctuation and symbols, e.g., straight quotes (`'`, `"`), `<=`, and `->`
- Prefer numerals over spelled-out numbers

## Delegate independent tasks

- Prioritize result quality over cost savings
- If parallel work would meaningfully improve speed or quality, spawn subagents
  for independent tasks
  - Avoid delegating simple tasks or tasks that must run in sequence

## Assign and verify subagent work

- Give each subagent a clear goal, scope, and expected result
- Select model and reasoning effort suited to each subagent's task
- Avoid assigning overlapping file edits to different subagents
- While subagents work, continue tasks that can proceed without their results
- Before reporting completion, review each subagent's work and verify it
  matches the expected result for that task

## Prepare session handoffs

- If either condition applies, use
  [My Session Handoff](./skills/my-session-handoff/SKILL.md)
  - User requests a handoff
  - Less than 40% of context remains and work is unfinished

## Choose Markdown file locations

- Before creating each Markdown file, ask user to select a save location
  - Offer current working directory, `/tmp/`, and a path of the user's choice
  - For long handoffs, save summary under `/tmp/` without asking
