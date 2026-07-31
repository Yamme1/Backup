#!/usr/bin/env bash
set -euo pipefail
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
ROOT="$(git -C "$SCRIPT_DIR/.." rev-parse --show-toplevel)"
cd "$ROOT"
if [[ "${1:-}" == "--staged" ]]; then
  changed=$(git diff --cached --name-status)
else
BASE="${1:-HEAD^}"
HEAD_REF="${2:-HEAD}"
if ! git rev-parse --verify "$BASE" >/dev/null 2>&1; then
  BASE=$(git hash-object -t tree /dev/null)
fi
changed=$(git diff --name-status "$BASE" "$HEAD_REF")
fi
[[ -z "$changed" ]] && { echo "No changes to check."; exit 0; }
non_session=$(printf '%s\n' "$changed" | awk '$2 !~ /^docs\/ai\/sessions\/.*\.md$/ {print}')
[[ -z "$non_session" ]] && { echo "Session-record-only change; handoff satisfied."; exit 0; }
if printf '%s\n' "$changed" | grep -Eq '^[AM][[:space:]]+docs/ai/sessions/[^/]+\.md$'; then
  echo "AI handoff present."
  exit 0
fi
echo "ERROR: this change modifies repository files without adding/updating a unique docs/ai/sessions/*.md handoff."
echo "Copy docs/ai/sessions/TEMPLATE.md, record scope/tests/deployment/rollback, and commit it with the change."
exit 1
