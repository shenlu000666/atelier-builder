---
name: atelier-build
description: >
  Disciplined software execution skill. Drives implementation from an approved
  plan using fresh-context parallel waves, strict Red-Green-Refactor TDD,
  YAGNI/DRY minimal diffs, atomic commits, git worktree isolation, and
  systematic 4-phase debugging.
---

# Atelier Build — Disciplined Execution, TDD & Systematic Debugging

Use this skill to turn an approved `PLAN.md` / `TASKS.md` into verified, clean, production-grade code—without context rot, shortcuts, or speculative bloat.

---

## 1. Execution Protocol (Wave by Wave)

1. **Read Constraints First:** Load `BUILDER.md` and the current wave's tasks from `TASKS.md`. Do not load unrelated files.
2. **Isolate When Appropriate:** For high-risk or multi-wave features (`ARCHITECT` mode), work in a dedicated git branch or `git worktree` so `main` stays clean.
3. **Dispatch Fresh Contexts (Anti-Context-Rot):**
   - Keep the main orchestrator lean—track wave progress, verify gates, and integrate results.
   - Delegate independent tasks inside a wave to fresh-context subagents (when available), passing only `BUILDER.md` invariants, the exact task spec, and target file paths.
4. **Enforce Wave Gates:** Do not start Wave N+1 until every task in Wave N passes its verification command and typecheck/lint.

---

## 2. Red-Green-Refactor TDD Loop (Per Task)

For every task with behavioral logic:
1. **RED:** Write the test encoding the task's acceptance criteria and key edge cases. Run it and confirm it fails for the right reason.
2. **GREEN:** Write the minimal, complete implementation that satisfies the requirement and passes all tests.
3. **REFACTOR:** Tighten naming, remove duplication, simplify branching—re-running tests to confirm green.
4. **ATOMIC COMMIT:** Commit the verified task cleanly before moving to the next task.

**Strict Code Hygiene:**
- **Complete Coverage, Minimal Code:** Handle every specified edge case and error path; add zero speculative abstractions or unused parameters.
- **Boundary Validation Only:** Validate external inputs at system boundaries; trust internal types.
- **Respect Scope:** Never reformat or refactor unrelated files inside a feature task.

---

## 3. Systematic 4-Phase Debugging (When Anything Breaks)

Never guess-and-patch. When a test, build, or runtime behavior fails:
1. **Reproduce:** Capture the minimal failing test or exact command + stack trace.
2. **Isolate:** Trace backward from the failure to the exact line where actual state diverges from expected state.
   - **3-Strike Rule:** If two hypotheses fail, stop editing. Re-read the code path and question your assumptions from first principles.
3. **Fix Root Cause:** Repair the broken invariant—never hide it with empty `catch` blocks, arbitrary timeouts, or hacky fallbacks. Add a permanent regression test.
4. **Verify Blast Radius:** Check sibling modules for the same pattern and re-run the full relevant test suite.

---

## 4. Handoff to `atelier-ship`
Once all waves pass and `TASKS.md` is checked off, hand off to `atelier-ship` for dual-stage review, safety audit, and evidence-backed shipping.
