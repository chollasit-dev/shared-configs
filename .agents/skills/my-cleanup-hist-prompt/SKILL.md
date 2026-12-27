---
name: my-cleanup-hist-prompt
description: >-
  Use only on request to clean up saved prompt histories across selected AI
  agents by checking writing, formatting, and clarity and removing duplicates
---
# Prompt history cleanup

## Scope

- By default, find saved prompt histories for every installed AI agent
  - If user specifies agents, include only those agents
- Report each selected agent whose history you cannot locate or read
- Clean all selected histories together, including duplicates across agents

## Cleanup

For each prompt, apply these checks in order. Once removed, stop checking that prompt.

1. Check prompt against [writing rules](../my-write-instructions/SKILL.md)
   - Only if prompt violates an applicable rule, check grammar
     - If prompt contains any grammatical error, remove it
2. Check every surviving prompt for formatting errors. If any of the following
   apply, remove prompt
   - More than 2 consecutive spaces or tabs within a line where 2 or fewer
     would suffice
     - Allow spacing needed for indentation, alignment, or exact examples
   - Missing list markers or incorrect indentation that changes which list
     item a requirement belongs to
   - Unclosed code blocks
   - Malformed Markdown links
   - Accidental line breaks that split a command, path, URL, or identifier
3. If understanding prompt requires previous messages, remove it

## Duplicates

- After checking all prompts, group remaining exact and near duplicates by
  matching task and requirements, even if wording or formatting differs
- In each group, keep the clearest, most complete version and remove all
  others, even if some include small additional tasks
