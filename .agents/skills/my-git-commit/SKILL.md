---
name: my-git-commit
description: >-
  Use to draft Git commit messages or, on request, plan and commit changes
  within specified scope
arguments:
  - scope
argument-hint:
  - local|stage|etc(scope)
---
# Draft messages and commit scoped changes

## Format commit text

- For multiline bodies, use bullets over long paragraphs
- Omit articles (`a`, `an`, `the`)
- Only if requested, include co-author credit

## Commit changes on request

1. If needed, plan separate commits within `$scope`
2. List each planned commit and its files
3. Follow plan to commit changes within `$scope`
