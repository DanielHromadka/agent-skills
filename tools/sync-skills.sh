#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
SKILLS_DIR="$ROOT/skills"
TARGET="all"
DRY_RUN=0
BACKUP_STAMP="$(date +%Y%m%d-%H%M%S)"

usage() {
  cat <<'EOF'
Usage: tools/sync-skills.sh [--target openclaw|codex|claude|opencode|all] [--dry-run]

Publishes canonical skills from ./skills into local agent runtime folders.
EOF
}

while [[ $# -gt 0 ]]; do
  case "$1" in
    --target)
      TARGET="${2:-}"
      shift 2
      ;;
    --dry-run)
      DRY_RUN=1
      shift
      ;;
    -h|--help)
      usage
      exit 0
      ;;
    *)
      usage >&2
      exit 2
      ;;
  esac
done

case "$TARGET" in
  openclaw|codex|claude|opencode|all) ;;
  *) echo "Unknown target: $TARGET" >&2; exit 2 ;;
esac

run() {
  if [[ "$DRY_RUN" -eq 1 ]]; then
    printf '[dry-run] %q' "$1"
    shift
    for arg in "$@"; do
      printf ' %q' "$arg"
    done
    printf '\n'
  else
    "$@"
  fi
}

target_path() {
  case "$1" in
    openclaw) printf '%s\n' "$HOME/.openclaw/workspace/skills" ;;
    codex) printf '%s\n' "${CODEX_HOME:-$HOME/.codex}/skills" ;;
    claude) printf '%s\n' "$HOME/.claude/skills" ;;
    opencode) printf '%s\n' "$HOME/.opencode/skills" ;;
  esac
}

publish_skill() {
  local runtime="$1"
  local skill_dir="$2"
  local name dest parent backup_parent

  name="$(basename "$skill_dir")"
  parent="$(target_path "$runtime")"
  dest="$parent/$name"
  backup_parent="$parent/.sync-backups/$BACKUP_STAMP"

  run mkdir -p "$parent"
  if [[ -e "$dest" ]]; then
    run mkdir -p "$backup_parent"
    run mv "$dest" "$backup_parent/$name"
  fi
  run mkdir -p "$dest"
  run cp "$skill_dir/SKILL.md" "$dest/SKILL.md"

  for optional in references scripts assets agents; do
    if [[ -e "$skill_dir/$optional" ]]; then
      run cp -R "$skill_dir/$optional" "$dest/$optional"
    fi
  done

  printf 'Published %s -> %s\n' "$name" "$dest"
}

"$ROOT/tools/validate-skills.sh"

runtimes=()
if [[ "$TARGET" == "all" ]]; then
  runtimes=(openclaw codex claude opencode)
else
  runtimes=("$TARGET")
fi

for skill_dir in "$SKILLS_DIR"/*; do
  [[ -d "$skill_dir" ]] || continue
  for runtime in "${runtimes[@]}"; do
    publish_skill "$runtime" "$skill_dir"
  done
done
