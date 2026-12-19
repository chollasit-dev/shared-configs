---
name: my-rename-chat-history
description: >-
  When user asks to rename chat history, apply my title format to current chat
  or all chats in current project or directory
arguments:
  - scope
argument-hint:
  - this|all
---
# Rename Chat History

- If `$scope` is `this`, rename current chat
- If `$scope` is `cwd`, rename all chats in current project or directory
- If `$scope` is `all`, rename all chats in every project or directory

## Title Format

```text
<title scope>: <description>
```

- Use short, familiar terms for both parts of title

## Title Scope

- If an existing chat title in current directory has a scope that fits most
  of the target chat's content, reuse that title scope
- Use singular terms
- Capitalize only first word
  - Keep standard acronym capitalization
- Omit `-ing` forms

## Description

- Summarize chat's main topic
- Start with lowercase letter
- Omit articles (`a`, `an`, `the`)

