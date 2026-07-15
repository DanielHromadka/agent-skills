#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
SOURCE_ROOT="${OPENCLAW_SKILLS_DIR:-$HOME/.openclaw/workspace/skills}"
BACKUP_STAMP="$(date +%Y%m%d-%H%M%S)"

usage() {
  cat <<'EOF'
Usage: tools/import-openclaw-skill.sh <skill-name>

Imports an active OpenClaw skill into this repository's canonical skills/ tree.
EOF
}

if [[ $# -ne 1 ]]; then
  usage >&2
  exit 2
fi

name="$1"
if [[ ! "$name" =~ ^[a-z0-9-]+$ ]]; then
  echo "Invalid skill name: $name" >&2
  exit 2
fi

source_dir="$SOURCE_ROOT/$name"
dest_dir="$ROOT/skills/$name"

if [[ ! -f "$source_dir/SKILL.md" ]]; then
  echo "Missing active OpenClaw skill: $source_dir/SKILL.md" >&2
  exit 1
fi

mkdir -p "$dest_dir"
cp "$source_dir/SKILL.md" "$dest_dir/SKILL.md"

for optional in references scripts assets agents; do
  if [[ -e "$source_dir/$optional" ]]; then
    if [[ -e "$dest_dir/$optional" ]]; then
      mkdir -p "$ROOT/.import-backups/$BACKUP_STAMP/$name"
      mv "$dest_dir/$optional" "$ROOT/.import-backups/$BACKUP_STAMP/$name/$optional"
    fi
    cp -R "$source_dir/$optional" "$dest_dir/$optional"
  fi
done

description="$(
  awk '
    BEGIN { in_fm=0 }
    NR == 1 && $0 == "---" { in_fm=1; next }
    in_fm && $0 == "---" { exit }
    in_fm && $0 ~ /^description:/ {
      sub(/^description:[[:space:]]*/, "")
      gsub(/^"|"$/, "")
      print
      exit
    }
  ' "$source_dir/SKILL.md"
)"

cat > "$dest_dir/skill.yaml" <<EOF
name: $name
description: ${description:-Imported OpenClaw skill.}
owner: Daniel
status: active
created: $(date +%F)
runtimes:
  - openclaw
  - codex
  - claude
  - opencode
safety:
  stores_secrets: false
EOF

echo "Imported $source_dir -> $dest_dir"
