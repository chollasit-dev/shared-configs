---
name: my-code-comment-conventions
description: >-
  Use when writing code comments, including lint ignore comments. For
  TypeScript, decide when to comment, when to use JSDoc, and how to
  format JSDoc and lint ignore comments
---
# Code comments

## Shared rules

- Follow [writing conventions](../my-write-instructions/SKILL.md)
- Explain why code uses the current approach
- Omit reasons for replacing previous code, discussion leading to the
  decision, and caller's concerns
- In each lint ignore comment, explain why each check is ignored

## TypeScript

- Apply shared rules first, then follow current TypeScript best practices
  - If best practices conflict with these conventions, follow these conventions
- If reason for current approach is clear from code, omit explanatory comment
  - Otherwise, explain the reason
- Only if a poorly named identifier cannot be renamed, explain what code does
- Omit introductions stating where or when a comment applies
- Follow [TypeScript documentation and lint formats](references/typescript.md)
  for JSDoc selection and formatting and for lint ignore comments
