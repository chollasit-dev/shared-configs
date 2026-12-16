# Choose TypeScript declarations and language features

## Express field and type constraints

- For immutable fields, prefer `readonly`
- If applicable, prefer
  - `interface` over `type`
  - Branded types, e.g., `type InvoiceId = string & { [__brand]: "invoiceId" }`

## Select APIs and syntax

- If applicable, prefer
  - `Set` methods
  - Iterator helpers
  - `Promise.try`
  - Import attributes
  - `RegExp.escape`
  - `Array.fromAsync`
  - `Error.isError`
  - `Map` methods
    - If `Map` offers no significant performance gain or adds no needed
      operations, allow plain object
  - `Math.sumPrecise`
  - Explicit resource management
  - `Temporal` API
