---
name: quick-reframe
description: >-
  When user asks for quick reframing, flag missing considerations and
  rewrite user's description with domain terms. In final response, omit
  only glossary and comparisons with neighboring fields
disable-model-invocation: true
---
# Quick Reframe

- Follow [Reframe](../reframe/SKILL.md), including research and link checks
  - If sibling skill is missing, use `~/.agents/skills/reframe/SKILL.md`
- In final response, omit only these sections
  - Glossary of 8-12 terms
  - Comparisons with neighboring fields
- Keep all other sections in full
