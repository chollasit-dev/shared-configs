# TypeScript Comment Conventions

- Apply current best practices
  - If best practices conflict with these conventions, follow these conventions
- If reason is clear without comment, omit comment
- Otherwise, explain reason, e.g., hidden constraint, subtle invariant,
  workaround, or surprising behavior
- Only when poorly named identifier cannot be renamed, explain what code does
- Omit preambles about where or when comments apply

## JSDoc

- Use JSDoc for
  - Exported functions, classes, and types in module's public API
  - Anything consumers might hover over for IntelliSense
  - Non-trivial parameters or return values whose types omit details, e.g.,
    units, ranges, ownership, or side effects
- Omit JSDoc for
  - Internal helpers, local variables, and obvious one-liners
  - Anything TypeScript types already explain fully
- If details warrant tags and signature is insufficient, use JSDoc tags,
  e.g., `@param`, `@returns`, `@throws`, `@example`

```ts
/**
 * <multiline summary>
 *
 * @param input - ISO-8601 duration
 * @returns Parsed value in milliseconds
 */
export function parseDuration(input: string): number { ... }
```

- If tags are unnecessary, prefer 1 short summary line

```ts
/** Parse ISO-8601 duration into milliseconds */
export function parseDuration(input: string): number { ... }
```

## Lint Ignore Comments

- Include reason in every lint ignore comment

```ts
// eslint-disable-next-line no-console -- <reason>
console.log('hello');

/* eslint-disable-next-line no-console --
 * <multiline reason>
 */
console.log('hello');
```
