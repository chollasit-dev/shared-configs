---
name: level11-issue-draft-and-file
description: >-
  Use only on explicit request to draft or open Level11 issues for bugs,
  features, or backlog items
disable-model-invocation: true
---
# Level11 issues

## Issue type

- If issue type is unclear, ask user which type applies
- Select 1 GitHub issue template by issue type

| Issue type | Body template | Title prefix | Title summary | Type label |
| --- | --- | --- | --- | --- |
| Bug | [Bug Report](references/bug.md) | `[BUG]` | Observed problem | `bug` |
| Feature or backlog item | [Feature Request](references/feature.md) | `[BACKLOG]` | Requested change | `backlog` |

## Title and labels

- Start title with matching uppercase prefix
- If applicable, follow prefix with `<Module> > <Page>: <summary>`
  - Use actual sidebar and page names
- If issue has no specific page, use affected component or module when relevant
- Match summary to issue type, e.g.,
  - `[BUG] Daily > Process EOD: Process Fee submits an empty Closing Balance Date as Invalid Date`
  - `[BACKLOG] App config: reject saves that would overwrite a newer value`
- When opening issue, apply matching type label and applicable module labels

## Issue body

- Write body from supplied summary
- Use only sections from selected template and keep its headings and field names
- Omit issue title from body

### Bug reports

- In `Description`, summarize observed problem and affected page or module
  in 1-2 sentences
- In `Steps to Reproduce`, write numbered steps readers can repeat
  - Start with exact sidebar path to page
  - Identify exact button, menu, or field used for each action
  - Specify values entered or selected
- In `Expected vs Actual`, use 1 line each for `Expected` and `Actual`
- Only if root cause is known, include `Cause` on 1 line
  - Omit investigation details
- Unless evidence adds information beyond text, omit `Evidence`
- Prefer 1 sentence per field
  - If any field needs more than 3 sentences, split or narrow issue
- Omit emoji headings and decorative dividers
- Do not bold every noun

### Features and backlog items

- In `Objective`, state requested outcome and reason in 1-2 sentences
- In `Requested by`, name requester, e.g., firm-wide or `<company_name>`
- In `Location`, identify affected page, module, or URL
- In `Requested Changes`, list changes and implementation details as flat bullets
  - If changes require subsections, split issue
- Unless screenshot or mockup adds information beyond text, omit `Reference`
- Keep `Related Issue/PR` optional
