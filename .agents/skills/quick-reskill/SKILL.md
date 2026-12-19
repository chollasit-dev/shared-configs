---
name: quick-reskill
description: >-
  When user asks to review or fix existing skill prompts, suggest fixes in
  `check` mode or apply them in `fix` mode
disable-model-invocation: true
arguments:
  - file
  - mode
argument-hint:
  - path
  - check|fix
---
# Quick Reskill

1. Review `$file` against [review criteria](#review-criteria) using
   [My Writing Style](../my-writing-style/SKILL.md)
   - Only if different interpretations of the skill's purpose would change fixes,
     use [Quick Reframe](../quick-reframe/SKILL.md)
   - Before editing affected instructions, flag unresolved ambiguity in TL;DR
2. Follow `$mode`
   - If `$mode` is `check`, suggest fixes without editing
   - Only if `$mode` is `fix`, apply fixes
3. Summarize findings in TL;DR

## Review Criteria

- In `description`, state what the skill does and when to use it
- Use short titles, e.g., `# Quick Reskill`
- Use singular or plural headings to match their content
- Put rules directly after titles
- If clearer, reorder instructions
  - Group related rules
  - Put procedural steps in execution order
  - Preserve explicit priorities and dependencies
- Remove unnecessary guardrails
- Reserve `or` for alternatives
- Reserve `and` for distinct points of equal weight
  - Fold supporting details into points they qualify
- Use relative Markdown links for invoked skills
- Keep skill prompts lean
- If clearer, rewrite the whole skill
