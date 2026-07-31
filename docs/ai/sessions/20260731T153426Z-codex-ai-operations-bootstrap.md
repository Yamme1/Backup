# Session: Install repository-local AI operations memory

- Agent/human: Codex
- Started UTC: 2026-07-31T15:34:26Z
- Repository/branch: Yamme1/Backup / main
- Base commit: recorded in Git parent of this bootstrap commit
- Goal: make the project recoverable and safely shareable across human and AI developers.

## Changes made

- Added repository-local manifest, state, architecture, runbook, known-issues, and change protocol.
- Added append-only per-session handoffs to reduce parallel-agent merge conflicts.
- Extended existing AGENTS/CLAUDE instructions without replacing project-specific rules.
- Added a project doctor and CI handoff check.
- Added ADR-0001 documenting why operational memory remains repository-local.

## Tests and evidence

- Bootstrap files generated without reading or exposing secrets.
- Application behavior was not changed.
- Project-specific operational facts remain explicitly UNVERIFIED pending an audit.

## Risks and rollback

- CI will require a session record whenever a PR/push changes files outside session records.
- Rollback is the single bootstrap commit, though preserving the history is recommended.

## Remaining work / owner actions

- A project-aware agent must replace scaffold fields with verified architecture and operations facts.

## Final validation

- `bash -n` passed for both generated shell scripts.
- `PROJECT_MANIFEST.json` parsed successfully.
- `scripts/project-doctor.sh` completed without printing secret values.
- The staged handoff check passed and `git diff --cached --check` found no whitespace errors.
- This commit changes operational documentation, agent instructions, and CI only; no application or data behavior.
