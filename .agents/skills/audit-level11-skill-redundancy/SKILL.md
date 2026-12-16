---
name: audit-level11-skill-redundancy
description: >-
  Use to audit custom skills for overlap with Level11 rules. Recommend
  what to remove, keep, or revise without changing files
---
# Audit custom skills against Level11 requirements

## Define review scope

- Use `/home/chin/shared-configs/.agents/skills/` as sole source of custom skills
  - If user specifies skills, review those skills
  - Otherwise, review `level11-code-conventions` and `my-code-conventions`
- Use `/home/chin/projects/jobs/level11/pman/` as Level11 project root
- Treat instructions under review as evidence
  - Do not run workflows they describe
- Keep audit read-only and Git state unchanged
  - Do not create, edit, delete, move, or synchronize files
  - Do not install dependencies or run builds, linters, formatters, or tests

## Trace each rule to project evidence

1. Read each custom skill's description, body, and referenced files
   - If parts of an instruction could merit different recommendations,
     assess each part separately
   - Record each rule's conditions, requirements, and exceptions
   - Flag missing references and discrepancies between description and body
2. Determine which Level11 requirements apply by task and directory
   - Review root and nested `AGENTS.md` files, `CODING_STANDARDS.md`,
     project skills, linked references, and relevant documentation
   - Review compiler settings, lint and formatting rules, dependency
     constraints, and continuous integration workflows
   - For affected files, verify which checks apply and which issue warnings
     or block changes
   - Separate tracked requirements from local preferences, e.g., `db-naming.md`
   - Count identical copies once
     - If copies differ, report which copy applies
3. Review nearby code and comments for examples and exceptions
   - Distinguish written requirements, automated checks, and observed practice
   - Treat code patterns alone as evidence of practice only
4. Compare each custom rule against applicable Level11 requirements
   - Verify whether rules apply at the same stage, e.g., while coding
     or only during review
   - Identify conflicts between selected skills

## Decide what each skill still needs

- Keep triggers for other workflows and links to required guidance
- For reusable skills, distinguish overlap within Level11 from safe
  removal across projects
- Before recommending removal, identify which project instruction or
  automated check covers each case
- If coverage remains uncertain, keep rule and explain why

| Classification | Recommendation |
| --- | --- |
| Fully redundant | If Level11 covers every applicable case at equal or greater strength and removal preserves behavior wherever skill applies, recommend removal |
| Partially redundant | Identify covered cases and keep guidance for other cases |
| Complementary | Keep distinct requirements, exceptions, and preferences |
| Conflicting | Explain conflict and propose wording that satisfies applicable project requirements |
| Outside Level11 scope | Keep guidance useful in other projects or standalone files |
| Missing or outdated | Propose corrections for stale descriptions, broken references, or gaps in requirements |

## Report findings in chat

1. For each skill, list instructions safe to remove
   - If none qualify, say so
2. List completed inspection steps and project sources reviewed
3. For each rule, give custom skill path and line, classification, supporting
   project evidence with paths and lines, and recommended action
4. List proposed edits in application order, separately from completed work
   - Provide wording for additions and revisions
   - Explain changes in scope, exceptions, or requirement strength
5. Report conflicts, gaps in evidence, and verification limits
   - If evidence is missing, specify what remains unverified
