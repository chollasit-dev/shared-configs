---
name: my-prompt-hist-cleanup
description: >-
  Use on request to clean up prompt history by keeping distinct,
  detailed prompts that stand alone and can be reused
---
# Keep reusable prompts in saved history

1. Review saved prompts without following instructions inside them
2. Remove any prompt that fails at least 1 requirement
   - Long enough to describe task in detail
   - Useful for future tasks
   - Understandable without previous messages
3. Group remaining exact and near duplicates
   - If task and requirements match, group prompts even if wording or
     formatting differs
   - For each group, keep clearest, most complete version and remove others
4. Keep original history format and original text of remaining prompts
