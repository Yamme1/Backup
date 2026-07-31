# AI Operations Memory

This directory is the repository-local operational memory for **Yamme1/Backup**.
It is deliberately local: an agent must be able to understand and recover this project
without access to a separate control-center repository.

## Read order

1. `PROJECT_MANIFEST.json` - machine-readable identity and known runtime facts.
2. `PROJECT_STATE.md` - current verified state and immediate priorities.
3. `ARCHITECTURE.md` - components, boundaries, data flow, and dependencies.
4. `RUNBOOK.md` - build, test, deploy, rollback, backup, and incident procedures.
5. `KNOWN_ISSUES.md` - active risks and owner-blocked work.
6. `../adr/` - durable architecture and product decisions.
7. `sessions/` - append-only evidence from individual human/AI work sessions.

## Sources of truth

| Question | Authoritative record |
|---|---|
| What changed? | Git diff and commit |
| Why did it change? | Commit/PR plus session record |
| How does the system work? | `ARCHITECTURE.md` |
| How is it operated or recovered? | `RUNBOOK.md` |
| What is true right now? | `PROJECT_STATE.md` |
| Why was a major direction chosen? | `docs/adr/` |
| What failed in production? | Monitoring plus an incident session record |

Do not copy secrets, credentials, private customer data, or live tokens into these files.
Use environment-variable and setting *names* only.
