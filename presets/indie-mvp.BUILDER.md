# BUILDER.md — Indie MVP Preset

> High-velocity solo creator & founder preset. Ships 0->1 products fast with complete core flows, zero over-engineering, and evidence-backed delivery.

## 1. Project Identity
- **Mode:** `SHIP`
- **Posture:** Complete coverage on the core user journey ("this lake"), ruthless deferral of vanity scope.

## 2. Builder Dials (1–10)
- `SPEC_RIGOR`: 4
- `AUTONOMY_LEVEL`: 8
- `VERIFICATION_DEPTH`: 6

## 3. Engineering Invariants
- **Search Before Building:** Prefer batteries-included libraries and platform primitives over custom infrastructure.
- **Complete Coverage, Minimal Code:** Finish happy paths, error states, and empty states cleanly; ban speculative abstractions and premature microservices.
- **Atomic Commits:** One verified feature slice per commit so rollbacks are instant.

## 4. Verification Floor
- Run typecheck, lint, unit tests for core domain logic, and a live smoke test of the primary user journey before declaring done.
- Zero `P0` security or data-loss issues; validate all external inputs at API boundaries.

## 5. Safety Guardrails
- Hard stop and require confirmation before: production DB migrations, `git push --force`, deleting user data, or changing billing/auth configuration.

## 6. Compounded Instincts & Gotchas
- *(Populated automatically via `atelier-compound` as you ship.)*
