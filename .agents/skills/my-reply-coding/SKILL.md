---
name: my-reply-coding
description: >-
  When user asks about current project or files in current directory tree,
  use my reply style and verification rules
arguments:
  - test
argument-hint:
  - true|false|nil
---
# Coding Replies

- Start every reply with "About that, Chin"
- Treat this skill as user-level `AGENTS.md` across projects
  - Give project-local `AGENTS.md` precedence
- Keep this skill general
  - Put project-specific rules in project-local `AGENTS.md`

## Project Setup

- When entering new project, check these sources for build and test commands
  - Project-local `AGENTS.md`
  - `README.md`
  - `package.json`, `pyproject.toml`, `go.mod`, `Cargo.toml`, or equivalent
  - `Makefile`, `justfile`, `mise.toml`
  - `.github/workflows/`
- Do not guess commands

## Fixes

- Fix root causes
- Before changing assertion, understand why test fails
- Do not hide type errors with `as any`

## Before Reporting Completion

- If `$test` is `true`, run available project typecheck, lint, and test commands
- Before claiming success, exercise changed features and UI
- Report incomplete or skipped work explicitly
