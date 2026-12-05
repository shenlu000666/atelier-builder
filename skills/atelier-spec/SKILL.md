---
name: atelier-spec
description: >
  Spec-Driven Development (SDD) and wave-planning skill. Locks a project
  BUILDER.md constitution, writes technology-agnostic specifications (SPEC.md),
  creates concrete technical plans (PLAN.md), and decomposes work into atomic,
  dependency-ordered parallel Waves (TASKS.md) ready for fresh-context execution.
---

# Atelier Spec — Spec-Driven Architecture & Wave Planning

Use this skill after `atelier-spark` (or whenever a requirement is clear enough to architect). Never jump straight from a chat prompt into multi-file edits without a verified plan.

---

## Step 1 — Lock or Read `BUILDER.md`
- If `BUILDER.md` exists in the project root, read it and obey its stack invariants, boundaries, verification commands, and dials.
- If `BUILDER.md` does not exist on a new project, generate one from [spec-constitution.md](../atelier-builder/references/spec-constitution.md) and confirm it with the user.

---

## Step 2 — Write Technology-Agnostic `SPEC.md` (What & Why)
Keep `SPEC.md` focused strictly on observable behavior—no implementation details yet:
1. **User Outcomes & Flows:** Who does what, and what happens next.
2. **Functional Requirements:** Numbered, testable statements (`FR-1`, `FR-2`, ...).
3. **Edge Cases & Error States:** Empty states, invalid inputs, timeouts, concurrency, permissions.
4. **Acceptance Criteria:** Concrete, binary pass/fail checks.
5. **Delta Spec (for existing codebases):** Explicitly list `ADDED`, `MODIFIED`, `REMOVED`, and `INVARIANTS` (what must NOT break).

If any requirement is ambiguous, mark it `[NEEDS CLARIFICATION]` and resolve it with the user before Step 3.

---

## Step 3 — Write Technical `PLAN.md` (How)
Translate `SPEC.md` into a concrete blueprint clear enough for a contextless engineer:
- **Exact File Map:** Every file to create, modify, or delete, with its single responsibility.
- **Interfaces & Data Models:** Concrete TypeScript/Python/SQL types, API contracts, and state transitions.
- **Search-Before-Building Check:** Existing helpers, libraries, and patterns being reused.
- **Verification Strategy:** Exact unit, integration, and manual/E2E checks proving each `FR-*`.

---

## Step 4 — Decompose into Parallel Waves (`TASKS.md`)
Break `PLAN.md` into small, atomic tasks (each completable in a single clean commit and a single fresh-context session):

```markdown
## Wave 1 — Foundations (Parallel)
- [ ] T1: Create domain schema & validation (`src/schemas/item.ts`) — Verify: `npm test -- item.schema`
- [ ] T2: Add migration & store adapter (`src/db/items.ts`) — Verify: `npm test -- items.db`

## Wave 2 — Core Logic (Depends on Wave 1)
- [ ] T3: Implement service & edge-case handling (`src/services/items.ts`) — Verify: `npm test -- items.service`

## Wave 3 — Wiring & E2E (Depends on Wave 2)
- [ ] T4: Connect API/UI & run full suite — Verify: `npm run typecheck && npm test && npm run build`
```

**Wave Invariants:**
- Tasks within the same wave must edit disjoint files to allow safe parallel execution.
- Every task includes its exact verification command.
- Present `SPEC.md`, `PLAN.md`, and `TASKS.md` in digestible chunks for user sign-off before handing off to `atelier-build`.
