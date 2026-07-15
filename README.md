# Agent Skills

Single source of truth for reusable agent skills used by A.T.H.E.N.A. across OpenClaw, Codex, Claude, and opencode.

## Layout

```text
skills/
  <skill-name>/
    skill.yaml        # shared metadata for this repo
    SKILL.md          # canonical skill instructions
    references/       # optional loaded-on-demand docs
    scripts/          # optional deterministic helpers
    assets/           # optional reusable assets/templates
tools/
  sync-skills.sh      # publish canonical skills into local agent runtimes
  validate-skills.sh  # basic frontmatter and naming checks
```

## Workflow

1. Edit skills under `skills/<skill-name>/`.
2. Run `tools/validate-skills.sh`.
3. Run `tools/sync-skills.sh --dry-run` to inspect target changes.
4. Run `tools/sync-skills.sh` to publish local copies.
5. Commit the repo and push to GitHub when the remote exists.

## Runtime Targets

The sync script publishes plain skill folders to:

- OpenClaw: `~/.openclaw/workspace/skills`
- Codex: `${CODEX_HOME:-~/.codex}/skills`
- Claude: `~/.claude/skills`
- opencode: `~/.opencode/skills`

OpenClaw and Codex use the `SKILL.md` shape directly. Claude and opencode support may need runtime-specific wiring depending on installed versions; this repo keeps a compatible copy in their config trees so those adapters can be connected cleanly later.

## Safety

Do not store passwords, tokens, session cookies, private keys, or one-time codes in skills. Encode workflows, prompts, validation rules, and safe stopping points instead.
