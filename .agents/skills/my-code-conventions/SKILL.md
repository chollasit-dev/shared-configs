---
name: my-code-conventions
description: >-
  When writing code, follow local naming conventions and choose syntax for
  target environment. For TypeScript, also apply type, export, and API preferences
---
# Coding Conventions

## Syntax

- For standalone files outside projects, prefer latest possible syntax
- Before choosing project syntax, check which syntax
  target environment supports
  - If project uses transpiler, check whether transpiler can convert
    new syntax for target environment
  - If project specifies no target, use latest syntax

## Naming

- Check local file or naming database in project root, e.g., `db-naming.md`
- Use preferred names over those marked as bad

## TypeScript

- For TypeScript, apply shared rules above first, then follow
  [TypeScript coding conventions](references/typescript.md)
