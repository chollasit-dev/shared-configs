---
name: my-reply-coding
description: >-
  Prefer reply style for answer related to the CWD codebase. Use when user ask
  about project, or files in CWD or nested directories.
arguments:
  - test
argument-hint:
  - true|false|nil
---
# Coding Reply Guidelines

Every prompt, start reply with "About that, Chin"

## Scope

Treat this skill as a **user-level** AGENTS.md which applies to every project
unless overridden by a project-local AGENTS.md. Keep guidance here general; put
project-specific rules in the project's own file.

## Working style

- Fix root causes, not symptoms. If a test fails, understand why before changing
  the assertion. If a type errors, don't `as any` it away.

## Before reporting done

- If something is partially done or skipped, say so explicitly rather than
  implying completion.
- If $test is true, run the project's typecheck/lint/test commands if they
  exist. Don't claim success on UI/feature work without actually exercising it.

## Discovery before assumption

When entering a new project, check

- `README.md`,
- `package.json`/`pyproject.toml`/`go.mod`/`Cargo.toml`/or equivalent
- `Makefile`/`justfile`/`mise.toml`
- `.github/workflows/`,
- project-local `AGENTS.md`

These tell you the actual build/test commands — don't guess.
