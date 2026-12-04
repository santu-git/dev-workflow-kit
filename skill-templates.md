# Skill Templates

The workflow is a set of Claude Code **skills**: markdown files in `.claude/skills/<name>/SKILL.md`
that become slash commands. The ready-to-copy files are in [`templates/.claude/skills/`](templates/.claude/skills/).
Setup steps are in [`setup-guide.md`](setup-guide.md).

## How the skills connect

Each skill reads the files the previous one wrote, so the chain has to run in order:

```
docs/brd.md + CLAUDE.md
   │
   ├─ /architecture ─► specs/architecture.md + specs/architecture-summary.md
   └─ /features ─────► specs/features.md (F01, F02… + acceptance criteria)
                          │
   /spec F01 ─────────────┴─► specs/<name>.md
   /test-plan <name> ─────────► specs/<name>-tests.md
   /feature-plan F01 ─────────► plan in chat (approve) + feature/F01-<name> branch
   implement ─────────────────► tests + code
   /verify <name> ────────────► verification report (spec + tests + lint + build)
```

## The skills

| Skill | Model | Input | Output | Stops if… |
|---|---|---|---|---|
| `architecture` | opus | `docs/brd.md`, `CLAUDE.md` | `specs/architecture.md`, `specs/architecture-summary.md` | CLAUDE.md lacks hosting, DB, cache/queue, providers, tenancy or roles |
| `features` | sonnet | `docs/brd.md` (or a path argument) | `specs/features.md` | the BRD doesn’t exist |
| `spec` | opus | feature ID/name | `specs/<name>.md` | `specs/features.md` doesn’t exist |
| `test-plan` | sonnet | feature name | `specs/<name>-tests.md` | the spec doesn’t exist |
| `feature-plan` | opus | feature ID | plan in chat, then a feature branch after “go” | the feature ID isn’t in features.md |
| `verify` | sonnet | feature name | verification report | the spec or test plan doesn’t exist |
| `commit-message` | sonnet | staged changes | proposed commit message | never commits without approval |

**Why two models:** the thinking-heavy steps (design, interview, planning) use `opus`. The
mechanical steps (extracting, listing tests, running checks) use the cheaper `sonnet`.

**Why a summary file:** `/spec` and `/feature-plan` read the 1-page `architecture-summary.md`
instead of the full document, which keeps every feature run fast and cheap.

## What each skill enforces

- **architecture:** every decision traces to a BRD requirement or CLAUDE.md rule; internal `id` vs
  external `publicId`; data scoping in the model, API and principles; no empty sections.
- **features:** every acceptance criterion is testable; independent features stay separate; stable IDs.
- **spec:** no writing until the interview is done; API contract for any backend work; an end-to-end
  check that someone new could run.
- **test-plan:** tests come from the spec, not the code; every criterion maps to a test; an
  access-control and data-scoping section is mandatory.
- **feature-plan:** no code; dependency-ordered steps; waits for “go”; creates the branch.
- **verify:** no PASS without finding the code; any FAIL, scoping violation or regression blocks “done”.

## Customizing for your project

The templates read project specifics from **CLAUDE.md** instead of hard-coding them, so most teams
only need to fill in CLAUDE.md. Change the skills themselves when:

| You want to… | Edit |
|---|---|
| Use a different test layout or runner | Nothing: set it in CLAUDE.md’s Stack section |
| Change the spec or test-plan sections | The format block in `spec/SKILL.md` or `test-plan/SKILL.md` |
| Change branch naming | Step 6 of `feature-plan/SKILL.md` |
| Add a mandatory check (e.g. accessibility) | A section in `test-plan` and a check in `verify` |
| Drop the data-scoping checks (e.g. a CLI tool) | Remove those sections from `test-plan`, `feature-plan` and `verify` |
| Use different commit emojis | `commit-message/SKILL.md` |

Rules for editing a skill:
- Keep the front matter (`name`, `model`, `description`): `description` is how Claude knows when
  the skill applies.
- `$ARGUMENTS` is replaced with whatever follows the command, e.g. `F01` in `/spec F01`.
- Keep the file names it reads and writes in step with the other skills.
- Change a shared skill through a pull request, like code.

## The guardrail: branch protection hook

[`templates/.claude/hooks/block-main-edits.sh`](templates/.claude/hooks/block-main-edits.sh) runs
before every `Edit`/`Write`. If the repo is on `main` or `master`, it exits with code 2, which blocks
the edit and tells Claude to create a branch. It’s registered in
[`templates/.claude/settings.json`](templates/.claude/settings.json).
