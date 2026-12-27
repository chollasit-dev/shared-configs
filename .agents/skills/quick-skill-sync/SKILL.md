---
name: quick-skill-sync
description: >-
  Use when asked to sync global skills in `~/.agents/skills` with
  `~/shared-configs/.agents`, clean up stale global skills, or install
  missing skills from `.skill-lock.json`.
---
# Global skill sync

## Comparison

1. Read immediate skill directories in `~/shared-configs/.agents/skills`
   and `~/.agents/skills` and read `skills` from
   `~/shared-configs/.agents/.skill-lock.json`
   - If either directory is unreadable or `skills` is missing or invalid,
     stop before editing and report the error
2. Compare global directory names with repository directory names and
   lockfile keys using exact matches
   - Keep global skills listed in either source
   - Only if both sources omit a global skill's name, mark it as stale
   - If a locked skill has no global directory, mark it as missing
   - If a directory exists without `SKILL.md`, report it separately
3. For each custom skill in both locations, compare `SKILL.md` frontmatter
   and invocation policy in `agents/openai.yaml`
   - Before copying, check the repository copy against the
     [frontmatter rules](../quick-skill-rename/SKILL.md#frontmatter)
     and report any invalid fields

## Requested changes

- Limit changes to requested operations

### Installation

For each missing locked skill, follow these steps when installation is requested.

1. Fetch `sourceUrl` at `commit` into a temporary directory
2. For Git sources, use the parent directory of `skillPath` at that commit
   and compare its tree hash with `skillFolderHash`
3. If verification fails for any source type, skip that skill and report
   the failure
4. Install the entire verified directory under `~/.agents/skills` using
   the lockfile key as its name

### Cleanup

- Move only stale global skill directories to a new backup directory
  under `/tmp/`
  - If a stale entry is a symbolic link, move the link itself
- If its condition matches locked skills, avoid `remove-stale-skill` in
  `scripts/clean.bash`

### Custom skill sync

- If headers differ, copy valid repository frontmatter to the matching
  installed skill
- Match the repository's invocation policy in `agents/openai.yaml`
  and keep unrelated policy settings
- If needed to keep the installed body consistent with argument fields,
  copy corresponding input instructions from the repository
- Keep unrelated local edits
- Report conflicts that require a choice

## Verification and report

- Repeat the comparison and verify `SKILL.md` for each installed skill
- For synced custom skills, verify that frontmatter and invocation policy
  match repository copies
- Report installed and removed skill names, backup path, and unresolved
  issues
  - If a repository-only skill is missing globally, report its name
