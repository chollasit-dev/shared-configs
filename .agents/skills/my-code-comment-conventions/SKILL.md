---
name: my-code-comment-conventions
description: >-
  Use when writing code comments, including lint exceptions. For
  TypeScript, decide which comments to omit and which declarations need JSDoc
---
# Explain implementation choices in code comments

- Follow [`my-write-instructions`](../my-write-instructions/SKILL.md)
- Explain why code uses current approach
- Omit reasons for replacing earlier code, discussion leading to decision,
  and caller's concerns
- In each lint ignore comment, give reason for ignoring check

## Decide whether to comment in TypeScript

- Apply shared rules first
- Follow current best practices
  - If best practices conflict with these conventions, follow these conventions
- If reason is clear without a comment, omit comment
- Otherwise, explain reason, e.g., workaround, hidden constraint, subtle
  invariant, or surprising behavior
- Only if a poorly named identifier cannot be renamed, explain what code does
- Omit introductions about where or when comment applies
- Follow [TypeScript documentation and lint formats](references/typescript.md)
