#!/usr/bin/env bash
set -euo pipefail

# Atelier Builder — Universal Agent Skill Installer (macOS / Linux)
# Usage:
#   ./scripts/install.sh --target /path/to/your-project --agent all --preset indie-mvp
#   ./scripts/install.sh --global --agent claude

TARGET_DIR="$(pwd)"
AGENT="all"
GLOBAL_MODE=false
PRESET=""

while [[ $# -gt 0 ]]; do
  case "$1" in
    --target)
      TARGET_DIR="$2"
      shift 2
      ;;
    --agent)
      AGENT="$2"
      shift 2
      ;;
    --global)
      GLOBAL_MODE=true
      shift
      ;;
    --preset)
      PRESET="$2"
      shift 2
      ;;
    -h|--help)
      echo "Atelier Builder Installer"
      echo ""
      echo "Options:"
      echo "  --target <dir>     Target project directory (default: current directory)"
      echo "  --agent <name>     antigravity | claude | cursor | codex | all (default: all)"
      echo "  --global           Install into user home directory (~/.claude, ~/.gemini, ~/.codex)"
      echo "  --preset <name>    Copy a BUILDER.md preset (indie-mvp | production-saas | open-source-lib | brownfield-refactor)"
      exit 0
      ;;
    *)
      echo "Unknown option: $1"
      exit 1
      ;;
  esac
done

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO_ROOT="$(cd "$SCRIPT_DIR/.." && pwd)"

copy_skills() {
  local dest="$1"
  mkdir -p "$dest"
  cp -R "$REPO_ROOT/skills/"* "$dest/"
  echo "  ✓ Installed skills -> $dest"
}

echo "Installing Atelier Builder (agent=$AGENT, global=$GLOBAL_MODE)..."

if [[ "$GLOBAL_MODE" == true ]]; then
  [[ "$AGENT" == "all" || "$AGENT" == "antigravity" ]] && copy_skills "$HOME/.gemini/antigravity/skills"
  [[ "$AGENT" == "all" || "$AGENT" == "claude" ]]      && copy_skills "$HOME/.claude/skills"
  [[ "$AGENT" == "all" || "$AGENT" == "codex" ]]       && copy_skills "$HOME/.codex/skills"
else
  mkdir -p "$TARGET_DIR"
  [[ "$AGENT" == "all" || "$AGENT" == "antigravity" ]] && copy_skills "$TARGET_DIR/.agent/skills"
  [[ "$AGENT" == "all" || "$AGENT" == "claude" ]]      && copy_skills "$TARGET_DIR/.claude/skills"
  [[ "$AGENT" == "all" || "$AGENT" == "codex" ]]       && copy_skills "$TARGET_DIR/.codex/skills"
  if [[ "$AGENT" == "all" || "$AGENT" == "cursor" ]]; then
    mkdir -p "$TARGET_DIR/.cursor/rules"
    cp "$REPO_ROOT/.cursor/rules/atelier-builder.mdc" "$TARGET_DIR/.cursor/rules/atelier-builder.mdc"
    echo "  ✓ Installed Cursor rule -> $TARGET_DIR/.cursor/rules/atelier-builder.mdc"
  fi
  if [[ ! -f "$TARGET_DIR/AGENTS.md" ]]; then
    cp "$REPO_ROOT/AGENTS.md" "$TARGET_DIR/AGENTS.md"
    echo "  ✓ Copied AGENTS.md -> $TARGET_DIR/AGENTS.md"
  fi
fi

if [[ -n "$PRESET" ]]; then
  PRESET_FILE="$REPO_ROOT/presets/${PRESET}.BUILDER.md"
  if [[ -f "$PRESET_FILE" ]]; then
    cp "$PRESET_FILE" "$TARGET_DIR/BUILDER.md"
    echo "  ✓ Applied preset '$PRESET' -> $TARGET_DIR/BUILDER.md"
  else
    echo "  ✗ Unknown preset: $PRESET"
    echo "    Available: indie-mvp, production-saas, open-source-lib, brownfield-refactor"
    exit 1
  fi
fi

echo "Done! Atelier Builder is ready."
