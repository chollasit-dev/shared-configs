---
name: quick-model
description: >-
  When asked to choose model settings for task, recommend model and
  reasoning effort. Apply supported settings only in `auto` mode
arguments:
  - mode
argument-hint:
  - auto|manual
---
# Quick Model

- Do not start, delegate, or perform task during assessment
- Use first argument as `$mode`
  - If omitted, use `manual`
  - If unrecognized, ask user to choose `auto` or `manual`

## Selection

1. Assess task complexity, uncertainty, and cost of mistakes in context
   - If missing details would materially change choice, ask 1 focused question
2. Check which models and effort levels user's tool supports
   - If available, use model picker or tool-provided list
   - If capabilities or effort levels are unclear, check official docs
3. Among available options, prefer fastest, lowest-cost model and lowest
   effort that can handle task reliably within user's constraints
   - If simpler models lack required capabilities, use stronger model, e.g.,
     for image input or longer context
   - For complex reasoning, unresolved ambiguity, or costly mistakes, use
     higher effort

## Recommendation

- Recommend 1 model and 1 supported effort level
  - If model has no effort setting, say effort is unavailable
  - If access is uncertain, mark recommendation as conditional
  - Give short reason tied to task
  - Only if availability, speed, or cost matters, include 1 fallback
- In `manual` mode, leave settings for user to apply
- In `auto` mode, apply recommendation through tool's session controls
  - Report only changes tool confirms as successful
  - If tool cannot apply settings, list those user must change manually
- If invoked directly, stop until user explicitly asks to start task
- If another skill invoked Quick Model, return results to calling skill
