---
name: level11-write-issue
description: >-
  Use to draft or open Level11 issues for bugs, features, or backlog items.
  Match title, body template, and labels to issue type
---
# Draft and file Level11 issues

## Match issue type to 1 GitHub template

- If issue type is unclear, ask user
- Use uppercase title prefix from matching Level11 GitHub issue template

| Issue type | Body template | Title prefix | Summary content | Type label |
| --- | --- | --- | --- | --- |
| Bug | [Bug Report](references/bug.md) | `[BUG]` | Observed problem | `bug` |
| Feature or backlog item | [Feature Request](references/feature.md) | `[BACKLOG]` | Requested change | `backlog` |

## Write title and apply labels

- If applicable, place `<Module> > <Page>: <summary>` after prefix
  - Use actual sidebar and page names
- If issue has no specific page, use affected component or module when relevant
- Match summary to issue type, e.g.,
  - `[BUG] Daily > Process EOD: Process Fee submits an empty Closing Balance Date as Invalid Date`
  - `[BACKLOG] App config: reject saves that would overwrite a newer value`
- When opening issue, apply corresponding type label and applicable module labels

## Write issue body from supplied summary

- Use only sections in selected template
- Omit issue title from body

### Bug reports

- In `Description`, summarize problem in 1-2 sentences
- In `Steps to Reproduce`, write steps readers can repeat
  - Start with exact sidebar path to page
  - Identify exact button, menu, or field, e.g., press `Download PDF` on report row
  - Specify values entered or selected
- Use 1 line each for `Expected` and `Actual`
- Only if root cause is known, include `Cause` on 1 line
  - Omit investigation details
- Unless evidence adds information beyond text, omit `Evidence`
- Prefer 1 sentence per field
  - If any field needs more than 3 sentences, split or narrow issue
- Omit emoji headings and decorative dividers (`---`)
- Do not bold every noun

### Features and backlog items

- In `Objective`, state goal in 1-2 sentences
- In `Requested by`, name requester, e.g., firm-wide or `<company_name>`
- In `Requested Changes`, list changes and implementation details as flat bullets
  - If changes require subsections, e.g., by screen or settings tab, split issue
- Unless screenshot or mockup adds information beyond text, omit `Reference`
- Keep `Related Issue/PR` optional
