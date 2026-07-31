# Change and Handoff Protocol

## Before editing

1. Pull/fetch and inspect the working tree. Never discard unknown changes.
2. Read the AI operations documents and recent session records.
3. Run `scripts/project-doctor.sh`.
4. Create a branch/worktree unless the repository explicitly documents another workflow.
5. Create a unique session file before the first meaningful edit.

## During work

- Keep scope narrow and record newly discovered risks.
- Use verified project patterns; do not invent production facts.
- Never test write-capable flows against production unless explicitly authorized.
- Never record secrets or customer data.
- Update the session record after each durable checkpoint.

## Before committing

- Run appropriate checks and record exact results, including skipped/failed tests.
- Update architecture, runbook, state, known issues, and ADRs when their truth changed.
- Record deployment and rollback implications.
- Stage the intended commit and run `scripts/check-ai-handoff.sh --staged`.

## After deployment

- Verify health, deployed SHA, critical user journey, logs, and migrations.
- Update the session with live evidence and unresolved owner actions.
- Do not say "done" when required work remains; use precise statuses.
