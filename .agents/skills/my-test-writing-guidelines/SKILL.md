---
name: my-test-writing-guidelines
description: >-
  Before writing tests, get user approval for planned tests and subtests.
  Apply conventions for test structure, names, assertions, Go tests,
  and integration test data access
---
# Get test plan approval and write tests

## Select tests for approval

1. Unless test value outweighs maintenance cost, skip test
2. List every planned test and subtest
3. Before writing tests, wait for user approval of plan

## Structure test steps

- Use labels or assertion messages instead of descriptive comments
- Extract steps into helper functions instead of using comments as step labels

## State condition in each test name

- If intended condition is unclear, ask user to clarify
- Name exact condition plainly and concisely, e.g.,
  `value differs from units times per-unit amount` instead of
  `inconsistent base`
- Omit `, not ...` suffix
- For Go tests, use `<path>: <condition>` and limit `<path>` to 1 word, e.g.,
  - `qualified: no fee row`
  - `qualified: fee equals gain`
  - `unqualified: positive fee row`

## Write assertion messages for current case

- Describe expected result without referring to other variants
- Keep wording grammatical, concise, and readable
- If grammar allows, omit articles (`a`, `an`, `the`)

## Choose how integration tests access data

- Before accessing object-relational mapping (ORM) client directly, use
  existing service functions, e.g., `UserAll()[0]` instead of
  `client.Query.Users().First()`
