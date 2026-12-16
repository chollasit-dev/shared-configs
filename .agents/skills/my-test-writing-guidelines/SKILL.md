---
name: my-test-writing-guidelines
description: >-
  When writing tests in any codebase, get user approval for planned tests,
  then apply structure, naming, assertion, and integration test guidelines
---
# Test Writing Guidelines

1. Unless test's value outweighs maintenance cost, skip it
2. List every planned test and subtest
3. Before writing tests, wait for user approval

## Test Structure

- Use assertion messages or labels instead of descriptive comments
- Extract test steps into helper functions instead of labeling steps with
  comments

## Test Names

- If intended condition is unclear, ask user
- State exact condition in plain, concise terms, e.g.,
  `value differs from units times per-unit amount` over `inconsistent base`
- Skip `, not ...` suffix

## Assertion Messages

- Use grammatically correct wording
- If grammar allows, skip articles (`a`, `an`, `the`)
- Keep messages concise and readable
- Describe expectation for current case without referring to other variants

## Integration Tests

- Before accessing ORM client directly, use existing service functions, e.g.,
  `UserAll()[0]` instead of `client.Query.Users().First()`
