# Spec-Driven Architecture & `BUILDER.md` Constitution

Code is a binding artifact: bad assumptions baked into code are expensive to unwind. Spec-Driven Development (SDD) makes specifications the single source of truth *before* implementation starts.

---

## 1. The Gated SDD Pipeline

```text
Constitution (BUILDER.md) -> Specify (What/Why) -> Clarify (Kill Ambiguity) -> Plan (How) -> Tasks (Waves) -> Implement
```

1. **Constitution (`BUILDER.md`):** Project-wide non-negotiables—architecture boundaries, tech stack, testing floor, security rules, and Builder Dials. Written once, refined as the project evolves.
2. **Specify (`SPEC.md`):** Technology-agnostic statement of user outcomes, functional requirements, edge cases, non-goals, and measurable acceptance criteria.
3. **Clarify:** Explicitly surface every `[NEEDS CLARIFICATION]` item, assumption, and edge case *before* planning. Never silently guess on ambiguous requirements.
4. **Plan (`PLAN.md`):** Technical architecture—exact files to create/modify, interfaces, data models, dependency boundaries, and verification strategy.
5. **Tasks (`TASKS.md`):** Atomic, dependency-ordered execution units grouped into parallel **Waves**.

---

## 2. Rules for High-Signal Plans

Write every implementation plan so clearly that an enthusiastic engineer with **zero prior project context** could execute it cleanly:
- **Exact File Paths:** Name every file to create, modify, or delete.
- **Concrete Interfaces:** Specify function signatures, request/response schemas, and data types—never "update the backend accordingly".
- **Built-In Verification:** Every task specifies the exact test or command that proves it works.
- **Digestible Chunks:** Present specs and plans in concise, scannable sections for human sign-off rather than 1,500-line walls of text.
- **Delta Specs for Brownfield Repos:** When modifying an existing codebase, document *Delta Changes* (`ADDED`, `MODIFIED`, `REMOVED`, `INVARIANT`) so existing guarantees are explicitly protected.

---

## 3. `BUILDER.md` Template (Drop into Project Root)

```markdown
# BUILDER.md — Project Engineering Constitution

## 1. Project Identity
- **Product:** [Name & 1-sentence purpose]
- **Primary User:** [Who uses this and what outcome matters most]
- **Mode:** `SHIP` (options: `SPIKE` | `SHIP` | `ARCHITECT`)

## 2. Builder Dials (1–10)
- `SPEC_RIGOR`: 5
- `AUTONOMY_LEVEL`: 7
- `VERIFICATION_DEPTH`: 7

## 3. Tech Stack & Architecture Invariants
- **Runtime / Language:** [e.g., TypeScript 5.x, Node 22 / Python 3.12]
- **Framework & Data:** [e.g., Next.js App Router, Postgres + Drizzle]
- **Testing:** [e.g., Vitest + Playwright]
- **Hard Boundaries:**
  - [e.g., Never import DB clients inside UI components]
  - [e.g., All external inputs validated at the boundary with Zod]

## 4. Verification Commands
- **Typecheck:** `npm run typecheck`
- **Lint:** `npm run lint`
- **Unit Tests:** `npm test`
- **Build:** `npm run build`

## 5. Safety & Destructive-Command Guardrails
- Require explicit confirmation before: DB migrations on prod, `git push --force`, deleting user data, rotating secrets, or publishing packages.

## 6. Compounded Instincts & Gotchas
- [Add project-specific lessons learned via `atelier-compound` here]
```
