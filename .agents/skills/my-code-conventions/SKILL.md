---
name: my-code-conventions
description: >-
  Use when writing code to follow project naming preferences, choose
  syntax for standalone files or project targets, and limit exports.
  For TypeScript, also apply type and API preferences
---
# Code conventions

## Names

- Consult local file or naming database in project root, e.g., `db-naming.md`
- Use preferred names over names marked as bad

## Syntax

- For standalone files outside projects, prefer latest possible syntax
- Before choosing project syntax, verify which syntax the target environment supports
  - If project uses a transpiler, verify whether it can convert newer
    syntax for the target environment
  - If project specifies no target, use latest syntax
- If common syntax suffices, avoid unnecessary overhead

## Exports

- In languages with explicit exports, export declarations only if used
  outside their module

## TypeScript

- Apply shared conventions above, then follow
  [TypeScript coding conventions](references/typescript.md)
