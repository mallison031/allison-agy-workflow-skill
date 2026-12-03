#!/usr/bin/env bash
set -euo pipefail

REPO_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
SKILL_SRC="$REPO_ROOT/skills/allison-workflow"

if [[ ! -f "$SKILL_SRC/SKILL.md" ]]; then
  echo "Error: SKILL.md not found at $SKILL_SRC" >&2
  exit 1
fi

for target_dir in "$HOME/.gemini/skills" "$HOME/.agents/skills"; do
  mkdir -p "$target_dir"
  ln -sfn "$SKILL_SRC" "$target_dir/allison-workflow"
  echo "Linked $target_dir/allison-workflow -> $SKILL_SRC"
done
