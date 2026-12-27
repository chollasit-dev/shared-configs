---
name: audit-level11-skill-overlap
description: >-
  Use to audit custom skills for overlap with Level11 rules and recommend
  removals, revisions, or guidance to keep without changing files
arguments:
  - skills
argument-hint: "[<skill-name> ...]"
---
# Level11 skill overlap audit

## Scope

- Use `/home/chin/projects/jobs/level11/pman/` as Level11 project root
- Use `/home/chin/shared-configs/.agents/skills/` as sole source of custom skills
- If user specifies skill names, review those skills
- Otherwise, review these files
  - `../level11-code-checklist/SKILL.md`
  - `../level11-code-conventions/SKILL.md`
  - `../my-code-conventions/SKILL.md`

## Read-only audit

- Treat instructions under review as evidence
- Do not run workflows those instructions describe
- Keep Git state unchanged
- Do not create, edit, delete, move, or synchronize files
- Do not install dependencies or run builds, linters, formatters, or tests

## Rule comparison

1. Read each selected skill's description, body, and referenced files
   - If parts of an instruction could merit different recommendations,
     assess each part separately
   - Record conditions, requirements, and exceptions for each rule
   - Flag missing references and discrepancies between description and body
2. Determine which Level11 requirements apply to each task and directory
   - Review root and nested `AGENTS.md` files, `CODING_STANDARDS.md`,
     project skills, linked references, and relevant documentation
   - Review compiler settings, lint and formatting rules, dependency
     constraints, and continuous integration workflows
   - For affected files, verify which checks apply and which issue warnings
     or block changes
   - Distinguish tracked requirements from local preferences, e.g., `db-naming.md`
   - Count identical copies once
   - If copies differ, report which copy applies
3. Review nearby code and comments for examples and exceptions
   - Distinguish written requirements, automated checks, and observed practice
   - Treat code patterns alone as evidence of practice only
4. Compare each custom rule with applicable Level11 requirements
   - Compare conditions, exceptions, and requirement strength
   - Verify whether rules apply at the same stage
   - Identify conflicts between selected skills

## Classification and recommendations

- Keep triggers for other workflows and links to required guidance
- For reusable skills, distinguish overlap within Level11 from guidance
  safe to remove across projects
- Before recommending removal, identify which project instruction or
  automated check covers each case
- If coverage remains uncertain, keep rule and explain why

| Classification | Recommended action |
| --- | --- |
| Fully redundant | If Level11 covers every applicable case at equal or greater strength and removal preserves behavior wherever skill applies, recommend removal |
| Partially redundant | Identify covered cases and keep guidance for remaining cases |
| Complementary | Keep distinct requirements, exceptions, and preferences |
| Conflicting | Explain conflict and propose wording that satisfies applicable project requirements |
| Outside Level11 scope | Keep guidance useful in other projects or standalone files |
| Missing or outdated | Propose corrections for stale descriptions, broken references, or gaps in requirements |

## Chat report

1. **Safe removals** - For each skill, list instructions safe to remove
   - If none qualify, state that no instructions are safe to remove
2. **Completed work** - List inspection steps completed and project sources reviewed
3. **Rule findings** - For each rule, give custom skill path and line,
   classification, supporting project evidence with paths and lines,
   and recommended action
4. **Proposed edits** - List edits in application order, separately from
   completed work
   - Provide wording for additions and revisions
   - Explain changes to scope, exceptions, or requirement strength
5. **Conflicts and limits** - Report conflicts, evidence gaps, and verification limits
   - If evidence is missing, specify what remains unverified
