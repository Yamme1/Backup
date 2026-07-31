# Operations Runbook

Status: INITIAL SCAFFOLD - do not use unverified commands against production.

## Local setup

Document prerequisites, install command, safe development database, and startup commands.

## Verification

Document syntax/type checks, unit/integration/E2E tests, expected counts, and false-green guards.

## Deployment

Document branch, build, migration order, deploy command, health check, and deployed-SHA proof.

## Rollback

Document application rollback, database rollback constraints, and when rollback is unsafe.

## Backup and restore

Document schedule, off-box destination, encryption/key custody, retention, monitoring, and a tested restore.

## Incident checklist

1. Preserve evidence; do not restart blindly.
2. Record UTC time, symptoms, affected users, deployed SHA, and recent changes.
3. Run `scripts/project-doctor.sh` and capture output with secrets removed.
4. Check health, process manager, logs, database integrity, dependencies, and provider status.
5. Mitigate, verify, document rollback, and create a session/incident record.

## Common failures

Add symptom -> diagnosis -> safe repair -> verification entries as failures are learned.
