# ADR-0001: Keep operational memory in each repository

- Status: Accepted
- Date: 2026-07-31

## Context

Multiple AI agents and humans work across repositories. A central control center alone can be
unavailable, inaccessible to a collaborator, stale, or expensive to read for a small change.
Monolithic shared worklogs also cause merge conflicts.

## Decision

Each repository owns its manifest, current state, architecture, runbook, risks, decisions, and
append-only session evidence. Portfolio control centers may index repositories, but they do not
replace repo-local operational truth. Each change includes a unique session record enforced by CI.

## Consequences

- A new developer or agent can recover the project from one clone.
- Parallel agents write separate session files and avoid worklog collisions.
- Documentation changes with the code that invalidates it.
- Project teams must maintain concise current-state documents rather than relying on chat history.
