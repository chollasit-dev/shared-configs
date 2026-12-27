---
name: my-code-review
description: >-
  Use for every code review to validate findings across multiple passes,
  distinguish issues introduced by the branch from pre-existing issues,
  and prepare unfinished reviews for another session
arguments:
  - fixed-point
  - spec-path
argument-hint: "<fixed-point> [<spec-path>]"
---
# Code Review

## Review Inputs

- Use `fixed-point` as the required Git reference for comparison
  - If missing, ask for `fixed-point`
- Use optional `spec-path` as the path to the specification for the change
- Follow the spec source precedence in Matt Pocock's
  [Code Review](~/.agents/skills/code-review/SKILL.md)
- Keep both inputs fixed across passes

## Review Passes

- Run multiple passes until findings stabilize and further passes yield
  no meaningful improvement
- On every pass, follow [Code Review](~/.agents/skills/code-review/SKILL.md)
- On every pass, check thoroughly for abstraction leaks
  - Trace affected interfaces to their callers and determine whether
    callers depend on implementation details the interfaces should hide
- On every pass, reassess earlier findings and keep only meaningful
  issues that still apply
- If a recommendation would undo an earlier change, discard it unless
  clear evidence supports the reversal
- For each finding, state whether the branch introduced the issue or
  the issue already existed

## Session Handoff

- Throughout review, monitor remaining context
- If remaining context falls below the threshold in the applicable
  `AGENTS.md` and work remains, follow the handoff process in that file
  - Record progress, validated findings, rejected recommendations,
    decisions and reasons, and remaining work
  - Specify the next step so the next session can resume without
    redoing completed work
