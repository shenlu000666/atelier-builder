# BUILDER.md — Brownfield Refactor Preset

> Safe, surgical engineering preset for existing or legacy codebases. Protects existing invariants with Delta Specs, characterization tests, and minimal diffs.

## 1. Project Identity
- **Mode:** `SHIP`
- **Posture:** Never break working production behavior. Understand first, lock invariants with tests, then refactor in small atomic commits.

## 2. Builder Dials (1–10)
- `SPEC_RIGOR`: 7
- `AUTONOMY_LEVEL`: 5
- `VERIFICATION_DEPTH`: 8

## 3. Engineering Invariants
- **Research First:** Trace all callers, side effects, and hidden coupling before proposing changes.
- **Delta Specs:** Document `ADDED`, `MODIFIED`, `REMOVED`, and `INVARIANTS` explicitly before editing.
- **Characterization Tests First:** If target code lacks tests, write tests capturing current observable behavior *before* refactoring.
- **Separate Behavior from Structure:** Never mix mechanical refactors/renames with behavioral changes in the same commit.

## 4. Verification Floor
- Run existing test suites + new characterization/regression tests + typecheck + build after every atomic step.
- Dual-stage review must explicitly confirm zero unintended regressions in untouched modules.

## 5. Safety Guardrails
- Hard stop before modifying shared schemas, public contracts, auth middleware, or deleting legacy code paths without verified zero callers.

## 6. Compounded Instincts & Gotchas
- *(Document discovered legacy quirks and tribal knowledge in `docs/learnings/` via `atelier-compound`.)*
