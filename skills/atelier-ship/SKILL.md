---
name: atelier-ship
description: >
  Evidence-based verification, dual-stage code review, destructive-command
  guardrails, and proof-carrying PR skill. Guarantees nothing is declared done
  without fresh empirical proof and independent spec + quality auditing.
---

# Atelier Ship — Evidence-Based Review, QA & Proof-Carrying Delivery

Use this skill before declaring any feature, fix, or refactor complete, and before opening a PR or merging a branch.

---

## Step 1 — Fresh Verification Suite (The Proof Law)
Never rely on earlier runs or mental execution. Run every verification command defined in `BUILDER.md` *after* the final edit:
1. Typecheck
2. Linter / formatter check
3. Unit & integration tests
4. Production build
5. Live smoke test / browser QA (for UI or API flows)

Record exact commands, exit codes, and summary outputs. If any check could not run, document it explicitly as an **Unverified Gap**.

---

## Step 2 — Dual-Stage Code Review

Inspect `git diff` (prefer an independent fresh-context reviewer subagent for large diffs) in two strict passes:

### Pass 1: Spec Compliance
- Compare the diff line-by-line against `SPEC.md` and acceptance criteria.
- Flag any missing requirement, unhandled error path, or unrequested scope creep.

### Pass 2: Code Quality & Security
- Audit for:
  - **Security:** Injection, auth/authz bypass, secret exposure, unsafe file/shell operations, SSRF/XSS.
  - **Reliability:** Race conditions, unhandled promise rejections, resource leaks, boundary/null bugs.
  - **Clarity:** Dead code, leftover debug logs, overly clever or tangled logic.
- Triage findings into `P0 (Blocker)`, `P1 (High)`, `P2 (Medium)`, `P3 (Nit)`.
- **Hard Rule:** Zero `P0` and zero unresolved `P1` findings may ship.

---

## Step 3 — Destructive-Command & Release Guardrail Check
Before running any merge, migration, deploy, publish, or history rewrite:
- Check for irreversible operations (`git push --force`, `DROP TABLE`, `rm -rf`, production deploys, secret rotation, public package publish).
- **Hard Stop:** Present the exact command, target environment, blast radius, and rollback plan, and wait for explicit human confirmation.

---

## Step 4 — Emit Evidence-Carrying PR / Handoff Summary

```markdown
## Summary
- [What changed and why — 2 to 4 crisp bullets]

## Spec Coverage
- [Checklist mapping FR-* / acceptance criteria to implemented files]

## Verification Evidence
- `npm run typecheck` -> PASS (0 errors)
- `npm test` -> PASS (42/42 tests)
- `npm run build` -> PASS
- [Manual/QA proof or explicit unverified gaps]

## Risks & Rollback
- [Migration notes, breaking changes, or `git revert <sha>`]
```

After shipping, invoke `atelier-compound` to capture what the repository learned.
