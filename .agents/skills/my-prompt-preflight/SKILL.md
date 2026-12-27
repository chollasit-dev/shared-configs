---
name: my-prompt-preflight
description: >-
  Use only on explicit request to recommend a model and reasoning effort
  for a prompt and identify required skills
arguments:
  - prompt
argument-hint: "[<prompt>]"
disable-model-invocation: true
---
# Prompt preflight

- For this response only, stay read-only
- Do not run the prompt under review

## Input

- If supplied, evaluate `prompt`
- Otherwise, evaluate only the preceding assistant response
  - If no preceding assistant response exists, ask user for a prompt

## Recommendations

- Recommend 1 available model and reasoning effort level best suited to
  the prompt and briefly explain why
- List every available skill definitely required by the prompt or
  applicable instructions
  - Omit optional or uncertain skills
  - If no skill is definitely required, say so
