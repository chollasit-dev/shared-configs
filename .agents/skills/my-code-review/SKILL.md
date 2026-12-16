---
name: my-code-review
description: >-
  Use for code reviews to validate findings over multiple passes and
  prepare unfinished reviews for another session
---
# Review code until findings stabilize

## Validate findings across passes

- Run multiple review passes
  - On each pass, follow Matt Pocock's
    [Code Review](~/.agents/skills/code-review/SKILL.md)
  - On each pass, check thoroughly for abstraction leaks
    - Trace affected interfaces to their callers and check whether callers
      depend on implementation details the interfaces should hide
  - On each pass, reassess earlier findings and keep only meaningful
    issues that still apply
- If a recommendation would undo an earlier change, discard it unless
  clear evidence supports reversal
- When findings stabilize and further passes yield no meaningful
  improvement, stop review

## Keep unfinished work ready to resume

- Throughout review, monitor remaining context
- If context falls below threshold in `AGENTS.md` and work remains,
  follow handoff process in `AGENTS.md`
  - Record progress, validated findings, rejected recommendations,
    decisions and reasons, and remaining work
  - Specify next step so next session can resume without redoing completed work
