---
name: my-code-review
description: Code review instruction. Use when user asks for any code review.
---
# My Code Review Instruction

- Spawn empty-context sub-agent to review changes before commit or open PR
- Don't mention diffs from code formatting noises
- During review, also check are there any
  - Abstraction leak
  - Edge cases
  - Security flaw
