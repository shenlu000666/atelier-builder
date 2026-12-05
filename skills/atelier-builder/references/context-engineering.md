# Context Engineering & Wave-Based Execution

As an AI session fills its context window with file dumps, failed terminal traces, and abandoned explorations, reasoning quality degrades sharply (**Context Rot**). Elite AI builders engineer context intentionally.

---

## 1. Fighting Context Rot

1. **Progressive Disclosure:** Load only the skill, reference, and source files needed for the current phase. Never dump entire repositories into chat.
2. **Artifact Handoffs Over Chat History:** Persist decisions into durable markdown files (`BUILDER.md`, `SPEC.md`, `PLAN.md`, `TASKS.md`, `docs/learnings/`). Fresh sessions read the artifact—not 200 turns of noisy chat.
3. **Fresh-Context Subagents:** Keep the main conversation lean as the **Orchestrator**. Dispatch heavy codebase exploration, independent task execution, and unbiased code reviews to subagents that start with a clean context window and return concise, structured results.
4. **Compact State Checkpoints:** When a long build spans multiple phases, maintain a compact `STATE.md` (or task ledger) recording:
   - Current phase & active wave
   - Completed tasks + commit SHAs
   - Open blockers or deferred decisions

---

## 2. Wave-Based Parallel Execution

Group atomic tasks from `TASKS.md` into dependency-ordered **Waves**:

```text
Wave 1 (Foundations — parallel):
  - [T1] Define domain types & Zod schemas (src/types/order.ts)
  - [T2] Add database migration & repository interface (src/db/orders.ts)

Wave 2 (Core Logic — depends on Wave 1, parallel):
  - [T3] Implement order pricing service + unit tests (src/services/pricing.ts)
  - [T4] Implement order API endpoints + integration tests (src/api/orders.ts)

Wave 3 (Integration & Polish — depends on Wave 2):
  - [T5] Wire UI checkout flow + E2E verification
```

**Wave Execution Rules:**
- Tasks inside the **same wave** must touch disjoint files (or clearly non-overlapping modules) so parallel workers never create merge conflicts.
- Every worker receives only: (a) `BUILDER.md` invariants, (b) the exact task spec + acceptance criteria, and (c) the specific files it needs.
- **Wave Gate:** Do not start Wave N+1 until Wave N passes tests, typecheck, and spec compliance review.

---

## 3. Git Worktrees & Atomic Commits

- **Worktree Isolation (for risky or parallel work):** Use `git worktree` to isolate feature branches or parallel agents so the main working tree stays clean and runnable.
- **One Task = One Atomic Commit:** Commit each verified task with a clear message (`feat(orders): add tiered discount calculator with unit tests`). Atomic commits make `git bisect`, code review, and instant rollback effortless.
- **Never Mix Refactors with Behavior Changes:** Put formatting or mechanical renames in their own commit separate from functional changes.
