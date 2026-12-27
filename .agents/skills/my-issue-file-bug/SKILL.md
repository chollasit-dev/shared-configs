---
name: my-issue-file-bug
description: >-
  Use only when user requests opening a bug in repository's issue tracker.
  Match repository issue title style, use specified or default template,
  and apply `bug` label
arguments:
  - template
argument-hint: "[<filepath>|nil]"
disable-model-invocation: true
---
# Repository bug reports

1. Identify repository's issue tracker
   - If tracker is unclear, ask user which tracker to use
2. Match title style of existing repository issues
   - If no issue titles are available, ask user to choose title style
3. Select issue body template
   - If `$template` specifies a file path, use template from that file
   - If `$template` is omitted or `nil`, use [default bug template](#default-bug-template)
4. Open issue in selected tracker with `bug` label
5. Verify that filed issue matches chosen title style and template and
   has `bug` label

## Default bug template

```md
### Issue type

<issue_type>

### OS Version/build

<environment_used_to_run>

### App version

<app_build_ver>

### Steps to reproduce

1. <first_step>
2. <next_step>
3. <final_step>
```
