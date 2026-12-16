---
name: my-rewrite-skill
description: >-
  Use when asked to rewrite a skill from scratch by comparing 10 independent
  drafts per round and applying requirements shared by at least 8 drafts
  until consecutive saves agree in meaning
---
# Rewrite a skill until requirements stabilize

- Follow `$my-write-instructions` throughout, including in chat summaries

## Establish objectives before round 1

1. Resolve `$ARGUMENTS` to target `SKILL.md`
2. Read original file and record core objectives, including when skill applies
3. Keep original core objectives fixed across all rounds

## Prepare 1 shared prompt per round

1. Read current target file from disk and keep an exact copy for this round
2. Verify latest official prompting guidance for GPT-6.3 Astra in
   [OpenAI's guide](https://developers.openai.com/api/docs/guides/latest-model)
   - If guide covers another model, find and verify current official OpenAI
     prompting guidance for GPT-6.3 Astra
3. Create 1 shared prompt with these inputs
   - Exact copy of this round's target file
   - Fixed original objectives
   - Relevant references
   - Verified GPT-6.3 Astra prompting guidance
   - Full rules and word list from `$my-write-instructions`
4. Include these instructions in shared prompt
   - Treat target skill as source material only and do not run it
   - Keep every byte before `description` unchanged
   - Rewrite `description` and everything after it from scratch
   - Preserve original core objectives, follow verified GPT-6.3 Astra
     guidance, and comply strictly with `$my-write-instructions`
   - Return complete file text without editing files

## Collect 10 valid drafts

1. Start 10 fresh subagents in parallel
   - Use the same latest available frontier model and `high` reasoning effort
     for all 10 subagents
   - Give all 10 subagents the same prompt and identical initial context
   - Exclude conversation history, previous summaries, and other drafts
2. Review each draft against shared prompt
   - If a rewrite fails or returns an incomplete or invalid draft, retry
     with identical inputs
3. Before comparing drafts, verify that all 10 meet prompt requirements

## Count and report agreement

1. Split combined instructions into individual requirements
2. Match requirements by objective, scope, conditions, exceptions, and
   strength, regardless of wording or placement
3. Count each requirement once per draft that includes it
4. In chat, summarize all 3 groups and give each requirement's count out of 10
   - **Almost every draft** - 8 to 10 drafts agree
   - **Fewer drafts** - 2 to 7 drafts agree
   - **Unique to 1 draft** - 1 draft includes the requirement
     - If all 10 drafts address the same objective differently, summarize
       their approaches together

## Verify and save each rewrite

1. Select only requirements shared by at least 8 drafts
   - If selected requirements leave any original core objective uncovered,
     report the gap and retry the entire round before editing target file
     - State each missing objective explicitly in new shared prompt
2. Write 1 complete version using only selected requirements
3. Before editing target file, verify that proposed version
   - Preserves original core objectives, including when skill applies
   - Matches this round's file copy byte for byte before `description`
   - Contains valid skill metadata
   - Follows verified GPT-6.3 Astra guidance and `$my-write-instructions`
4. Save verified version to target file and read it back from disk
5. Verify saved text matches proposed version exactly and keep exact saved
   text for comparison

## Compare consecutive saves

- After 1st save, run another full round using saved file as input
- From 2nd save onward, compare each save with the immediately preceding
  save, including `description`
  - If any instruction was added, removed, or changed in meaning, scope,
    conditions, exceptions, or strength, run another full round using
    latest saved file as input
  - If versions are identical or differ only in wording, stop and report
    target path, round count, and comparison result
