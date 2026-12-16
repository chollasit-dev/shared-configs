---
name: level11-code-checklist
description: >-
  Before opening a Level11 PR or when user requests code review, check
  Level11 code quality, module boundaries, Go Ent queries, and UI text
---
# Review code and rendered messages for Level11

- Run [code quality checks](../my-code-checklist/SKILL.md#code-quality)

## Verify dependencies and contracts

- Review dependencies across module and layer boundaries, e.g., imported
  functions, components, types, and constants
- If another module owns data or behavior, use that module's public interfaces
- Keep implementation details inside owning module or layer
- Only when consumers should share behavior or contract, reuse shared code
- At module or layer boundaries, map between shared and local representations
- After editing representations, verify behavior and shared contracts

## Review Go Ent access to related nodes

- When loading related nodes, do not run unnecessary SQL queries
  - If unnecessary queries persist, try manual SQL query and scan first

## Verify message layout and readability

- Trace longer messages to where they appear, e.g., API warnings,
  Ant Design inline validation errors, and logs in tables
- At both normal and narrow widths, compare rendered messages before
  and after edits
  - Test long inserted values
  - Inspect affected English and Thai text
- When messages appear or clear, look for movement in surrounding UI,
  e.g., fields, buttons, table columns, and rows
- Look for wrapping, clipping, overlap, and unexpected scrolling
- Keep warnings and validation errors readable
- If table cells truncate logs, ensure users can access full messages
