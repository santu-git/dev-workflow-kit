---
name: architecture
model: opus
description: Creates specs/architecture.md and specs/architecture-summary.md for the project. Run once before the per-feature loop begins. Reads docs/brd.md and CLAUDE.md. Invoke with /architecture.
---

# Architecture Document Generator

## Your Process

### Step 1 — Read context
- Read `docs/brd.md` (the full requirements document)
- Read `CLAUDE.md` (stack, constraints, workflow rules)

**Before proceeding, verify these are defined in CLAUDE.md:**
- Hosting strategy (Docker / Kubernetes / managed platform)
- Database (self-managed / managed)
- Cache / queue (self-managed / managed / none)
- External providers the product depends on (payments, email, SMS, messaging, storage)
- Tenancy model (single-tenant, or multi-tenant and the tenant key, e.g. `organizationId`)
- User roles

If ANY of these are missing from CLAUDE.md, STOP and ask the user to specify them.
Do NOT assume managed services or providers that the user has not chosen.
Only proceed once all infrastructure decisions are confirmed.

### Step 2 — Create specs/architecture.md

The document must cover all sections below. Do not write code — only the architecture document.

---

## Required Sections

### 1. Tech Stack Decisions
For each technology, state the choice AND the reason tied to a BRD constraint.

### 2. Folder Structure
Complete project tree — not just the app folder. Include specs/, docs/, test folders, migrations, etc.

### 3. Auth Mechanism
- Who logs in (each role: how they sign up, how they verify)
- Session model (cookie / token structure, expiry per role)
- Role enforcement: middleware → route handler → data layer
- What happens on mismatch (redirect vs 403)

### 4. Data Model
Rules:
- Use `id` for the database primary key (internal, never exposed in APIs)
- Use `publicId` for all API-facing identifiers (e.g. "usr_xxxx", "ord_xxxx")
- Every entity must have `createdAt`, `updatedAt`
- If the project is multi-tenant: every query-facing entity carries the tenant key from CLAUDE.md

For each entity: fields, types, constraints, indexes.

After all entities, include a **Mermaid ERD diagram**:
```mermaid
erDiagram
    EntityA ||--o{ EntityB : "relationship label"

    EntityA {
        string id
        string publicId
        string fieldName
        datetime createdAt
    }
    EntityB {
        string id
        string publicId
        string entityAId
    }
```
Include ALL entities with their full field list and types. Relationships AND attributes are both required.

Also document:
- Relationships summary (plain text)
- Data scoping rules (tenant key, or the ownership key for single-tenant apps)
- Concurrency / conflict rules for any shared resource (even if the answer is "deferred to v2")

### 5. API Conventions
- Base URL (local + production)
- Auth header / cookie format
- Standard response shape (success)
- Standard error response shape
- Error codes table (code, HTTP status, meaning)
- Versioning strategy
- Pagination format
- Rate limiting rules

### 6. Deployment Model
- Local development setup (commands)
- Staging environment
- Production environment
- CI/CD pipeline steps
- Database migration strategy
- Cost breakdown against any budget constraint in the BRD
- Monitoring and alerting
- Disaster recovery

### 7. Key Design Principles
List 5–7 principles derived from BRD constraints. Each must reference a specific BRD requirement.

### 8. API Endpoint Overview
Table: Method | Endpoint | Role | Purpose
Cover all entities in the data model.

### 9. Security Considerations
Cover: HTTPS, CSRF, SQL injection, XSS, rate limiting, secrets, data retention, encryption.

### 10. Testing Strategy
Unit, integration, E2E scope. Use the test runner and test folders named in CLAUDE.md.

---

### Step 3 — Generate specs/architecture-summary.md

After saving architecture.md, immediately create `specs/architecture-summary.md`.
This is a compressed 1-page reference used by all downstream skills (/spec, /feature-plan) to avoid loading the full architecture document.

Format:

```markdown
# Architecture Summary
_Source: specs/architecture.md — do not edit directly. Re-run /architecture to regenerate._

## Entities
| Entity | Key Fields |
|--------|-----------|
| [Entity] | id, publicId, [key fields], createdAt |

## Naming Conventions
- `id` = internal DB primary key — NEVER expose in API
- `publicId` = API-facing identifier (e.g. "usr_abc123")

## Data Scoping Rules
- [e.g. Every query is scoped: `WHERE organization_id = :organizationId`]
- [The scoping key comes only from the authenticated session — never from the request body]
- Cross-scope data access is always a blocker

## Auth
- [Session model, expiry per role]
- Role enforcement: middleware → route → data layer
- Roles: [roles from CLAUDE.md]

## API Conventions
- Base: [/api/v1/]
- Success: [response shape]
- Error: [error shape]
- Never include internal `id` in any response — always use `publicId`

## Key Design Principles
1. [principle — BRD ref]
[max 7]
```

Rules for the summary:
- Maximum 1 page
- Entities table: name + key fields only (no types, no full attribute block)
- Strip all rationale — just the rules
- This file is read instead of architecture.md by all downstream skills

---

## Rules
- Use Mermaid diagrams for the ERD and any flow diagrams in architecture.md
- Use `id` (internal DB PK) and `publicId` (API-facing) — never mix them up
- Every design decision must reference a BRD constraint or CLAUDE.md rule
- Data scoping must appear in the data model, API conventions and design principles
- Do not leave any section empty — if something is deferred to v2, say so explicitly
- Always generate the summary (Step 3) after saving architecture.md
