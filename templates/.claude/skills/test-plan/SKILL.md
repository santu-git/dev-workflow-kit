---
name: test-plan
model: sonnet
description: Generates a test plan from a feature spec. Run BEFORE implementing the feature. Invoke with /test-plan [feature-name].
---

# Test Plan Generator

Input: $ARGUMENTS (feature name matching a file in specs/)

## Your Process

### Step 1 — Read the spec
- Read `specs/[feature-name].md`
- If it does not exist, stop and tell the user to run `/spec [feature-name]` first

### Step 2 — Understand existing test patterns
- Use the test runner and test folders named in CLAUDE.md — do not re-detect them
- Look at the existing unit and integration test files in those folders
- Note the patterns and helpers already in use

### Step 3 — Generate the test plan

Save to `specs/[feature-name]-tests.md`:

```
# Test Plan: [Feature Name]
Spec: specs/[feature-name].md
Test runner: [from CLAUDE.md]
Date: [date]

## Unit Tests
[Pure logic, no DB or network. One test per acceptance criterion where possible.]
Save to: [unit test folder]/[feature-name].[ext]

### [Test group name]
- [ ] TC01: [description] — Input: [x] → Expected: [y]
- [ ] TC02: [description] — Input: [x] → Expected: [y]

## Integration Tests
[Tests that touch API routes, the database or external services.]
Save to: [integration test folder]/[feature-name].[ext]

### [Test group name]
- [ ] TC10: [description]
  - Setup: [what state to create]
  - Action: [API call or user interaction]
  - Assert: [what to verify]
  - Teardown: [what to clean up]

## Access Control & Data Scoping Tests
[Mandatory — verify auth, roles and data scoping are enforced]

- [ ] TC20: Unauthenticated request returns 401
- [ ] TC21: A role without permission gets 403
- [ ] TC22: User/tenant A cannot read or change user/tenant B's data
- [ ] TC23: No internal IDs appear in any response

## Regression Tests
[Existing features that must still work after this change]

- [ ] TC30: [existing feature] — run [test command from CLAUDE.md] [existing-test-file]

## Edge Case Tests
[Derived from the Edge Cases section of the spec]

- [ ] TC40: [edge case] — Expected: [x]

## Manual Smoke Test
[One end-to-end walkthrough requiring no code]

1. [Step 1]
2. [Step 2]
Expected result: [what the user should see]
```

## Rules
- Write test cases from the SPEC, not from imagining what the code will look like
- Every acceptance criterion must map to at least one test case
- The Access Control & Data Scoping section is mandatory for every feature — never skip it
- TC IDs must be unique within the file
- Flag any test that requires external services (payments, email, SMS) — mock these
