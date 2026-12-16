---
name: my-code-review-instructions
description: >-
  When user requests code review, before committing, or before opening PR,
  coordinate independent reviews. If user explicitly requests fixes,
  coordinate approved fixes, verification, and manual review
---
# Code Review

- Unless user explicitly requests fixes, use review-only mode
  - Report findings without editing code
  - Unless user requests manual review or follow-up, stop after report
- If user explicitly requests fixes, use review-and-fix mode
  - Run fix loop, verification, and manual review
  - Keep fixes within approved scope
- Skip formatting-only noise

## Before Review

1. Use available context to confirm scope, requirements, review base, and
   changes to include
   - If missing details affect review, ask user
2. Before reviewing or spawning reviewers, run
   [Quick Model](../quick-model/SKILL.md) in `auto` mode for review scope
   - If supported, apply recommended model and reasoning effort through
     current tool's session controls
   - Report recommended settings tool cannot apply
   - Continue with available settings
3. Record base and head commits plus included working tree changes
4. Split large changes into review groups by behavior
   - Include shared files in each affected group

## Independent Reviews

- Before committing or opening PR, spawn reviewer with fresh context
- Review independent groups in parallel
- Use [Code Review](../code-review/SKILL.md) for independent Spec and
  Standards reviews in parallel
  - If sibling skill is missing, use `~/.agents/skills/code-review/SKILL.md`
  - Give reviewers scope, comparison, requirements, and applicable standards
  - Keep reviewers read-only
  - Do not let reviewers delegate
  - Keep coordination, fixes, and verification with parent agent
- If applicable, apply
  [code quality checks](../my-code-checklist/SKILL.md#code-quality)
- For Level11 changes, use
  [Level11 Code Checklist](../level11-code-checklist/SKILL.md)

## Review Order

1. Check behavior against requirements, edge cases, regressions, backward
   compatibility, and downstream effects
2. Check security flaws, authorization, data integrity, transactions, retries,
   partial failures, and concurrency
3. Check architecture, module boundaries, and abstraction leaks
4. Check for duplication and unnecessary complexity
5. Check conventions, naming, and comments

## Findings

- Keep Spec and Standards findings separate
- For each finding, include severity, file and line, evidence, impact,
  and suggested fix
- Distinguish confirmed bugs and mandatory violations from judgment calls

## Fix Loop

- Run only in review-and-fix mode
- While discussing and fixing findings, follow [review order](#review-order)

1. Before editing, share proposed fixes with user
   - Unless user already approved fixes, pause for approval
   - For disputed behavior, trade-offs, or fixes outside agreed scope,
     pause for user decision
2. If feasible, reproduce confirmed bugs with failing regression tests
   before fixing
   - Keep review-specific regression tests in unique directory under `/tmp/`
   - Run temporary tests against code under review, e.g., via Go test overlay
   - Do not add review-specific tests to repository or commits
3. Apply agreed fixes
4. Rerun regression tests
5. Repeat affected checks until current step passes
   - If later edits invalidate earlier results, return to earliest affected step
   - Unless new evidence arises, skip resolved or explicitly dismissed
     suggestions
   - If repeated attempts stall and need user decision, pause

## Verification

1. Run required builds, lint, and tests sequentially across all review groups
   - Follow project order and runtime limits
2. Map each requirement and affected workflow to check and outcome
   - For blocked or skipped checks, report reasons
3. Run final independent [Code Review](../code-review/SKILL.md) in fresh
   context against latest changes
   - Give reviewers requirements and standards without previous conclusions
   - Return new findings to earliest affected step
4. Only after meeting all criteria below, mark automated review passed
   - Verify all requirements within automated review scope
   - Resolve all confirmed bugs and mandatory violations
   - Pass all required automated checks and independent review
   - Resolve remaining judgment calls with user or have user explicitly
     accept or dismiss them

## Manual Review

1. After automated review passes or when user requests manual review, open
   each review group's latest diff in separate `tmux` window using `tuicr`
2. Verify each window opened with intended files
3. Give user window names, review order, and short checklist per group
4. Pause until user finishes manual code review
5. Pause separately for user to finish applicable manual functional tests
6. If new issues arise, return to earliest affected step
   - Before refreshing affected diffs, preserve user annotations
   - After fixes, repeat affected verification and manual review
7. Only after automated review passes and user confirms applicable manual
   checks passed, mark full review passed
8. After full review, use [Retro](../retro/SKILL.md) to propose improvements
   - If unavailable, summarize recurring issues and propose prevention

## User Input

- If any step requires user interaction, pause entire review loop
  1. Before asking, stop all parallel groups at safe checkpoints
  2. Save progress and pending decision
  3. Tell user exactly what needs input or completion
  4. While waiting, do not start further work or advance other groups
  5. Only after user explicitly resolves request, resume from paused step
     - Do not treat silence, elapsed time, or session handoff as approval

## Context Handoff

- At checkpoints and before substantial work, check remaining context
  - If usage is unavailable, do not guess percentages
    - If review history makes decisions hard to track, prepare handoff
      between stages
- If work remains, use remaining context to time handoff
  - Below 20%, hand off immediately
  - From 20% through 40%, hand off before next substantial review or fix
  - If `40% < remaining context <= 60%`, prepare handoff at next checkpoint
  - Above 60%, continue normally
- Save long handoffs under `/tmp/` per `AGENTS.md`
- Include goal, mode, constraints, worktree, branch, comparison, review groups,
  completed steps, findings, decisions, accepted exceptions, fixes, check
  results, blockers, temporary test paths, `tuicr` windows, pending user input,
  and exact next action
- Start fresh Codex session in adjacent `tmux` window using same worktree
  - Pass short handoff or path to saved handoff as initial prompt
  - While waiting for user input, keep review paused across handoffs
  - Stop previous session's review loop once handoff succeeds
- Verify current changes against handoff before resuming
- Only if changes invalidate earlier results, repeat completed work
