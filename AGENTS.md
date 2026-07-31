# Repository Agent Instructions

<!-- AI-OPERATIONS-STANDARD:START -->
## Shared AI Operations Contract

Before meaningful work, read `docs/ai/README.md`, `docs/ai/PROJECT_STATE.md`,
`docs/ai/ARCHITECTURE.md`, `docs/ai/RUNBOOK.md`, and `docs/ai/KNOWN_ISSUES.md`.

For every code, configuration, infrastructure, data, deployment, or significant
documentation change:

1. Create a unique session record under `docs/ai/sessions/` from the template there.
2. Record scope, decisions, files, tests, deployment, rollback, risks, and remaining work.
3. Update the architecture/runbook/state/decision records when their truth changes.
4. Preserve concurrent work. Never overwrite or revert changes you did not create.
5. Commit the session record with the change. CI enforces this handoff requirement.

Git is the source of truth for *what* changed. These documents explain *why*, how to
operate it, and how the next developer or agent can recover it safely.
<!-- AI-OPERATIONS-STANDARD:END -->
