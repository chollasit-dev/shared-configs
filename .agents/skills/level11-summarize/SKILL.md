---
name: level11-summarize
description: >-
  For periodic Level11 recaps, summarize changes merged into `develop`,
  Ant Design updates, and React updates during requested date range
arguments:
  - duration
argument-hint:
  - this_week|last_month|<date_range>|etc
---
# Level11 Recap

- Cover all changes during `$duration`

## Level11 Changes

- Group changes merged into `develop` by author
- Include opening and closing dates for each PR

## Ant Design Updates

- List new features
- Flag bug fixes that let Level11 remove workarounds
- Identify breaking changes caused by updates to React internals

## React Updates

- List new features, deprecations, and breaking changes
