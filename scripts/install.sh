#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO_ROOT="$(cd "$SCRIPT_DIR/.." && pwd)"
SOURCE_SKILLS="$REPO_ROOT/skills"
if [[ ! -d "$SOURCE_SKILLS" ]]; then
  SOURCE_SKILLS="$REPO_ROOT/.agents/skills"
fi
SOURCE_TEMPLATES="$REPO_ROOT/templates/.t3"
SOURCE_AGENTS_MD="$REPO_ROOT/AGENTS.md"

TARGET_DIR="$(pwd)"
GLOBAL_MODE=0
FORCE_MODE=0
LINK_CODEX=0
LINK_GEMINI=0
LINK_CLAUDE=0

usage() {
  cat <<'EOF'
Usage: install.sh [OPTIONS]
  --target <dir>   Target repository directory (default: current directory)
  --global         Install core skills into ~/.agents/skills
  --link-codex     With --global, also copy into ~/.codex/skills
  --link-gemini    With --global, also copy into ~/.gemini/config/skills
  --link-claude    Also copy into .claude/skills (or ~/.claude/skills with --global)
  --force          Overwrite existing skill/template files
  -h, --help       Show this help
EOF
}

while [[ $# -gt 0 ]]; do
  case "$1" in
    --target)
      TARGET_DIR="$2"
      shift 2
      ;;
    --global)
      GLOBAL_MODE=1
      shift
      ;;
    --link-codex)
      LINK_CODEX=1
      shift
      ;;
    --link-gemini)
      LINK_GEMINI=1
      shift
      ;;
    --link-claude)
      LINK_CLAUDE=1
      shift
      ;;
    --force)
      FORCE_MODE=1
      shift
      ;;
    -h|--help)
      usage
      exit 0
      ;;
    *)
      echo "Unknown option: $1" >&2
      usage >&2
      exit 1
      ;;
  esac
done

copy_skills() {
  local dest_root="$1"
  mkdir -p "$dest_root"
  for skill_dir in "$SOURCE_SKILLS"/*/; do
    local name
    name="$(basename "$skill_dir")"
    local dest="$dest_root/$name"
    if [[ -d "$dest" && "$FORCE_MODE" -eq 0 ]]; then
      echo "SKIP existing skill (use --force to overwrite): $dest"
    else
      rm -rf "$dest"
      cp -R "${skill_dir%/}" "$dest"
      echo "INSTALLED skill: $name -> $dest"
    fi
  done
}

if [[ "$GLOBAL_MODE" -eq 1 ]]; then
  copy_skills "$HOME/.agents/skills"
  if [[ "$LINK_CODEX" -eq 1 ]]; then
    copy_skills "$HOME/.codex/skills"
  fi
  if [[ "$LINK_GEMINI" -eq 1 ]]; then
    copy_skills "$HOME/.gemini/config/skills"
  fi
  if [[ "$LINK_CLAUDE" -eq 1 ]]; then
    copy_skills "$HOME/.claude/skills"
  fi
  echo "Global installation complete."
  exit 0
fi

mkdir -p "$TARGET_DIR"
copy_skills "$TARGET_DIR/.agents/skills"
if [[ "$LINK_CLAUDE" -eq 1 ]]; then
  copy_skills "$TARGET_DIR/.claude/skills"
fi

if [[ -d "$SOURCE_TEMPLATES" ]]; then
  mkdir -p "$TARGET_DIR/.t3"
  while IFS= read -r -d '' file; do
    rel="${file#"$SOURCE_TEMPLATES"/}"
    dest="$TARGET_DIR/.t3/$rel"
    mkdir -p "$(dirname "$dest")"
    if [[ -f "$dest" && ( "$FORCE_MODE" -eq 0 || "$rel" == "PROJECT_READINESS.md" || "$rel" == "handoffs/REVIEWS.md" || "$rel" == "HANDOFF.md" || "$rel" == "ORCHESTRATOR_CONFIG.md" ) ]]; then
      echo "KEEP existing file: $dest"
    else
      cp "$file" "$dest"
      echo "COPIED template: $rel -> $dest"
    fi
  done < <(find "$SOURCE_TEMPLATES" -type f -print0)
fi

if [[ -f "$SOURCE_AGENTS_MD" ]]; then
  if [[ -f "$TARGET_DIR/AGENTS.md" && "$FORCE_MODE" -eq 0 ]]; then
    echo "KEEP existing AGENTS.md: $TARGET_DIR/AGENTS.md"
  else
    cp "$SOURCE_AGENTS_MD" "$TARGET_DIR/AGENTS.md"
    echo "COPIED AGENTS.md -> $TARGET_DIR/AGENTS.md"
  fi
fi

echo "Project-local installation complete at: $TARGET_DIR"
