# AGENTS.md — Atelier Builder Engineering Instructions

Whenever you shape, architect, build, debug, review, or ship software in this repository, follow the **Atelier Builder** skill suite located in `skills/`.

## Routing
1. **Always start with `skills/atelier-builder/SKILL.md`** — establishes the 3 tunable builder dials (`SPEC_RIGOR`, `AUTONOMY_LEVEL`, `VERIFICATION_DEPTH`), routes between `SPIKE` / `SHIP` / `ARCHITECT` modes, and enforces the 6-phase Creator-to-Builder pipeline.
2. **Starting a new idea, product, or ambiguous feature?** Load `skills/atelier-spark/SKILL.md` first to challenge premises, sharpen scope, and lock a Spark Brief.
3. **Turning a brief into architecture and tasks?** Load `skills/atelier-spec/SKILL.md` to lock `BUILDER.md`, `SPEC.md`, `PLAN.md`, and wave-ordered `TASKS.md`.
4. **Implementing code or hunting down a bug?** Load `skills/atelier-build/SKILL.md` for wave execution, Red-Green-Refactor TDD, and systematic 4-phase debugging.
5. **Reviewing, verifying, or opening a PR?** Load `skills/atelier-ship/SKILL.md` for fresh empirical proof, dual-stage review, and destructive-command guardrails.
6. **Just shipped something non-trivial?** Load `skills/atelier-compound/SKILL.md` to capture learnings, instincts, and domain vocabulary back into the repository.

## Non-Negotiable Baselines
- Read `BUILDER.md` first if present; never drift from established invariants, verification commands, or safety boundaries.
- Search before building; never duplicate existing primitives or guess APIs.
- Follow **Complete Coverage, Minimal Code**—cover 100% of requirements and edge cases without speculative abstractions.
- Never claim "done", "fixed", or "passing" without running fresh verification commands after the final edit.
- Hard-stop for explicit human confirmation before irreversible or destructive commands.
