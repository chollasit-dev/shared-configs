# Choose and format TypeScript comments

## Decide whether to use JSDoc

- For local variables, internal helpers, and obvious one-liners, omit JSDoc
- If TypeScript types convey all relevant details, omit JSDoc
- Otherwise, use JSDoc for
  - Functions, classes, and types exported as part of the module's public API
  - Anything consumers might hover over to read IntelliSense documentation
  - Nontrivial parameters or return values whose types omit details,
    e.g., units, ranges, ownership, or side effects

## Format JSDoc

- If details missing from the signature warrant tags, use JSDoc tags,
  e.g., `@param`, `@returns`, `@throws`, or `@example`

  ```ts
  /**
   * Convert duration to milliseconds
   *
   * @param input - Duration in ISO-8601 format
   * @returns Duration in milliseconds
   */
  export function parseDuration(input: string): number { ... }
  ```

- If tags are unnecessary, prefer 1 short summary line, e.g.,

  ```ts
  /** Convert ISO-8601 duration to milliseconds */
  export function parseDuration(input: string): number { ... }
  ```

## Format lint ignore comments

- For each ignored lint check, explain why in 1 or more lines, e.g.,

  ```ts
  // eslint-disable-next-line no-console -- <reason>
  console.log('hello');

  /* eslint-disable-next-line no-console --
   * <multiline reason>
   */
  console.log('hello');
  ```
