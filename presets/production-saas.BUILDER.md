# BUILDER.md — Production SaaS Preset

> High-rigor, multi-session SaaS engineering preset. Full Spec-Driven Development, wave-based parallel execution, strict TDD, dual-stage review, and compounding memory.

## 1. Project Identity
- **Mode:** `ARCHITECT`
- **Posture:** Zero-drift architecture, explicit data contracts, exhaustive edge-case coverage, and production-grade observability.

## 2. Builder Dials (1–10)
- `SPEC_RIGOR`: 9
- `AUTONOMY_LEVEL`: 6
- `VERIFICATION_DEPTH`: 9

## 3. Engineering Invariants
- **Gated SDD:** No multi-file feature work begins without signed-off `SPEC.md`, `PLAN.md`, and wave-ordered `TASKS.md`.
- **Strict Red-Green-Refactor TDD:** Every behavioral change and bug fix begins with a failing automated test.
- **Fresh-Context Waves:** Dispatch parallel tasks across disjoint files in fresh-context subagents; enforce wave gates before proceeding.
- **Hard Architectural Boundaries:** Keep domain logic pure and decoupled from transport/UI layers; enforce authz and input validation at every entry point.

## 4. Verification Floor
- Required before any PR: full `typecheck`, `lint`, unit + integration tests, production `build`, and dual-stage review (Spec Compliance + Security/Quality).
- Every PR must carry verification evidence and a documented rollback plan.

## 5. Safety Guardrails
- Work in isolated branches or `git worktree`s for large changes.
- Hard stop before destructive DB migrations, force-pushes, secret rotations, or production deploys.

## 6. Compounded Instincts & Gotchas
- *(Record non-obvious root causes in `docs/learnings/` and promote recurring rules here via `atelier-compound`.)*
