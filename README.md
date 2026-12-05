# Atelier Builder

> **The unified open-source Agent Skill suite for Founder-Grade AI Product Creation, Spec-Driven Architecture, Anti-Context-Rot Execution, Evidence-Based Shipping, and Compounding Memory.**

[![License: MIT](https://img.shields.io/badge/License-MIT-black.svg)](LICENSE)
[![Agent Skills Compatible](https://img.shields.io/badge/Agent_Skills-Antigravity_%7C_Claude_Code_%7C_Cursor_%7C_Codex-10b981.svg)](#quick-install)
[![Sister Project: Atelier UI](https://img.shields.io/badge/Sister_Suite-Atelier_UI-6366f1.svg)](https://github.com/shenlu000666/atelier-ui)

Out of the box, AI coding agents default to **"vibe coding"**—jumping straight into edits on vague prompts, skipping edge cases, accumulating context rot across long chats, claiming "tests pass" without running them, and forgetting every hard-won lesson the moment a new session starts.

**Atelier Builder** synthesizes and harmonizes the best ideas from **6 leading open-source AI engineering methodologies** into a single, conflict-free, modular skill suite that elevates AI agents into disciplined **Creators & Builders**—working seamlessly across **Antigravity, Claude Code, Cursor, Codex, Windsurf, and any `AGENTS.md`-compatible agent**.

---

## Why Atelier Builder?

Great open-source AI engineering frameworks each nail one dimension of building software—and naively stacking them creates friction (e.g., heavyweight enterprise spec ceremony colliding with rapid founder spikes, or parallel execution colliding with single-thread chat history).

Atelier Builder resolves those tensions cleanly through four core mechanisms:

1. **Mode Router (`SPIKE` | `SHIP` | `ARCHITECT`):** Automatically calibrates engineering ceremony between throwaway experience prototypes, high-velocity daily feature shipping, and multi-session platform architecture.
2. **3 Tunable Builder Dials (`1–10`):** Steer `SPEC_RIGOR`, `AUTONOMY_LEVEL`, and `VERIFICATION_DEPTH` numerically instead of repeating vague instructions like *"be careful and thorough"*.
3. **Zero-Drift `BUILDER.md` + Compounding Memory:** Locks stack invariants, verification commands, and high-signal instincts in a root `BUILDER.md`, backed by structured `docs/learnings/` solution docs so every shipped feature makes the next one easier.
4. **Progressive Disclosure Architecture:** A crisp orchestrator skill (`atelier-builder`) backed by 6 focused reference guides and 5 dedicated workflow skills—zero context bloat.

---

## What's Inside

```text
atelier-builder/
├── skills/
│   ├── atelier-builder/                    # Core orchestrator skill + 6 deep references
│   │   ├── SKILL.md                        # Dials, Mode Router, 6-Phase Creator-to-Builder Pipeline
│   │   └── references/
│   │       ├── creator-ethos.md            # Founder judgment, Boil the Ocean, Search Before Building
│   │       ├── spec-constitution.md        # SDD pipeline & BUILDER.md constitution template
│   │       ├── context-engineering.md      # Anti-context-rot, fresh-context waves, atomic commits
│   │       ├── execution-tdd-debug.md      # Red-Green-Refactor TDD, YAGNI/DRY, 4-phase debugging
│   │       ├── verification-guardrails.md  # Proof law, dual-stage review, destructive-command guards
│   │       └── compound-memory.md          # Solution docs, instincts, stale-marking, glossary
│   ├── atelier-spark/                      # Creator ideation, premise challenge & experience prototypes
│   ├── atelier-spec/                       # BUILDER.md constitution, SPEC.md, PLAN.md & parallel Waves
│   ├── atelier-build/                      # Wave execution, strict TDD & systematic debugging
│   ├── atelier-ship/                       # Fresh proof, dual-stage review, safety guards & PR evidence
│   └── atelier-compound/                   # Post-ship learning capture & instinct promotion
├── presets/                                # Drop-in BUILDER.md presets
│   ├── indie-mvp.BUILDER.md                # Fast 0->1 solo creator & founder shipping
│   ├── production-saas.BUILDER.md          # Full SDD + high verification SaaS engineering
│   ├── open-source-lib.BUILDER.md          # API-first, strict TDD, semver & docs discipline
│   └── brownfield-refactor.BUILDER.md      # Delta specs & characterization tests for legacy repos
├── scripts/
│   ├── install.sh                          # macOS / Linux installer
│   └── install.ps1                         # Windows PowerShell installer
├── .cursor/rules/atelier-builder.mdc       # Ready-to-use Cursor rule
├── AGENTS.md                               # Universal agent entrypoint
└── CREDITS.md                              # Full attribution to all 6 upstream projects
```

---

## Quick Install

### Option 1: One-Command Project Install

**macOS / Linux:**
```bash
git clone https://github.com/shenlu000666/atelier-builder.git
./atelier-builder/scripts/install.sh --target /path/to/your-project --agent all --preset indie-mvp
```

**Windows (PowerShell):**
```powershell
git clone https://github.com/shenlu000666/atelier-builder.git
.\atelier-builder\scripts\install.ps1 -Target "C:\path\to\your-project" -Agent all -Preset indie-mvp
```

### Option 2: Global Install (Available in Every Project)

```bash
# macOS / Linux
./atelier-builder/scripts/install.sh --global --agent all

# Windows PowerShell
.\atelier-builder\scripts\install.ps1 -Global -Agent all
```

Supported `--agent` values: `antigravity`, `claude`, `cursor`, `codex`, `all`.

### Option 3: Manual Drop-In

Copy `skills/*` into your agent's skills directory:
- **Antigravity:** `.agent/skills/` (project) or `~/.gemini/antigravity/skills/` (global)
- **Claude Code:** `.claude/skills/` (project) or `~/.claude/skills/` (global)
- **Cursor:** `.cursor/rules/atelier-builder.mdc`
- **Codex / Universal:** `AGENTS.md` + `.codex/skills/`

---

## How to Use

### 1. Shape an Idea Like a Founder (`atelier-spark`)
> *"Use `atelier-spark` to challenge the premise of a local-first markdown bookmark manager, cut vanity scope, and produce a crisp Spark Brief."*

### 2. Lock Architecture & Parallel Waves (`atelier-spec`)
> *"Run `atelier-spec` on our Spark Brief. Create `BUILDER.md`, `SPEC.md`, `PLAN.md`, and wave-ordered `TASKS.md` before writing any code."*

### 3. Build with TDD & Zero Context Rot (`atelier-build`)
> *"Execute Wave 1 and Wave 2 using `atelier-build` with strict Red-Green-Refactor TDD and one atomic commit per task."*

### 4. Ship with Empirical Proof (`atelier-ship`)
> *"Run `atelier-ship` on the current branch—execute full verification, perform a dual-stage spec + security review, and draft an evidence-carrying PR summary."*

### 5. Compound Every Lesson (`atelier-compound`)
> *"Use `atelier-compound` to capture the SQLite WAL lock root cause we just fixed into `docs/learnings/` and promote a 1-line instinct into `BUILDER.md`."*

---

## Pair with Atelier UI

**Atelier Builder** focuses on **product creation, architecture, execution, verification, and compounding memory**. Pair it with its sister suite **[Atelier UI](https://github.com/shenlu000666/atelier-ui)** for studio-grade frontend aesthetics, anti-slop guardrails, and motion engineering.

---

## Credits & License

Synthesized with gratitude from `obra/superpowers`, `garrytan/gstack`, `github/spec-kit`, `open-gsd/gsd-core`, `affaan-m/ECC`, and `EveryInc/compound-engineering-plugin`. See [CREDITS.md](CREDITS.md) for full attribution.

Released under the [MIT License](LICENSE).
