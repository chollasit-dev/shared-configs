---
name: my-code-review-instructions
description: >-
  When user requests code review, before committing, or before opening a PR,
  run independent Spec and Standards reviews. Only if user explicitly requests
  fixes, coordinate approved fixes, verification, and manual review
---
# Code Review

- Unless user explicitly requests fixes, use review-only mode
  - Report findings without editing code
  - Unless user requests manual review or follow-up, stop after report
- If user explicitly requests fixes, use review-and-fix mode
  - After reporting findings, run [fix loop](#fix-loop),
    [verification](#verification), and [manual review](#manual-review)
- Skip formatting-only noise

## Coordination

- Keep 1 parent agent in charge of coordination, fixes, and verification
- Allow lightweight inspection commands to run in parallel
- Across all agents, run at most 1 resource-intensive command at a time
  - If CPU or memory pressure is high, wait for pressure to drop before
    starting another resource-intensive command
- If any step needs [user input](#user-input), pause all groups

## Before Review

1. Use available context to confirm scope, requirements, review base, and
   changes to include
   - If missing details affect review, ask user
2. For each comparison, record base and head commits plus included staged,
   unstaged, and untracked changes
   - Even if tools or skills default to broader comparisons, keep reviewers
     within agreed scope
3. Start with 1 review group covering all changes in scope
   - For large changes, split by behavior
   - Trace each behavior through all affected layers and tests
   - Include shared files in each affected group
   - Map requirements to groups
   - Identify dependencies between groups
   - Verify groups cover all changes in scope

## Independent Reviews

- Before committing or opening a PR, run independent reviews
- Review independent groups in parallel
  - If capacity is limited, run groups in batches
  - Only if another group's result is needed, wait for that result
- For each group, use [Code Review](../code-review/SKILL.md) to run
  independent Spec and Standards reviews in parallel
  - If `../code-review/SKILL.md` is missing, use
    `~/.agents/skills/code-review/SKILL.md`
  - Start each reviewer in fresh context without previous conclusions
  - Provide scope, comparison, requirements, and applicable standards
  - Keep reviewers read-only
  - Do not let reviewers delegate
- If applicable, use
  [code quality checks](../my-code-checklist/SKILL.md#code-quality)
- For Level11 changes, use
  [Level11 Code Checklist](../level11-code-checklist/SKILL.md)

## Review Order

1. Check behavior against requirements
   - Check edge cases
   - Check for regressions
   - Check backward compatibility and downstream effects
2. Check for security flaws and check authorization, data integrity,
   transactions, retries, partial failures, and concurrency
3. Check architecture, module boundaries, and abstraction leaks
4. Check for duplication and unnecessary complexity
5. Check conventions, naming, and comments

## Interactions Across Groups

- Before reporting, check which interactions reviewers covered
- If reviewers missed interactions across groups, run focused
  [independent review](#independent-reviews) of each affected workflow
  from start to finish
  - Trace shared data, assumptions, and failure handling across groups
- If related changes have separate comparisons, review each against its own
  base
  - Check compatibility wherever changes interact
  - If combined implementation is available and in scope, review interactions
    together
  - Otherwise, report compatibility risks and what remains unverified
- Except for final review during [verification](#verification), skip
  duplicate reviews

## Findings

- Report Spec and Standards findings separately
  - Within each category, list each finding once with all affected groups
- For each finding, include severity, file and line, evidence, impact,
  and suggested fix
- Distinguish confirmed bugs and mandatory violations from judgment calls

## Fix Loop

- Only in review-and-fix mode, run fix loop
- While discussing and fixing findings, follow [review order](#review-order)
- Unless new evidence arises, skip resolved or explicitly dismissed suggestions

1. Before editing, share proposed fixes with user
   - Unless user already approved fixes, pause for approval
   - For disputed behavior, trade-offs, or fixes outside agreed scope,
     pause for user decision
2. If feasible, reproduce confirmed bugs with failing regression tests
   before fixing
   - Keep review-specific regression tests in unique directory under `/tmp/`
   - Run temporary tests against code under review, e.g., via Go test overlay
   - Do not add review-specific tests to repository or commits
3. Apply only approved fixes within agreed scope
4. Rerun regression tests
5. Repeat affected checks until current step passes
   - If later edits invalidate earlier results, return to earliest affected step
   - If repeated attempts stall and need user decision, pause

## Verification

1. Run required builds, lint, and tests sequentially across all review groups
   - Follow project order and runtime limits
2. For each requirement and affected workflow, report checks and results
   - For blocked or skipped checks, give reasons
3. Run final [independent review](#independent-reviews) on latest changes
   - Start fresh reviewers without previous conclusions
   - Cover full agreed scope, including interactions across groups
   - For new findings, return to earliest affected step
4. Only after meeting all criteria below, mark automated review passed
   - Verify all requirements within automated review scope
   - Resolve all confirmed bugs and mandatory violations
   - Pass all required automated checks and independent review
   - Resolve remaining judgment calls with user or have user explicitly
     accept or dismiss them

## Manual Review

1. After automated review passes or when user requests manual review, open
   each group's latest diff in a separate `tmux` window using `tuicr`
2. Verify each window shows intended files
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

1. Before asking, stop all groups at safe checkpoints
2. Save progress and pending decision
3. Tell user exactly what to decide or complete
4. While waiting, keep all groups paused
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

1. Prepare handoff
   - Record goal, mode, and constraints
   - Record worktree, branch, comparisons, and review groups
   - Record completed steps, findings, decisions, accepted exceptions,
     fixes, and check results
   - Record temporary test paths and `tuicr` windows
   - Record blockers, pending user input, and exact next action
   - Save long handoffs under `/tmp/` per `AGENTS.md`
2. Start fresh Codex session in adjacent `tmux` window using same worktree
   - Pass short handoff or path to saved handoff as initial prompt
   - While waiting for user input, keep review paused across handoffs
3. After successful handoff, stop previous session's review loop
4. Before resuming, verify current changes against handoff
   - Only if changes invalidate earlier results, repeat completed work

