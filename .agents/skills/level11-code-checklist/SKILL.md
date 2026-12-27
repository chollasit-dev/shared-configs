---
name: level11-code-checklist
description: >-
  Use before opening a Level11 PR or when user requests code review.
  Run applicable repository checks and review Level11 changes for coding
  standards, module and layer boundaries, shared contracts, Go Ent queries,
  and rendered message layout and readability
---
# Level11 code checklist

## Repository checks

- From Level11 repository root, run applicable checks in `AGENTS.md` and
  review diff against `CODING_STANDARDS.md`

## Dependencies and contracts

- Review dependencies that cross module or layer boundaries, e.g., imported
  functions, components, types, and constants
- If another module owns data or behavior, use its public interfaces
- Keep implementation details within owning module or layer
- Only when consumers should share behavior or a contract, reuse shared code
- At module or layer boundaries, map between shared and local representations
- After editing representations, verify behavior and shared contracts

## Go Ent queries

- When loading related nodes, do not run unnecessary SQL queries
  - If unnecessary queries persist, try a manual SQL query and scan first

## Message layout and readability

- Trace longer messages to where users see them, e.g., API warnings,
  Ant Design inline validation errors, and logs in tables
- At both normal and narrow widths, compare how messages render before
  and after edits
  - Test long inserted values
  - Inspect affected English and Thai text
- When messages appear or clear, look for movement in surrounding UI
- Look for wrapping, clipping, overlap, and unexpected scrolling
- Keep warnings and validation errors readable
- If table cells truncate logs, ensure users can access full log messages
