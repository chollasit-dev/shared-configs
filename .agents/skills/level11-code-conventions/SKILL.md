---
name: level11-code-conventions
description: >-
  When writing Level11 code, apply backend conventions for Go helpers, XLSX
  exports, errors, and logs or frontend conventions for tabs and notifications
---
# Level11 Code Conventions

- Apply each section to its corresponding layer

## Backend

### Inline Expressions and Imperative Code

- If inline expressions are preferred, use `lo` helpers, e.g., `lo.Uniq` in
  handlers before passing data to service layer
- Otherwise, use plain imperative code, e.g., `if x == "" { x = y }`

### XLSX Exports

- In report module, use dedicated `*_excel.go` file
- In other modules, inline export code in service function

### UI Errors and Internal Logs

- For UI errors, use `<error>. Please <suggestion>`
  - Separate sentences with periods instead of semicolons
- For internal logs, use lowercase except for
  - Third-party service or product names, e.g., Chrome, OpenTelemetry
  - Scope labels, e.g., `Cache: <description>`

## Frontend

- Use uppercase `tab` query values, e.g., `/foo?tab=BAR`
- For Ant Design error notifications, use either format
  - `Error with Foo Bar Baz`
  - `Cannot Perform Foo Bar Baz`
