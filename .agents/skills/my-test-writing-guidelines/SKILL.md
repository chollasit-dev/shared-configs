---
name: my-test-writing-guidelines
description: >-
  When writing tests, get approval for planned tests, then apply structure,
  naming, assertion, and integration test guidelines, including Go test names
---
# Test Writing Guidelines

1. Unless a test's value outweighs its maintenance cost, skip it
2. List every planned test and subtest
3. Before writing tests, wait for user approval of planned tests

## Test Structure

- Use assertion messages or labels instead of descriptive comments
- Extract test steps into helper functions instead of labeling steps with
  comments

## Test Names

- If intended condition is unclear, ask user
- State exact condition in plain, concise terms, e.g.,
  use `value differs from units times per-unit amount` instead of
  `inconsistent base`
- Omit `, not ...` suffix
- For Go, name each test `<path>: <condition>` using 1 word for `<path>`, e.g.,
  - `qualified: no fee row`
  - `qualified: fee equals gain`
  - `unqualified: positive fee row`

## Assertion Messages

- Use grammatically correct wording
- If grammar allows, omit articles (`a`, `an`, `the`)
- Keep messages concise and readable
- Describe expectation for current case without referring to other variants

## Integration Tests

- Before accessing the object-relational mapping (ORM) client directly,
  use existing service functions, e.g.,
  `UserAll()[0]` instead of `client.Query.Users().First()`
