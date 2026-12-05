# Execution Discipline: TDD, YAGNI & Systematic Debugging

Writing code fast is easy; writing code that stays clean, minimal, and rock-solid under change requires non-negotiable engineering discipline.

---

## 1. Strict Red-Green-Refactor TDD

For every behavioral change or bug fix (when `VERIFICATION_DEPTH >= 4`):

1. **RED — Write the failing test first.**
   - Encode the exact requirement or bug reproduction as an automated test.
   - Run the test and **confirm it fails for the expected reason** (not a syntax error or misconfigured mock).
2. **GREEN — Write the minimal code to pass.**
   - Implement the cleanest, most direct code that satisfies the test and covers the requirement's edge cases.
   - Run the test suite and verify green.
3. **REFACTOR — Clean up under green tests.**
   - Remove duplication, tighten naming, simplify control flow—while keeping tests green after every step.

**Why TDD matters even more for AI agents:** Without a failing test first, agents easily write tautological tests that merely mirror buggy implementation details.

---

## 2. YAGNI, DRY & Diff Hygiene

- **YAGNI (You Aren't Gonna Need It):** Do not build plugin systems, generic factories, feature flags, or fallback chains for hypothetical future requirements.
- **Rule of Three (Pragmatic DRY):** Duplicate once if two callers might diverge; extract a shared abstraction when a third genuine caller appears or when the logic is a single source of truth (e.g., billing rules, auth checks).
- **Minimal Diff Principle:** Touch only the files required by the task. Never silently reformat unrelated files or rename symbols outside scope.
- **Fail Fast at Boundaries:** Validate untrusted input (HTTP, CLI, env vars, files) explicitly at the boundary; keep internal code clean and type-safe without redundant defensive clutter.

---

## 3. Systematic 4-Phase Debugging

When a test fails, a build breaks, or a bug appears, **never enter a random guess-and-patch loop**. Follow four strict phases:

### Phase 1 — Reproduce Reliably
- Capture the exact command, input, stack trace, and environment.
- Shrink the reproduction to the smallest possible failing test or script.

### Phase 2 — Isolate Root Cause
- Trace data flow backward from the symptom to the first point where actual state diverges from expected state.
- Use binary search (`git bisect`, targeted logging, or minimal isolation) rather than reading files aimlessly.
- **3-Strike Rule:** If two consecutive hypotheses fail, stop patching. Re-read the actual code and data flow from scratch; question your most basic assumption.

### Phase 3 — Fix Root Cause (Not Symptom)
- Fix the underlying invariant violation—never paper over it with `try/catch {}`, `sleep()`, or `|| ""` hacks.
- Ensure the regression test from Phase 1 now passes.

### Phase 4 — Check Blast Radius
- Search the codebase for the same anti-pattern in sibling modules.
- Run the full relevant test suite to confirm zero regressions.
