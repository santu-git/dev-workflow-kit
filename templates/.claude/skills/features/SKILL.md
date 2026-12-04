---
name: features
model: sonnet
description: Reads docs/brd.md and converts it into a prioritized feature list with acceptance criteria. Invoke with /features. Optionally pass a different file path as argument.
---

# Feature Extraction from BRD

Input: $ARGUMENTS (optional — defaults to docs/brd.md if no argument given)

## Your Process

### Step 1 — Read the BRD
- If $ARGUMENTS is provided, read that file
- Otherwise read `docs/brd.md`
- If the file does not exist, stop and tell the user to add the BRD to docs/brd.md first

### Step 2 — Clarify gaps only
The BRD already contains most context. Do NOT re-ask what is already answered.
Only interview the user if the BRD leaves genuine ambiguity on:
- What is explicitly OUT of scope for this build phase
- Which features are truly MVP vs. nice-to-have (if the BRD is unclear)
- Any hard technical constraints not mentioned in the BRD

### Step 3 — Extract and organize features

Save the result to `specs/features.md`:

```
# Feature List — [Project Name]
Source: docs/brd.md
Generated: [date]

## Must Have (MVP)
### F01: [Feature Name]
- Goal: [what problem it solves]
- User story: As a [role], I want [action] so that [outcome]
- Acceptance criteria:
  - [ ] [specific, testable criterion]
  - [ ] [specific, testable criterion]
- Design ref: TBD (format: design/screens/F0X-feature-name.png)
- Dependencies: none / F0X

## Should Have
### F02: [Feature Name]
...

## Nice to Have
### F0N: [Feature Name]
...

## Out of Scope
- [Explicitly excluded items]
```

## Rules
- Each acceptance criterion must be testable — if you cannot write a test for it, rewrite it
- Keep feature IDs (F01, F02...) — these are referenced by /spec, /test-plan and /feature-plan
- Flag any ambiguous feature rather than guessing
- Do not combine two features into one if they can be independently delivered
- User roles must match the roles defined in CLAUDE.md
