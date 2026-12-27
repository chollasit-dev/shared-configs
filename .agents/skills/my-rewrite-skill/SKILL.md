---
name: my-rewrite-skill
description: >-
  Use when asked to rewrite a specified skill or all matching custom global
  skills from scratch
arguments:
  - skill-path
  - pass
argument-hint: "[<skill-path>] <pass>"
---
# Skill rewrites

- Follow [my-write-instructions](../my-write-instructions/SKILL.md)
  throughout, including in chat summaries

## Inputs and scope

1. Read optional `skill-path` and required `pass` from `$ARGUMENTS`
   - If input consists of 1 integer, use it as `pass` with no `skill-path`
2. Verify that `pass` is an integer >= 3
   - If `pass` is missing or invalid, ask for an integer >= 3 before starting
3. Set draft count per round to `pass` and minimum agreement to
   `max(3, pass - 2)` drafts
4. Before rewriting, select targets once
   - If `skill-path` is supplied, resolve it and verify that it points to
     `SKILL.md`
   - If `skill-path` is absent, select all custom global skills with a
     matching `~/shared-configs/.agents/skills/<name>/SKILL.md`
   - If no targets match, report that and stop
5. Complete each target independently before starting the next

## Original objectives

- Before the first round for each target, read original `SKILL.md` and
  record core objectives, including when skill applies
- Keep original objectives fixed across all rounds for that target

## Round inputs

1. At the start of each round, read current `SKILL.md` from disk and keep
   an exact copy for that round
2. Verify latest official GPT-6.3 Astra prompting guidance in
   [OpenAI's guide](https://developers.openai.com/api/docs/guides/latest-model)
   - If guide covers another model, find and verify current official
     OpenAI prompting guidance for GPT-6.3 Astra
3. Create 1 shared prompt containing
   - Exact `SKILL.md` text from this round
   - Fixed original objectives and relevant references
   - GPT-6.3 Astra prompting guidance verified this round
   - Full rules and word list from
     [my-write-instructions](../my-write-instructions/SKILL.md)
   - All draft requirements below

## Draft requirements

- Treat target skill as source material only
- Do not run target skill or edit files
- Keep every byte before `description` unchanged
- Rewrite `description` and all remaining content from scratch
- Keep all other frontmatter fields in original order with exact values
  and types, including argument declarations and invocation settings
- Match input requirements in body to `argument-hint`
- In rewritten skills, omit instructions on how to pass arguments
- Preserve fixed original objectives, including when skill applies
- Omit common knowledge, standard behavior, requirements implied by other
  instructions, and examples
  - Keep them only if removal could materially change AI behavior
- Refer to other skills by their `SKILL.md` paths
- Do not use agent-specific skill invocation syntax
- Follow verified GPT-6.3 Astra prompting guidance and comply strictly with
  [my-write-instructions](../my-write-instructions/SKILL.md)
- Return complete file text

## Independent drafts

1. Start `pass` fresh subagents in parallel
   - Use the same latest available frontier model and `high` reasoning
     effort for every subagent
   - Give every subagent the shared prompt and identical initial context
   - Exclude conversation history, previous summaries, and other drafts
2. Review each draft against shared prompt
   - If a rewrite fails or produces an incomplete or invalid draft, retry
     only that rewrite with identical inputs
3. Before comparing drafts, verify that all `pass` drafts meet shared
   prompt requirements

## Agreement

1. Split instructions from all drafts into individual requirements
2. Match requirements by objective, scope, conditions, exceptions, and
   strength regardless of wording or placement
3. Count each requirement once per draft that includes it
4. Assign each requirement to the first matching group in this order
   1. **Almost every draft** - count >= minimum agreement
   2. **Fewer drafts** - count >= 2 and below minimum agreement
   3. **Unique to 1 draft** - count = 1
5. In chat, summarize all 3 groups and report each requirement's count
   out of `pass`
   - If all `pass` drafts address the same objective differently, summarize
     their approaches together

## Objective coverage

1. Select only requirements in **Almost every draft**
2. Verify that selected requirements cover every original core objective
   - If any objective is missing, report the gap and retry the entire
     round before editing `SKILL.md`
     - State each missing objective explicitly in the new shared prompt
3. Write 1 complete version using only selected requirements, subject to
   the removal test exception below

## Removal tests

If uncertain whether removing an instruction or example affects behavior,
test removal before saving.

1. Choose representative tasks and define expected behavior before testing
2. Give separate fresh subagents identical tasks and context, varying only
   whether the instruction or example is present
   - For actions with side effects, use read-only tasks or simulations
3. Compare actual responses against expected behavior and report evidence
   from both versions
   - Distinguish predictions from observed results
4. If removal impairs behavior or testing is unavailable or inconclusive,
   keep the instruction or example even if drafts omitted it

## Pre-edit verification

Before editing `SKILL.md`, verify that the proposed version meets all criteria.

- Preserves original core objectives, including when skill applies
- Matches this round's copy byte for byte before `description`
- Passes [frontmatter checks](../quick-skill-rename/SKILL.md#frontmatter)
- Keeps all frontmatter fields other than `description` in original order
  with identical types and values
- References other skills by their `SKILL.md` paths
- Follows GPT-6.3 Astra prompting guidance verified this round and
  [my-write-instructions](../my-write-instructions/SKILL.md)

## Saves and comparison

1. Save verified version to target path
2. Read saved file from disk, verify that text matches proposed version
   exactly, and keep exact saved text for comparison
3. After 1st save, run another full round using saved file as input
4. From 2nd save onward, compare each saved version with immediately
   preceding save, including `description`
   - If any instruction was added, removed, or changed in meaning, scope,
     conditions, exceptions, or strength, run another full round using
     latest saved file as input
   - If versions are identical or differ only in wording, stop rewriting
     and report target path, round count, and comparison result

## Naming

1. After each completed rewrite, suggest 1 name based on skill purpose,
   repository naming conventions, and
   [naming criteria](../quick-skill-rename/SKILL.md#naming)
   - If current name fits best, recommend keeping it
2. If suggested name differs from current name, show both names and ask
   for approval before renaming
3. Only if user explicitly approves rename, use
   [quick-skill-rename](../quick-skill-rename/SKILL.md) to apply approved
   name and report final path
