---
name: my-code-checklist
description: >-
  When user asks to implement, fix, or refactor code, get approval for
  planned changes, then verify requirements and affected workflows
---
# Code Change Checklist

1. List requirements and potentially affected workflows
2. Share list with user
3. Before editing code, wait for user approval
4. After coding, run [code quality checks](#code-quality)
5. Prepare [verification report](#verification-report)

## Code Quality

- Check for abstraction leaks
- If behavior changed, update tests
  - Add only necessary cases
- Verify authorization for affected UI actions, API endpoints, service
  operations that modify data, and access to individual resources
- If applicable, run project's lint and dependency vulnerability checks
- For visible UI changes, attach screenshots to pull request

## Verification Report

- For each requirement and affected workflow, list tests or manual checks
  performed and their results
- Flag anything unverified and explain why
