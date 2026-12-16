---
name: level11-issue-feature
description: >-
  When user asks to write, draft, or open Level11 feature or backlog issue,
  format issue body using feature request template
argument-hint: summary of the feature
disable-model-invocation: true
---
# Level11 Feature Request

- Write issue body from `$ARGUMENTS` using only sections below

```md
### Objective

<desired outcome and reason>

### Requested by

<requester>

### Location

<page, module, or URL>

### Requested Changes

- <change>
- <change>

### Reference

<screenshot or mockup>

### Related Issue/PR

<issue or PR number>
```

- Keep `Objective` to 1-2 sentences
- Under `Requested by`, identify requester, e.g., firm-wide or `<company_name>`
- Under `Requested Changes`, list changes as flat bullets
  - Include implementation details
  - If changes need subsections, e.g., by screen or settings tab, split issue
- Unless screenshot or mockup adds information beyond text, skip `Reference`
- Keep `Related Issue/PR` optional
- Do not repeat issue title in body
