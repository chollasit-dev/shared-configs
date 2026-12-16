---
name: my-code-conventions-ts
description: >-
  When working in TypeScript codebases, apply preferences for immutability,
  exports, types, syntax, and APIs
---
# TypeScript Coding Conventions

- Follow [Coding Conventions](../my-code-conventions/SKILL.md) first
- Prefer `readonly` for immutable fields
- Unless used elsewhere, keep declarations unexported
- If applicable, prefer `interface` over `type`

## Syntax and APIs

- If applicable, prefer these features
  - `Set` methods
  - Iterator helpers
  - `Promise.try`
  - Import attributes
  - `RegExp.escape`
  - `Array.fromAsync`
  - `Error.isError`
  - `Map` methods
  - `Math.sumPrecise`
  - Explicit resource management
  - `Temporal` API
  - Branded types, e.g., `type InvoiceId = string & { [__brand]: "invoiceId" }`
- If common syntax already solves problem, avoid unnecessary overhead
  - If `Map` adds no needed operations or offers no significant performance
    gain, allow plain object
