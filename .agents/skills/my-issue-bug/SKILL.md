---
name: my-issue-bug
description: >-
  Use on request to open a bug issue on GitHub, GitLab, or another platform
  using repository title style, chosen template, and bug label
arguments:
  - platform
  - template
argument-hint:
  - github|gitlab|etc(platform)
  - <filepath>|nil(template)
disable-model-invocation: true
---
# Open a repository bug report

1. Match title style of existing repository issues
   - If repository has no examples, ask user to choose title style
2. Choose issue body from `$template`
   - For a path, use template in specified file
   - For `nil`, use default template below
3. On `$platform`, open issue with chosen title style, selected body template,
   and bug label

## Default bug template for `nil`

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
