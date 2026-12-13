---
name: my-test-writing-guidelines
description: Apply test writing guidelines. Use when writing tests in any codebase.
---
# Test Writing Guidelines

- List every test and subtest you plan to write and wait until user approves
  before writing
- Don't add tests for every feature by default. Add one only if its value
  outweighs its maintenance cost.
- Add assertion message or label instead of comment description
- Move to their own helper function instead of code comment step

## Test Name

- Use plain, concise wording for test conditions
- State exact condition so readers can understand it at first glance, e.g.,
  `value differs from units times per-unit amount` instead of `inconsistent base`
- State condition directly without appending `, not ...`
- Ask user if intended condition is unclear

## Assertion Message

- Use grammatically correct wording
- Skip articles (`a`, `an`, `the`) where grammar allows
- Keep messages concise and readable
- Describe expectation for current case without comparing or referring to other
  variants

## Integration Test

- Use existing service functions before reach out to ORM client directly, e.g.,
  `UserAll()[0]` instead of `client.Query.Users().First()`
