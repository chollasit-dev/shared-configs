---
name: level11-code-checklist
description: >-
  Before opening PR or when user requests review, check Level11 code quality,
  module boundaries, database operations, and UI messages
---
# Level11 Code Checklist

- Apply [code quality checks](../my-code-checklist/SKILL.md#code-quality)

## Module Boundaries

- Check dependencies across modules and layers, e.g., imported functions,
  components, types, and constants
- If another module owns behavior or data, use its public interfaces
- Keep implementation details local to owning module or layer
- Reuse shared code only when consumers should follow same behavior or contract
- Map between local and shared representations at module or layer boundaries
- After changing representations, verify behavior and shared contracts

## Database Operations

- Wrap database writes in `activity.WithLog` with matching `activity.Info`
- When loading related Go Ent nodes, do not run unnecessary SQL queries
  - If unnecessary queries persist, try manual SQL query and scan first

## UI Text

- Use `useT` for new UI strings
- Trace where longer messages appear in UI, e.g., API warnings, Ant Design
  inline validation errors, and logs shown in tables
- At normal and narrow widths, compare original and revised messages in
  rendered UI
  - Test long inserted values
  - Check affected text in English and Thai
- When messages appear or clear, check what moves, e.g., fields, buttons,
  table columns, and rows
- Check for wrapping, clipping, overlap, and unexpected scrolling
- Keep warnings and validation errors readable
- If table cells truncate log messages, give users access to full messages
