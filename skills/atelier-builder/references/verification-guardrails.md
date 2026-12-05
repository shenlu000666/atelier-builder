# Verification, Dual-Stage Review & Safety Guardrails

Unverified AI code is a liability. Shipping requires **fresh empirical proof**, **independent review**, and **strict safety boundaries**.

---

## 1. Verification Before Completion (The Proof Law)

**Never claim a task is complete, fixed, or passing based on memory, intuition, or an earlier run.**

Before reporting completion:
1. Run the actual verification commands (`typecheck`, `lint`, `unit/integration tests`, `build`, or live smoke test) *after* the final edit.
2. Inspect the full exit code and output—not just the last line.
3. If a check cannot be run (e.g., missing credentials or external service), state that explicitly as an **unverified gap** rather than implying it passed.

---

## 2. Dual-Stage Code Review

Run two distinct review passes—never mash them into one vague skim:

### Stage A — Spec Compliance Review (First)
Check the diff strictly against `SPEC.md` and acceptance criteria:
- Is every required behavior implemented?
- Are all specified edge cases and error states handled?
- Did any unrequested scope creep or silent behavior change sneak in?

### Stage B — Code Quality & Security Review (Second)
Once spec compliance passes, audit engineering craft:
- **Correctness & Edge Cases:** Null/empty handling, concurrency/races, timezone/encoding, boundary limits.
- **Security:** Injection (SQL/shell/XSS), auth/authz checks, secret leakage, path traversal, SSRF, unsafe deserialization.
- **Maintainability:** Clear naming, cohesive functions, no dead code, no leaked debug logs.
- **Severity Triage:**
  - `P0 (Blocker)`: Security flaw, data loss, broken build, or failed spec requirement — must fix before ship.
  - `P1 (High)`: Missing edge case, brittle logic, missing regression test — fix before merge.
  - `P2 (Medium)`: Readability or minor perf improvement — fix if cheap, otherwise log.
  - `P3 (Nit)`: Style preference — optional.

---

## 3. Destructive-Command & Security Guardrails

Treat irreversible or high-blast-radius operations as **Hard Stops** requiring explicit user confirmation:
- **Git & VCS:** `git push --force`, `git reset --hard`, `git clean -fd`, deleting remote branches, rewriting shared history.
- **Data & Infra:** `DROP TABLE`, `TRUNCATE`, destructive migrations, `rm -rf` outside disposable scratch dirs, production deployments, modifying IAM/firewall rules.
- **Secrets & Supply Chain:** Never commit `.env` files, API keys, tokens, or private keys. Inspect new dependencies before adding them.

---

## 4. Evidence-Carrying PRs & Handoffs

Every pull request or completion summary must carry its own proof:
- **What & Why:** 2–4 concise bullets explaining the problem solved and architectural choice.
- **Scope:** Key files changed and any intentional non-goals.
- **Verification Evidence:** Exact commands executed and observed results (pass counts, build status, screenshot/trace if UI).
- **Risk & Rollback:** Any migration steps, breaking changes, or rollback path.
