---
name: my-code-review-instructions
description: Code review instructions. Use when user asks for any code review.
---
# Code Review Instructions

- Spawn empty-context sub-agent to review changes before commit or open PR
- Don't mention diffs from code formatting noises
- During review, also check are there any
  - Abstraction leak
  - Edge cases
  - Security flaw
