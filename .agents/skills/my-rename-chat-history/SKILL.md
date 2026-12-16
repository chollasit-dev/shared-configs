---
name: my-rename-chat-history
description: >-
  Use when user asks to rename current chat, all chats in current project
  or directory, or all chats across projects and directories
arguments:
  - scope
argument-hint:
  - this|cwd|all
---
# Name chats by topic and scope

## Select chats by `$scope`

- For `this`, rename current chat
- For `cwd`, rename every chat in current project or directory
- For `all`, rename all chats across every project or directory

## Format each title

- Choose short, familiar terms for both parts

```text
<title scope>: <description>
```

### Identify title scope

- If an existing chat title in current directory uses a scope that fits
  most of target chat's content, reuse that scope
- Use singular terms without `-ing` forms
- Capitalize only first word
  - Keep standard capitalization for acronyms

### Describe main topic

- Summarize chat's main topic
- Start with lowercase letter
- Omit articles (`a`, `an`, `the`)
