# CLAUDE.md

This file guides Claude Code in this repository. Keep every line specific and checkable.
Replace everything in [brackets], delete sections that don't apply.

## Project
[One or two sentences: what the product does and who uses it.]

Requirements: `docs/brd.md` · Architecture: `specs/architecture.md` (summary: `specs/architecture-summary.md`)
· Features: `specs/features.md`

## Commands
```bash
[pnpm dev]          # start dev server
[pnpm test]         # run all tests
[pnpm lint]         # lint — must pass before commit
[pnpm typecheck]    # type check
[pnpm build]        # production build
```
Run a single test file: `[command]`

## Stack & infrastructure
<!-- /architecture stops if any of these are missing -->
- Language / framework: [e.g. TypeScript, AdonisJS / Next.js / Django]
- Database: [e.g. PostgreSQL 16, self-managed in Docker]
- Cache / queue: [e.g. Redis + BullMQ, or none]
- Hosting: [e.g. Docker Compose on a single VM]
- External providers: [payments, email, SMS, storage — or "none"]
- Test runner and folders: [e.g. Vitest — tests/unit, tests/integration]

## Users, roles and data scoping
- Roles: [e.g. Admin, Customer]
- Tenancy: [single-tenant / multi-tenant, scoped by `organizationId`]
- The scoping key comes only from the authenticated session, never from a request body or query string.

## Conventions
- [DB columns are snake_case; API payloads are camelCase]
- [Internal numeric `id` never leaves the server — use `publicId` in APIs, URLs and logs]
- [Money is integer minor units (paise/cents), never float]
- [Import style, folder layout, naming rules]

## Rules
- Never edit on main — create a feature branch first (enforced by `.claude/hooks/block-main-edits.sh`)
- [Never hand-edit generated files, e.g. `database/schema.ts`]
- [Every external call (payment, messaging) must be idempotent]
- Run the tests and show the output before claiming a task is done

## Workflow
Once per project: `/architecture` → `/features`
Per feature: `/spec F0X` → `/test-plan [name]` → `/feature-plan F0X` → implement → `/verify [name]` → `/code-review` → PR

## Gotchas
<!-- Add a line every time the AI (or a person) makes the same mistake twice -->
- [e.g. Running integration tests wipes the dev database — confirm before running]
