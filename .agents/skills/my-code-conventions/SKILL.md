---
name: my-code-conventions
description: >-
  Use when writing code to match local names, choose supported syntax,
  and limit exports. For TypeScript, also select types and APIs
---
# Apply naming, syntax, and export conventions

## Choose local names

- Consult local file or naming database in project root, e.g., `db-naming.md`
- Use preferred names over names marked as bad

## Match syntax to target

- For standalone files outside projects, prefer latest possible syntax
- Before choosing project syntax, check target environment's syntax support
  - If project uses transpiler, determine whether it can convert new syntax
    for target environment
  - If project specifies no target, use latest syntax
- If common syntax solves problem, avoid unnecessary overhead

## Decide which declarations to export

- In languages with explicit exports, keep declarations unexported unless
  used outside their module

## Apply TypeScript preferences

- For TypeScript, apply shared rules first, then follow
  [TypeScript coding conventions](references/typescript.md)
