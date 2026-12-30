---
name: write-tests
description: Use when writing, changing, or reviewing automated tests, or fixing a bug that needs a regression test. Makes sure tests can actually fail and cover failure cases, not just the happy path.
---

# Writing tests that prove something

## Before writing
- Find the repo's existing test style and match it. Don't add new frameworks or
  mocks.
- No test suite in this repo? Don't add infrastructure unprompted. Suggest it.
- Bug fix: write the failing test first, then fix the bug.
- New behavior with clear criteria: test first when practical. Red, minimal
  code to green, then clean up. Don't write the whole suite up front.

## Which tests to write
Every test earns its place with one reason:
- `logic`: a branch, boundary, parser, calculation, or state change.
- `critical`: a guard whose failure is a breach or loss (auth, money limits,
  deletion, migrations). Test the denial, not just the allowed path.
- `regression`: a reported bug, reproduced as reported.
- `contract`: a shape other code reads (response field, CLI flag, payload).

Skip with a stated reason: a pure rename or move, a getter or debug helper,
plain wiring or a config default with no branch, behavior the type system
already enforces. One test per behavior. Table cases are the boundaries the code
treats differently, not extra values from the same partition.

## Red means the assertion failed
- A compile error or missing symbol is not red. Add just the signature,
  returning a zero value, so it fails on its own assertion.
- A test that passes on first run is `green-before`: not proven yet.
- Vertical slices: one test, minimum code, next test. Don't write the whole
  suite first.

## Write
- One behavior per test. Name it for what it checks.
- Test behavior, not implementation. Assert the specific expected result, not
  just "no error" or "is positive".
- Expected values come from the spec, a worked example, or a known literal.
  Never recompute the answer the way the code does. It passes by construction.
- Don't re-implement the logic inside the test. Don't mock the thing under test.
- Mock only the boundary you don't own: network, clock, third parties. Don't
  mock your own collaborators or assert on call order.
- Cover more than the happy path:
  - Boundaries: zero, empty, max.
  - Invalid input.
  - Error and failure paths.
  - For changed behavior, a case proving the old behavior is gone.
- Keep pure logic apart from the database and HTTP layers so it tests without
  them.
- Never hit live external services.

## Prove it can fail
1. Break the code on purpose, or revert the fix.
2. Run the test. It must go red.
3. Restore the code. It must go green.

A test that can't fail proves nothing. If it stays green, fix the test.

A test that ran red on its own assertion before the change is already proven.
A regression test is proven by reverting the fix. Break the code only for the
rest, and only when one of these holds:
1. It asserts that a `critical` guard holds (the denial, the floor, the block).
2. Deleting the guard would still produce its expected value: negative or
   absence cases ("returns 403", "unchanged", "not in the list"), or a filter
   whose fixture may hold no row it excludes.
3. A mock or stub sits between the input and the assertion.
4. I or a reviewer named it.

One break per guarded behavior covers every test of it. Do it on the code that
ships, not mid-review.

## Report
One line: what's covered, and for each new test how it was proven: red before
the change, reverted fix, a break (`mutate: <rule>`), or `not proven: <why>`.
