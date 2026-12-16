---
name: level11-conventions-backend
description: >-
  When working on Level11 backend code, apply conventions for Go helpers,
  XLSX exports, UI errors, and internal logs
---
# Level11 Backend Conventions

- If inline expressions are preferred, use `lo` helpers, e.g., `lo.Uniq` in
  handlers before passing data to service layer
- Otherwise, use plain imperative code, e.g., `if x == "" { x = y }`

## XLSX Exports

- In report module, use dedicated `*_excel.go` file
- In other modules, inline export code in service function

## UI Errors and Internal Logs

- For UI errors, use `<error>. Please <suggestion>`
  - Separate sentences with periods instead of semicolons
- For internal logs, use lowercase except for
  - Third-party service or product names, e.g., Chrome, OpenTelemetry
  - Scope labels, e.g., `Cache: <description>`
