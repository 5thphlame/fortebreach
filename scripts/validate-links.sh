#!/usr/bin/env bash
set -euo pipefail
echo "Checking repo references in skills.md..."
repos=$(grep -oE '`[A-Za-z0-9_.-]+/[A-Za-z0-9_.-]+`' skills.md 2>/dev/null | tr -d '`' | sort -u || true)
missing=0
for repo in $repos; do
  if gh repo view "$repo" >/dev/null 2>&1; then
    echo "  OK $repo"
  else
    echo "  MISSING $repo"
    missing=$((missing + 1))
  fi
done
[ $missing -eq 0 ] && echo "All repo references valid" || exit 1
