---
name: my-git-commit
description: >-
  When user asks to commit changes or draft commit messages, follow my
  commit workflow and message style
arguments:
  - scope
argument-hint:
  - local|stage|etc(scope)
---
# Git Commits

- Apply repository conventions first
  - If conventions conflict with this skill, follow this skill
- If user asks to commit changes, follow these steps
  1. If needed, plan separate commits for changes in `$scope`
  2. List planned commits with files in each
  3. Commit changes in `$scope` as planned

## Commit Messages

- Describe completed work
- Skip rejected alternatives
- Leave blank line between title and body
- Prefer bullets over long paragraphs for multiline bodies
- Skip articles (`a`, `an`, `the`)
- Only if requested, add co-author credit
