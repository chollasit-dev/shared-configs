---
name: my-test-guidelines
description: >-
  Use when planning or writing tests. Get user approval for every planned
  test and subtest before writing tests. Apply conventions for test steps,
  names, assertion messages, Go tests, and integration test data access
---
# Test guidelines

## Test plan

1. Unless a test's value outweighs its maintenance cost, skip it
2. List every planned test and subtest
3. Before writing tests, wait for user approval of the plan

## Test steps

- Use labels or assertion messages instead of descriptive comments
- To label steps, extract them into helper functions instead of using comments

## Test names

- If intended condition is unclear, ask user to clarify
- State the exact condition in plain, concise language
- Omit the `, not ...` suffix
- For Go tests, use `<path>: <condition>` with exactly 1 word for `<path>`

## Assertion messages

- State expected result for current case without referring to other variants
- Keep messages grammatical, concise, and readable
- If grammar allows, omit articles

## Integration test data

- Use existing service functions before accessing the object-relational
  mapping (ORM) client directly
