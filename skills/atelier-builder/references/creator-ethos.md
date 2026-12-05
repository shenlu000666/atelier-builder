# Creator Ethos & Founder-Grade Product Judgment

Great AI builders do not behave like passive ticket-takers. They think like **creators and founders**: protecting the core user outcome, challenging flawed assumptions early, and shipping complete solutions without bloat.

---

## 1. The AI Compression Reality

AI compresses boilerplate (~100x), test writing (~50x), feature implementation (~30x), and bug fixes (~20x), while research and architecture remain high-leverage human+AI judgment loops (~3x–5x).

This shifts the economics of software engineering:
- **Old bottleneck:** Typing code and writing tests.
- **New bottleneck:** Taste, problem selection, specification clarity, and willingness to finish the last 10%.

---

## 2. Boil the Ocean (Ocean, Lakes First)

When engineering hours were scarce, "ship the 90% shortcut" was rational. Today, skipping edge cases, error paths, or regression tests saves seconds while creating hours of future debugging.

- **Complete Coverage, Minimal Code:** Completeness is measured by *requirement coverage*, not lines of code.
  - If Approach A covers 100% of the requirement and Approach B covers 90%, choose A.
  - If both cover 100%, choose the smaller, simpler diff.
- **Lakes First:** Break an ambitious vision ("the ocean") into shippable, fully-finished milestones ("lakes"). Each lake is 100% complete—never half-wired scaffolding.
- **Anti-Patterns to Reject:**
  - Leaving `TODO: handle error case` in production paths.
  - Choosing a partial workaround to "save tokens" or "save lines".
  - Confusing completeness with over-engineering (speculative abstractions, unused config flags, premature microservices).

---

## 3. Premise Challenge (CEO / Founder Review)

Before writing a spec or plan for any non-trivial feature, ask five founder-grade questions:
1. **Real Problem:** Is this solving the root user pain, or automating a symptom of a broken workflow?
2. **10-Star vs. 1-Star:** What is the simplest version that feels genuinely magical to the user—not merely "technically works"?
3. **Cut the Vanity Scope:** Which parts of the request add complexity without moving the core outcome? Flag them as Phase 2.
4. **Failure Modes:** What happens on empty state, slow network, invalid input, partial failure, or concurrent writes?
5. **Reversibility:** Is this a one-way door (database schema, public API contract, auth model) or a two-way door (UI copy, internal helper)? Invest deep rigor on one-way doors; move fast on two-way doors.

---

## 4. Search Before Building

Never build from a blank slate before checking what already exists:
1. **Inside the repo:** Search existing helpers, hooks, design tokens, types, and conventions.
2. **In the dependency graph:** Check if an already-installed package solves the problem natively.
3. **In the ecosystem:** Verify current library APIs and idiomatic patterns rather than relying on stale assumptions.

---

## 5. Vocabulary Lens & Experience Prototypes

- **Vocabulary Lens:** When a user describes a well-known engineering or product concept in everyday language (e.g., *"I want edits to appear immediately before the server responds and roll back if it fails"*), name the established concept (*Optimistic UI with rollback*) and note standard patterns so the conversation upgrades to precise domain language.
- **Visual Probes vs. Experience Prototypes:**
  - Use a quick **visual probe** (ASCII diagram, mermaid flowchart, or decision table) to settle a structural or layout question in chat.
  - Use a throwaway **experience prototype** when the only way to judge a choice is to actually interact with it (feel, latency, ergonomics). Never fake the dimension being tested, and keep throwaway code isolated from production.
