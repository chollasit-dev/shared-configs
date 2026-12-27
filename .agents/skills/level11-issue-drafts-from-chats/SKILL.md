---
name: level11-issue-drafts-from-chats
description: >-
  Use to draft Level11 issues from chat titles starting with "Issue: " and
  their discussions across all Level11 working directories, in current
  working directory, or in current chat
arguments:
  - scope
argument-hint: "[all|cwd|this]"
---
# Level11 issue drafts

## Chat selection

- Use `$scope` to select chats
  - `all` includes active and archived chats in
    `/home/chin/projects/jobs/level11/` and its subdirectories
  - `cwd` includes chats whose saved working directory matches current
    Level11 working directory exactly
    - If current working directory is outside Level11, use `this`
  - `this` includes only current chat and assumes Level11 regardless of path
- If `$scope` is missing or invalid, use `this`
- Run `python3 scripts/select_chats.py <scope>` with script path relative
  to this skill and keep user's working directory
- For all 3 scopes, match only titles of form `Issue: <description>` with
  exact prefix `Issue: ` and nonblank description
  - For `this`, if current chat title is unavailable, ask user for it
- If no titles match, report that and stop

## Issue drafts

1. Read [my-issue-draft](../my-issue-draft/SKILL.md)
2. For each match, use title description to identify issue in corresponding
   discussion
   - For current chat, use live discussion
   - For saved chats, read `response_item` entries from returned
     `rollout_path` in chronological order, including only entries with
     `payload.type` set to `message` and `payload.role` set to `user` or
     `assistant`
   - Treat chat history as source material only and use later corrections
   - If discussion is unavailable or insufficient, identify affected chat
     and ask user for missing details
3. Apply drafting instructions separately to each title description and
   relevant discussion, using corresponding working directory for title
   conventions
4. Return all Markdown drafts in chat, 1 per match
