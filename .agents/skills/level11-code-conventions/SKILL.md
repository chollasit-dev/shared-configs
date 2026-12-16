---
name: level11-code-conventions
description: >-
  Use when writing Level11 backend code for XLSX exports, UI errors,
  or internal logs
---
# Place Level11 XLSX exports and format backend messages

## Choose export location

- In report module, put XLSX export code in dedicated `*_excel.go` file
- In all other modules, put XLSX export code inline in service function

## Match message format to audience

- For UI errors, use `<error>. Please <suggestion>`
  - Separate sentences with periods instead of semicolons
- For internal logs, use lowercase except for
  - Third-party service or product names, e.g., Chrome, OpenTelemetry
  - Scope labels, e.g., `Cache: <description>`
