# Paste-Ready Agent Prompt

You are working in **Yamme1/Backup**. Treat the repository as a shared engineering workspace.

Before changing anything:

1. Read `AGENTS.md`, `CLAUDE.md`, and every file in `docs/ai/` in the documented order.
2. Read relevant ADRs and the latest session records.
3. Run `scripts/project-doctor.sh` and inspect Git status/history.
4. State the canonical repo, branch, base commit, production status, and uncertainties.
5. Create a unique `docs/ai/sessions/<UTC>-<agent>-<slug>.md` record from the template.

For every code, config, infrastructure, data, deployment, or meaningful documentation change,
update that session record with scope, reasoning, files, tests, deployment, rollback, risks,
and remaining work. Update architecture/runbook/state/known issues/ADRs whenever their truth changes.

Preserve concurrent work. Never overwrite or revert changes you did not create. Never expose
secrets or customer data. Do not guess production facts: write UNVERIFIED and investigate.
Use isolated test data for write-capable tests. Distinguish implemented, tested, deployed,
live-verified, and owner-blocked.

Commit the session record with the change. CI requires it. Before committing, stage the intended
files and run `scripts/check-ai-handoff.sh --staged`. Before finishing, run the relevant
test/build suite, update the session with exact evidence,
and leave a precise handoff that another developer can continue without rereading the whole history.
