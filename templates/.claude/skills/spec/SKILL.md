---
name: spec
model: opus
description: Creates a detailed feature spec by interviewing the user. Invoke with /spec [feature-name or feature-id]. Reads specs/features.md and specs/architecture-summary.md for context.
---

# Feature Spec Generator

Input: $ARGUMENTS (feature name or ID like F01)

## Your Process

### Step 1 — Load context
- Read `specs/features.md` and find the relevant feature entry (grep for $ARGUMENTS — do not read features not matching the argument)
- Read `specs/architecture-summary.md` — key entities, API conventions, data scoping rules, auth
  - If it does not exist, read `specs/architecture.md` instead and warn the user to re-run /architecture to generate the summary
- If design screens exist in `design/screens/` matching the feature ID, note the filename
- If `specs/features.md` does not exist, stop and tell the user to run `/features` first

### Step 2 — Interview the user
Before writing anything, interview the user using the AskUserQuestion tool.
The BRD and feature list are already read — do NOT re-ask what is already answered.
Focus only on what is not yet defined:
- Exact user flow step by step (entry → action → outcome)
- Edge cases: failure, timeout, bad input, empty state
- Role permissions: who can see/trigger this? (roles from CLAUDE.md)
- UI states: loading, empty, error, success
- What this feature must NOT do
- Any API or data model details not covered in architecture-summary.md

### Step 3 — Write the spec

Save to `specs/[feature-name].md`:

```
# Spec: [Feature Name]
ID: F0X
Status: Draft
Date: [date]
Design ref: design/screens/[filename].png

## Goal
[One sentence — the problem this solves]

## User Flow
[Step-by-step numbered flow from the user's perspective]

## Acceptance Criteria
- [ ] [Testable criterion 1]
- [ ] [Testable criterion 2]

## Edge Cases
- [What happens when X fails]
- [What happens with empty/null input]
- [Timeout/network error behavior]

## UI States
- Loading: [describe]
- Empty: [describe]
- Error: [describe]
- Success: [describe]

## Role & Permissions
- [Role A]: [what they can do]
- [Role B]: [what they can do]

## API Contract
### [Endpoint name]
- Method + Path: POST /api/v1/[resource]
- Auth: Required (role: [role])
- Request: { field: type, ... }
- Response (200): { field: type, ... }
- Response (error): { error: { code, message } }
- Notes: [data scoping, edge cases]

## Out of Scope
- [Explicitly excluded from this feature]

## Technical Notes
[Constraints Claude must follow: patterns from architecture-summary.md, files likely affected, data scoping rules]
- Always scope queries by the scoping key from architecture-summary.md
- Never expose internal IDs in API responses

## End-to-End Verification
[Specific manual test proving this feature works end-to-end]
```

## Rules
- Do not write the spec until the interview is complete
- Every acceptance criterion must be independently testable
- API Contract is required for any feature that touches the backend
- Data scoping: every data operation must be scoped as architecture-summary.md says — flag any spec step that violates this
- The End-to-End Verification must be specific enough for someone unfamiliar with the code to run it
