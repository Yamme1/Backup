#!/usr/bin/env bash
set -u
ROOT="$(git rev-parse --show-toplevel 2>/dev/null || pwd)"
cd "$ROOT" || exit 1
echo "== Project doctor (safe metadata only) =="
echo "utc: $(date -u +%FT%TZ)"
echo "root: $ROOT"
echo "branch: $(git branch --show-current 2>/dev/null || echo unknown)"
echo "head: $(git rev-parse HEAD 2>/dev/null || echo unborn)"
echo "remote: $(git remote get-url origin 2>/dev/null | sed -E 's#(https://)[^/@]+@#\1<redacted>@#' || echo none)"
echo "dirty files: $(git status --porcelain 2>/dev/null | wc -l | tr -d ' ')"
echo
echo "recent commits:"
git log -5 --oneline 2>/dev/null || true
echo
echo "runtime tools:"
for tool in node npm pnpm yarn python3 ruby go java docker; do
  command -v "$tool" >/dev/null 2>&1 && printf '  %-8s %s\n' "$tool" "$($tool --version 2>&1 | head -1)"
done
echo
echo "detected project files:"
for f in package.json package-lock.json pnpm-lock.yaml yarn.lock requirements.txt pyproject.toml Gemfile go.mod Dockerfile docker-compose.yml .env.example; do
  [[ -f "$f" ]] && echo "  $f"
done
echo
echo "operations memory:"
for f in docs/ai/PROJECT_MANIFEST.json docs/ai/PROJECT_STATE.md docs/ai/ARCHITECTURE.md docs/ai/RUNBOOK.md docs/ai/KNOWN_ISSUES.md; do
  [[ -f "$f" ]] && echo "  ok      $f" || echo "  MISSING $f"
done
echo
echo "environment variable names from examples (values never printed):"
if [[ -f .env.example ]]; then
  sed -nE 's/^([A-Za-z_][A-Za-z0-9_]*)=.*/  \1/p' .env.example | sort -u
else
  echo "  none"
fi
