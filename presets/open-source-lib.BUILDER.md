# BUILDER.md — Open-Source Library Preset

> API-first, strict TDD, semver-safe preset for SDKs, CLIs, and developer packages.

## 1. Project Identity
- **Mode:** `ARCHITECT`
- **Posture:** Public APIs are one-way doors. Optimize for developer ergonomics, rock-solid types, minimal dependencies, and backward compatibility.

## 2. Builder Dials (1–10)
- `SPEC_RIGOR`: 8
- `AUTONOMY_LEVEL`: 6
- `VERIFICATION_DEPTH`: 9

## 3. Engineering Invariants
- **API-First Specification:** Lock public function signatures, error classes, CLI flags, and return types in `SPEC.md` before writing implementation code.
- **Minimal Dependency Footprint:** Never add a runtime dependency when a small, well-tested standard-library helper suffices.
- **Strict TDD & Edge-Case Matrix:** Test invalid inputs, boundary values, concurrency, and cross-platform path/encoding behavior.
- **Semver Discipline:** Flag any breaking change explicitly; keep docs and examples synchronized with every API change.

## 4. Verification Floor
- Full typecheck, lint, unit + contract tests, package build/pack check, and README/example verification.

## 5. Safety Guardrails
- Hard stop before publishing to npm/PyPI/crates.io, tagging releases, or altering public exports.

## 6. Compounded Instincts & Gotchas
- *(Capture compatibility traps and edge-case patterns via `atelier-compound`.)*
