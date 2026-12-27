---
name: my-issue-draft
description: >-
  Use when user wants a quick personal TL;DR draft of a feature request
  or bug report in chat
arguments:
  - material
argument-hint: "[<issue-material>]"
---
# Issue draft

- Use supplied `material`
  - If omitted, use relevant discussion from current chat
- Include only details supported by source material
- Return only the Markdown draft in chat

## Title

- Start with a concise `# Title` followed by a blank line
- In a Git working tree, review repository issue templates or recent issue
  titles of the same type and follow any established title convention
- If no convention is available, use a plain descriptive title

## Summary

- Write a brief paragraph without a heading
  - For feature requests, describe requested change and its purpose
  - For bug reports, describe observed behavior and how it differs from
    expected behavior
- Only if essential details need grouping, add descriptive `##` headings
  with a brief explanation under each
