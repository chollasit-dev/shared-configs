---
name: quick-skill-rename
description: >-
  Use when asked to rename skills by path, name, or pattern and update
  repository references.
arguments:
  - filepath
argument-hint: "[<filepath> ...]"
---
# Skill renaming

## Scope

- If paths are supplied, select only skills identified by 1 or more
  space-separated paths to `SKILL.md` files anywhere
  - Treat each quoted path as 1 file
- If no paths are supplied, select all custom skills in
  `~/shared-configs/.agents/skills`
- Within selected scope, apply any requested name or pattern filter
- Rename only selected skills

## Naming

Before editing, review proposed names in 1 alphabetical list of all custom
skills in `~/shared-configs/.agents/skills` and all custom global skills.
Count skills present in both locations once.

- **Meaningful prefixes**
  - Before choosing word order, compare skill purposes across the full
    list, including skills outside selected scope
  - If a common prefix helps users find related skills together, group
    them by shared domain, task, or workflow
  - If related skills act on the same subject, use the same singular noun
    for that subject in the prefix, even for skills handling multiple items
  - If an existing prefix describes every group member, keep the group
  - Avoid grouping skills solely because their names share a word
- **Scannability**
  - Keep shared prefix intact and place distinguishing words as early
    as possible after it
  - Compare adjacent names in the proposed alphabetical list to verify
    that related skills appear together and differences are clear
- **Discoverability**
  - Favor recognition over recall with familiar words users would search
    for without knowing the exact skill name
- **Consistency**
  - Use the same terms and word order for equivalent tasks
- **Minimalist design**
  - Remove repetition and words that add no meaning
  - Keep qualifiers that distinguish similar tasks
- **Name collisions**
  - Flag any proposed name another skill would have after renaming,
    including skills outside selected scope

## Frontmatter

For each selected custom skill, even if its name stays unchanged, parse
YAML between opening and closing `---` lines and reject duplicate keys.

1. Put `name` first and `description: >-` second
   - Match `name` to directory name
   - Keep description nonempty and at most 1,024 characters
2. If skill accepts arguments, put `arguments` and `argument-hint` next
   at top level, in that order
   - Use a YAML list of distinct names in positional order for `arguments`
   - Prefer 1 name per line below `arguments:`, each prefixed with `  - `
   - Use 1 double-quoted string for `argument-hint`, e.g., `"[cwd|all] [dry-run]"`
   - Use plain positional values in hints and examples
   - Reject command-line flags, named options, and custom flag syntax
   - Move both fields out of `metadata` and unwrap single-item hint lists
   - Match argument names, order, choices, and optional inputs to the
     Markdown body
   - Enclose optional inputs in square brackets and document defaults
     in the body

   If skill accepts no arguments, omit both fields.
3. Keep unrelated metadata
   - If `metadata` is empty, remove it, even if already empty before editing
4. Before editing, resolve conflicting explicit invocation settings
   - If only 1 file restricts invocation to explicit requests, apply that
     restriction to the other file
   - For explicit invocation only, put `disable-model-invocation: true`
     after argument fields or, if absent, after `description`
   - For explicit invocation only, set `policy.allow_implicit_invocation`
     to `false` in `agents/openai.yaml` and keep other settings
   - For automatic invocation, omit `disable-model-invocation`
5. Verify saved YAML types and key order
   - If a validator rejects extensions, validate shared fields and
     agent-specific fields separately
6. If a matching custom global skill exists, compare its frontmatter
   with selected skill's frontmatter and report differences
   - If sync is requested, use [quick-skill-sync](../quick-skill-sync/SKILL.md)

## Rename procedure

Apply renames without confirmation, even with no arguments. Throughout
this procedure, ask for clarification only if an explicit instruction is
ambiguous or a check in this procedure fails.

1. Map each selected skill's original name to its new name
   - If supplied, use requested name or pattern
   - If asked to use the action-first pattern, map
     `<prefix>-<topic>-<subject>-<action>` to
     `<prefix>-<action>-<subject>-<topic>`
   - If no name or pattern is supplied, choose the best name using skill
     purpose, repository naming conventions, and all [naming criteria](#naming)
   - If current name already fits best, keep it
2. Before editing, verify that each skill directory matches its `SKILL.md`
   `name` field and each destination is unique and available
   - If either check fails, report the conflict and ask how to resolve it
3. Rename each directory and update its `SKILL.md` `name` field
   - For each renamed skill, keep `description` to 1 short sentence
     explaining when to use it
     - Aim for fewer than 200 characters and never exceed 1,024
   - Apply [frontmatter rules](#frontmatter) to every selected skill,
     including skills with unchanged names
4. Update repository references to renamed skills, including paths and
   invocations, by applying the original mapping simultaneously
   - Even if no names change, check Markdown links and symbolic links
     to or from selected skills, including links in other skills
   - Resolve relative paths from the directory containing each link
   - Fix links that renaming would break and links already broken,
     including links to missing Markdown headings
   - Unless the heading changed, keep its anchor
   - If intended target is unclear, keep the link unchanged and report
     its location and target
5. Verify that each directory matches its `name` field and references
   resolve to intended skills
   - Verify that each repaired link reaches the intended file or directory
     and any linked Markdown heading exists
   - Recheck [frontmatter](#frontmatter) from disk for each selected skill
6. Report each old and new name and any unresolved references
