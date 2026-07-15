---
name: "skill-harvesting-loop"
description: "Capture repeated workflows from Daniel's requests and turn them into reusable active skills synced to the shared repo."
---

# Skill Harvesting Loop

Turn repeated real work into reusable skills without leaking private data or adding noisy bureaucracy.

## Capture After Meaningful Work

After a substantive task, record a compact trace when it would help future reuse. Skip trivial Q&A and one-off chatter.

Capture:

- user intent in one sentence
- sites, apps, tools, repos, or APIs touched
- key sequence that worked
- blockers, manual steps, permissions, or safety stops
- useful commands or URLs, excluding secrets and transient tokens
- outcome
- whether this resembles a repeating workflow

Prefer existing memory/log mechanisms for durable notes. Keep private content minimal: record workflow structure, not message bodies, credentials, or unnecessary personal data.

## Detect Skill Candidates

Consider a skill when one of these is true:

- Daniel asks for a workflow to be reusable or seamless.
- A task repeats two or more times with similar steps.
- A workflow has fragile navigation, login, file movement, tool wiring, or safety stops.
- A repo/tool setup would save time if encoded once.
- The task requires non-obvious environment-specific knowledge.

Do not create a skill for broad generic advice, private secrets, a single throwaway task, or a workflow better handled by a simple memory note.

## Create Or Update Skills

Use Skill Workshop for durable skill work. Do not hand-write live skill files as the primary path.

1. Create a new skill proposal or update an existing skill proposal/live skill via `skill_workshop`.
2. Keep the skill concise and procedural.
3. Include exact local/tool details only when they are stable and safe.
4. Encode safety stops for external actions, messaging, publishing, credentials, 2FA, and destructive operations.
5. Apply a proposal only when Daniel explicitly asked for the skill to become active or the current standing request clearly covers that low-risk internal workflow.

## Sync To Shared Repo

Daniel's shared skill source lives at `~/agent-skills`.

After creating or updating an active skill:

1. Sync/import the active skill into `~/agent-skills/skills/<skill-name>/`.
2. Run `~/agent-skills/tools/validate-skills.sh`.
3. Run `~/agent-skills/tools/sync-skills.sh` to publish to OpenClaw, Codex, Claude, and opencode locations.
4. Commit changes in `~/agent-skills` with a clear message.
5. Push to origin when the remote exists and network/auth are available.

If sync tooling is missing, create or repair repo tooling before continuing. Do not put credentials, session cookies, one-time codes, or private message content into the repo.

## Periodic Review

Periodically review recent work logs and session summaries for repeated workflows. During heartbeats or quiet moments, look for patterns and either:

- update an existing skill,
- create a new Skill Workshop proposal,
- or note that no skill is warranted.

Keep reviews lightweight. Avoid interrupting Daniel unless a proposed skill needs approval, materially improves a workflow, or a blocker needs his input.

## Future Use

When a request matches an active skill, load that skill first and follow it. If the skill fails or the workflow changes, capture the mismatch and update the skill afterward.
