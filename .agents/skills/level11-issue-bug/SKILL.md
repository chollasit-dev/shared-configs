---
name: level11-issue-bug
description: >-
  When user asks to write, draft, or open Level11 bug issue, format issue
  body using bug report template
argument-hint: summary of the bug
disable-model-invocation: true
---
# Level11 Bug Report

- Write issue body from `$ARGUMENTS` using only sections below

```md
### Description

<what is broken and on which page or module>

### Steps to Reproduce

1. Go to <sidebar section> > <page>
2. <action, exact control, and value>
3. ...

### Expected vs Actual

- Expected: <expected result>
- Actual: <observed result>

### Cause

<known root cause>

### Evidence

<screenshot, log excerpt, or link>
```

- Keep `Description` to 1-2 sentences
- Under `Steps to Reproduce`, make each step reproducible
  - Start with exact sidebar path to page
  - Name exact button, menu, or field, e.g., press `Download PDF` on report row
  - Specify values entered or selected
- Keep `Expected` and `Actual` to 1 line each
- Only if root cause is known, include `Cause` in 1 line
  - Skip investigation details
- Unless evidence adds information beyond text, skip `Evidence`

## Style

- Prefer 1 sentence per field
- If any field needs more than 3 sentences, split or narrow issue
- Do not repeat issue title in body
- Skip emoji headings and decorative dividers (`---`)
- Do not bold every noun
