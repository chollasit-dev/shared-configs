---
name: my-git-commit
description: >-
  Use to draft Git commit messages or, only on request, plan and commit
  changes within selected scope
arguments:
  - scope
argument-hint: "[local|stage|<scope>]"
---
# Git commits

## Commit messages

- For multiline bodies, prefer bullets over long paragraphs
- Omit articles
- Only if requested, include co-author credit

## Scope

- For `local`, use local changes
- For `stage`, use staged changes
- For any other `$scope` value, use specified scope
- If `$scope` is omitted, use scope from request

## Requested commits

1. If needed, plan separate commits within selected scope
2. List each planned commit and its files
3. Verify planned changes fall within selected scope
4. Commit changes as planned within selected scope
