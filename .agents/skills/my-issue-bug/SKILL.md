---
name: my-issue-bug
description: >-
  When user asks to open bug issue on GitHub, GitLab, or another platform,
  match repository title style, use supplied or default template, and label
  issue as bug
arguments:
  - platform
  - template
argument-hint:
  - github|gitlab|etc(platform)
  - <filepath>|nil(template)
disable-model-invocation: true
---
# Open Bug Issue

1. Match title style of existing repository issues
   - If no examples exist, ask user for title style
2. Choose issue body template
   - If `$template` is file path, use that file
   - If `$template` is `nil`, use default template below
3. Open issue on `$platform` using chosen title style, selected body template,
   and bug label

## Default Template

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
