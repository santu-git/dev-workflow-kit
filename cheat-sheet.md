# AI-Assisted Dev Workflow: Cheat Sheet

Keep this open while you work.

## The flow

```
ONCE PER PROJECT    docs/brd.md ──► /architecture ──► /features

EVERY FEATURE       /spec F0X ──► /test-plan name ──► /feature-plan F0X ──► implement
                    ──► /verify name ──► /code-review ──► PR

UNDERNEATH ALL      CLAUDE.md: project rules the AI reads every session
```

## Commands

| Step | Command | Reads | Writes | Your job |
|---|---|---|---|---|
| Architecture (once) | `/architecture` | `docs/brd.md`, `CLAUDE.md` | `specs/architecture.md`, `specs/architecture-summary.md` | Confirm infra choices; review the design |
| Features (once) | `/features` | `docs/brd.md` | `specs/features.md` (F01, F02… with acceptance criteria) | Confirm MVP vs later, out of scope |
| 1. Spec | `/spec F01` | feature entry, architecture summary | `specs/<name>.md` | Answer the interview questions |
| 2. Test plan | `/test-plan <name>` | the spec | `specs/<name>-tests.md` | Check every criterion has a test |
| 3. Feature plan | `/feature-plan F01` | spec, test plan, summary | Plan in chat + `feature/F01-<name>` branch | Approve with “go”, or correct it |
| 4. Implement | *(normal mode)* | the plan | Tests first, then code | Review as it goes |
| 5. Verify | `/verify <name>` | spec, test plan, code | Verification report | Fix every FAIL |
| 6. Review | `/code-review` | the diff | Findings | Fix real bugs |
| Commit | `/commit-message` | staged diff | Proposed message | Approve before it commits |

## The light path (small changes)

For typos, copy changes, one-line config and trivial dependency bumps:

```
git checkout -b fix/<what> ──► change ──► /code-review ──► PR
```

If you find yourself explaining the change for more than a sentence, use the full flow.

## Daily rules

1. **Never work on `main`.** The hook blocks edits there; create a branch first.
2. **Spec before code.** No `/spec`, no implementation.
3. **Tests before code.** Write failing tests from the test plan, then make them pass.
4. **Approve the plan.** Read `/feature-plan` output before saying “go”.
5. **Evidence before “done”.** Test output, not “it should work”.
6. **Same mistake twice → add a line to CLAUDE.md.**

## Where things live

| File | What it is |
|---|---|
| `CLAUDE.md` | Project rules, commands, conventions, gotchas |
| `docs/brd.md` | Requirements (input to `/architecture`, `/features`) |
| `specs/architecture.md` | Full design; `architecture-summary.md` is the 1-page version |
| `specs/features.md` | Feature IDs and acceptance criteria |
| `specs/<name>.md`, `specs/<name>-tests.md` | Per-feature spec and test plan |
| `.claude/skills/` | The workflow commands |
| `.claude/hooks/block-main-edits.sh` | Branch protection |

## Writing a good CLAUDE.md line

| ❌ Vague | ✅ Specific |
|---|---|
| “Write clean code” | “Use `#services/*` import aliases, never relative paths” |
| “Be careful with the DB” | “Never hand-edit `schema.ts`; change a migration and re-run” |
| “Test your code” | “Run `pnpm test` and paste the output before claiming done” |

## When something goes wrong

| Symptom | Fix |
|---|---|
| “BLOCKED: the repo is on main” | `git checkout -b feature/F0X-name` |
| `/spec` says features.md is missing | Run `/features` first (needs `docs/brd.md`) |
| `/architecture` stops and asks questions | Fill the Stack & infrastructure section of CLAUDE.md |
| AI keeps breaking a convention | Add a specific line to CLAUDE.md |
| `/verify` reports FAIL | Fix it; a single FAIL means the feature isn’t done |
