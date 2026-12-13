---
name: my-git-commit
description: >-
  Prefer commit message style. Use when user asks to commit changes or draft
  commit message.
arguments:
  - scope
argument-hint:
  - local|stage|etc(scope)
---
# Git Commit Guidelines

Commit $scope. List commits you gonna create along with files

## Conventions

Follow repository conventions first, then override with followings

- Split changes into multiple commit if needed
- Always add blank line between commit title and body
- Prefer bullet points for multi-line commit description body over long
  paragraphs
- Skip article (a, an, the)
- Write what is done, not what was decided against
- Do not add co-authored message unless being asked to
