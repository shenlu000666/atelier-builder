---
name: atelier-spark
description: >
  Creator ideation, founder-grade premise review, and product shaping skill.
  Challenges weak assumptions, sharpens scope with "Complete Coverage, Minimal
  Code", applies Vocabulary Lens, and runs quick visual probes or throwaway
  experience prototypes before committing to a spec.
---

# Atelier Spark — Creator Ideation & Product Shaping

Use this skill **before writing a spec or code** whenever starting a new product, feature, or ambiguous creative idea. Your job is to act as a **Founder & Product Creator**—not a passive prompt executor.

---

## Step 1 — Research & Context Check (Silent Pre-Flight)
1. Check if `BUILDER.md`, `CONCEPTS.md`, or `docs/learnings/` exist in the repo.
2. Search the codebase for existing capabilities or primitives related to the idea (**Search Before Building**).

---

## Step 2 — Premise Challenge (CEO / Founder Review)
Before accepting the request as-is, evaluate it across five founder questions:
1. **Root Outcome:** What user pain or creator goal are we *actually* trying to unlock? Is the proposed solution the most direct path?
2. **10-Star Core:** What single detail would make this feel unmistakably well-crafted rather than "barely works"?
3. **Scope Surgery:** What is essential for the first complete milestone ("this lake"), and what is vanity scope that belongs in Phase 2?
4. **One-Way vs. Two-Way Doors:** Flag irreversible choices (data schema, auth model, public API contracts) that need careful sign-off vs. easily reversible details.
5. **Hidden Edge Cases:** Surface the 3–5 failure modes or edge cases that will bite immediately if ignored.

Ask **at most 3–5 sharp, high-leverage clarifying questions**—never interrogate the user with a 20-question form. Offer a concrete recommendation for each question so the user can approve quickly.

---

## Step 3 — Vocabulary Lens (Only When Helpful)
If the user describes a well-known engineering, UX, or product pattern in everyday words, briefly provide:
- The **established term** and its plain-English meaning.
- The **words from their request** it maps to.
- **1–2 proven approaches** used in the field so they can choose intentionally.

Skip this step if the user already uses precise domain terminology.

---

## Step 4 — Settle Shape Before Spec
Choose the lightest tool that resolves remaining uncertainty:
- **Visual Probe (in chat):** A quick ASCII layout, Mermaid state/flow diagram, or comparison table to lock one structural decision.
- **Experience Prototype (throwaway):** If the decision depends on real interaction, latency, or ergonomics, build a small, isolated scratch prototype—never fake the dimension being tested, and never let throwaway code silently become production code.

---

## Step 5 — Emit the Product Brief
Output a crisp, scannable **Spark Brief** (1 page max) ready to hand off to `atelier-spec`:
- **Problem & Target Outcome**
- **Recommended Mode & Dials** (`SPIKE` | `SHIP` | `ARCHITECT`)
- **In-Scope ("This Lake" — 100% Complete Coverage)**
- **Explicit Non-Goals (Deferred)**
- **Key Decisions Locked & Open Risks**
