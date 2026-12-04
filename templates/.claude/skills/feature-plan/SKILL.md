---
name: feature-plan
model: opus
description: Creates a detailed implementation plan for a feature in Plan Mode. Plan stays in context — no file saved. Switch to normal mode and implement immediately after approval. Invoke with /feature-plan [feature-id] e.g. /feature-plan F01
---

# Implementation Planner

Input: $ARGUMENTS (feature ID like F01, or feature name)

## Your Process

### Step 1 — Resolve the feature
- Read `specs/features.md`
- Grep for $ARGUMENTS (by ID or name) — extract only the matching feature block
- Extract the exact feature name and ID
- If not found, stop and list the available feature IDs

### Step 2 — Load context (lean)
- Read `specs/[feature-name].md` — the feature spec
- Read `specs/[feature-name]-tests.md` — the test plan
- Read `specs/architecture-summary.md` — entities, API conventions, data scoping rules
  - If it does not exist, read `specs/architecture.md` instead and warn the user to re-run /architecture
- CLAUDE.md is already loaded automatically — do not re-read it
- Check `design/screens/` for a file matching the feature ID (e.g. F01-*.png); use it if found

### Step 3 — Analyse before planning
Think through before writing:
- What already exists that can be reused?
- What must be created from scratch?
- What are the dependencies — what must be built first?
- Any data scoping or access-control risks?
- Any acceptance criteria that are technically complex?

### Step 4 — Present the plan

Output the plan directly in the conversation (do NOT save to a file):

```
# Implementation Plan: [Feature Name]
Feature ID: F0X

## Overview
[2–3 sentences on what this builds and the approach]

## Implementation Order
1. [First — e.g. migration]
2. [Second — e.g. model / service]
3. [Third — e.g. API route]
4. [Fourth — e.g. UI]
5. [Fifth — wire up + smoke test]

## Files to Create
| File | Purpose |
|------|---------|

## Files to Edit
| File | Change |
|------|--------|

## Data Model Changes
[New tables, fields or migrations — or "None"]

## API Routes Required
| Method | Path | Auth | Purpose |
|--------|------|------|---------|

## UI Components Required
| Component | Purpose |
|-----------|---------|

## Access Control & Data Scoping Checklist
- [ ] Every DB query is scoped by the key in architecture-summary.md
- [ ] The scoping key comes from the authenticated session, never the request body
- [ ] Role checks enforced on every new route
- [ ] No internal IDs exposed in API responses

## Risks & Gotchas
- [Tricky parts to watch]

## Definition of Done
[Acceptance criteria from the spec — all must pass before the feature closes]
```

### Step 5 — Wait for approval
After presenting the plan, ask:
"Does this plan look correct? Say 'go' to start implementation or tell me what to change."

Do not start implementing until the user approves.

### Step 6 — Create feature branch
Once the user approves with "go":
- Run: `git checkout -b feature/F0X-[feature-name]`
  (use the feature ID and kebab-case name from specs/features.md)
- Confirm the branch was created
- Then tell the user: "Branch created. Switch to normal mode and start implementing."

## Rules
- Do NOT save the plan to a file — keep it in context
- Do NOT write any implementation code in this skill
- The access control & data scoping checklist is mandatory — never skip it
- Implementation order must respect dependencies (migrations → models → routes → UI)
- Wait for explicit user approval before finishing
- Read architecture-summary.md (not architecture.md) to keep token cost low
