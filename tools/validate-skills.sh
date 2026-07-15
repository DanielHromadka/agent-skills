#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
SKILLS_DIR="$ROOT/skills"

fail() {
  printf 'ERROR: %s\n' "$*" >&2
  exit 1
}

[[ -d "$SKILLS_DIR" ]] || fail "missing skills directory: $SKILLS_DIR"

found=0
for skill_dir in "$SKILLS_DIR"/*; do
  [[ -d "$skill_dir" ]] || continue
  found=1
  name="$(basename "$skill_dir")"

  [[ "$name" =~ ^[a-z0-9-]+$ ]] || fail "$name: skill directory must be lowercase letters, digits, and hyphens"
  [[ -f "$skill_dir/SKILL.md" ]] || fail "$name: missing SKILL.md"
  [[ -f "$skill_dir/skill.yaml" ]] || fail "$name: missing skill.yaml"

  first_line="$(sed -n '1p' "$skill_dir/SKILL.md")"
  [[ "$first_line" == "---" ]] || fail "$name: SKILL.md must start with YAML frontmatter"

  grep -Eq '^name:[[:space:]]*"?'"$name"'"?[[:space:]]*$' "$skill_dir/SKILL.md" \
    || fail "$name: SKILL.md frontmatter name must match directory"
  grep -Eq '^description:[[:space:]]*".+"[[:space:]]*$|^description:[[:space:]]*[^[:space:]].*$' "$skill_dir/SKILL.md" \
    || fail "$name: SKILL.md frontmatter needs description"
  grep -Eq '^name:[[:space:]]*'"$name"'[[:space:]]*$' "$skill_dir/skill.yaml" \
    || fail "$name: skill.yaml name must match directory"
done

[[ "$found" -eq 1 ]] || fail "no skills found under $SKILLS_DIR"

printf 'Validated skills in %s\n' "$SKILLS_DIR"
