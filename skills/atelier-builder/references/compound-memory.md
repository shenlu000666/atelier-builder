# Compounding Memory & Instincts

Most teams treat AI sessions as disposable: every chat starts from zero and repeats the same mistakes. **Compound Engineering** ensures that every shipped feature makes the *next* feature faster, safer, and cleaner.

---

## 1. The Compound Loop

```text
Spark -> Spec -> Build -> Ship -> COMPOUND -> (next Spark starts smarter)
```

After every non-trivial feature, tricky bug fix, or architectural decision, spend 2–5 minutes capturing what the repository should remember forever.

---

## 2. Three Layers of Repository Memory

| Layer | Where It Lives | What Belongs There |
| :--- | :--- | :--- |
| **1. Constitution & Instincts** | `BUILDER.md` (Section 6) | Short, high-signal, always-on rules ("Always use `UTC` timestamps in DB queries", "Use `createServerClient()` in Server Actions"). Keep under ~15 bullets to avoid context bloat. |
| **2. Solution Docs (Learnings)** | `docs/learnings/<slug>.md` | Deep write-ups of solved problems, root causes, and reusable patterns—retrieved on demand when working in that area. |
| **3. Domain Glossary** | `CONCEPTS.md` | Shared product & engineering vocabulary so humans and agents use exact, unambiguous terms. |

---

## 3. Solution Doc Format (`docs/learnings/<slug>.md`)

Keep each learning concise, searchable, and structured:

```markdown
---
title: Prevent duplicate webhook processing under retry bursts
category: backend
tags: [webhooks, idempotency, postgres]
problem_type: concurrency-bug
date: 2026-12-05
status: active
---

## Symptom
[What broke or what friction occurred]

## Root Cause
[The real underlying mechanism, not the surface symptom]

## Solution & Pattern
[The verified fix and the reusable rule to follow next time]

## References
- PR / Commit: [link or SHA]
- Key Files: [paths]
```

---

## 4. Instinct Lifecycle & Freshness (Anti-Stale Rule)

Memory rots if never pruned:
- **Promote:** When the same gotcha appears twice, promote it from a solution doc into a 1-line Instinct in `BUILDER.md`.
- **Mark Stale (Never Guess):** During periodic refreshes, if a Learning may no longer match the current codebase and cannot be verified immediately, set `status: stale` with a `stale_reason` note. Stale learnings remain searchable as historical context but are **never applied blindly as current guidance** until re-verified.
- **Prune:** Remove instincts that are now enforced automatically by a linter, type rule, or CI test (automated enforcement always beats prose reminders).
