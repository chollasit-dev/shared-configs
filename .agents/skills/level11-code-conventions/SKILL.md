---
name: level11-code-conventions
description: >-
  Use when writing Level11 backend code that exports XLSX files, returns
  UI errors, or writes internal logs
---
# Level11 backend conventions

## XLSX exports

- In report module, place export code in a dedicated `*_excel.go` file
- In all other modules, place export code inline in the service function

## UI errors

- Use `<error>. Please <suggestion>`
- Separate sentences with periods instead of semicolons

## Internal logs

- Use lowercase except for
  - Third-party service or product names
  - Scope labels, e.g., `Cache` in `Cache: <description>`
