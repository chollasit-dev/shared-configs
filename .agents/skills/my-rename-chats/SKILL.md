---
name: my-rename-chats
description: >-
  Use when user asks to rename current chat, every chat in current project
  or directory, or all chats across projects and directories
arguments:
  - scope
argument-hint: "[this|cwd|all]"
---
# Chat titles

## Chat selection

- If `$scope` is `this` or omitted, rename current chat
- For `cwd`, rename every chat in current project or directory
- For `all`, rename every chat across all projects and directories

## Title format

- Use `<title scope>: <description>` with short, familiar terms in both parts
- Verify that full title contains at most 50 characters, including title
  scope, colon, and all spaces

## Title scope

- If chat is in `~/projects/jobs/level11/` or any subdirectory and focuses
  on an issue, use `Issue: <description>` with a nonblank description
- For other chats, if an existing title scope from current directory fits
  most of the chat's content, reuse it
- Use singular terms without `-ing` forms
- Capitalize only the first word
  - For acronyms, keep standard capitalization

## Description

- Summarize the chat's main topic
- Start with a lowercase letter
- Omit articles
