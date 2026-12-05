---
name: atelier-compound
description: >
  Post-ship knowledge compounding skill. Distills non-obvious bug fixes,
  architectural lessons, reusable instincts, and domain vocabulary back into
  the repository so every future build starts smarter and ships faster.
---

# Atelier Compound — Turn Every Ship into Permanent Leverage

Use this skill right after shipping a feature, resolving a tricky bug, or completing a refactor. The goal of **Compound Engineering** is simple: *make the next unit of work easier than the last.*

---

## Step 1 — Identify What Is Worth Compounding
Do **not** log trivial typos or obvious syntax fixes. Capture only high-leverage knowledge that will save future sessions time or prevent repeat failures:
1. **Non-Obvious Root Causes:** Subtle framework quirks, race conditions, environment traps, or integration gotchas.
2. **Reusable Patterns:** A clean architecture pattern, test harness helper, or query pattern worth repeating.
3. **Product & Domain Vocabulary:** New domain entities, states, or invariants that humans and agents must name consistently.
4. **Workflow Friction:** Missing verification scripts, unclear setup steps, or broken conventions discovered during the build.

If nothing genuinely non-obvious was learned, skip compounding cleanly—zero noise beats bloated docs.

---

## Step 2 — Write to the Right Memory Layer

1. **Deep Solution Doc (`docs/learnings/<slug>.md`):**
   - For any tricky bug or architectural pattern, write a concise structured doc with frontmatter (`title`, `category`, `tags`, `problem_type`, `date`, `status: active`) covering **Symptom -> Root Cause -> Solution & Pattern -> References**.
2. **Always-On Instinct (`BUILDER.md` Section 6):**
   - Promote a rule to a 1-line bullet in `BUILDER.md` *only* when it applies broadly across the repo or has bitten more than once.
   - Keep `BUILDER.md` instincts concise (under ~15 bullets) so they never bloat context.
3. **Domain Glossary (`CONCEPTS.md`):**
   - Add or refine shared domain terms with 1–3 sentences of crisp, unambiguous definition.
4. **Automate When Possible:**
   - The highest form of compounding is turning a prose rule into a **lint rule, type constraint, or automated test**. If an instinct can be enforced mechanically, prefer code over markdown.

---

## Step 3 — Refresh & Stale-Mark Existing Learnings
Whenever you touch a module that already has entries in `docs/learnings/` or `BUILDER.md`:
- If a learning is still accurate, leave it `status: active`.
- If a learning was superseded by a refactor and you verified the new behavior, update or archive it.
- If a learning looks outdated and you cannot immediately verify it, mark `status: stale` with a `stale_reason` note—**never silently trust or blindly delete unverified learnings**.

---

## Step 4 — Commit the Compounded Knowledge
Commit documentation and instinct updates cleanly (e.g., `docs(compound): record webhook idempotency pattern`) so every future agent and teammate inherits today's judgment automatically.
