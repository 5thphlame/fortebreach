#!/usr/bin/env bash
set -euo pipefail
TOPIC="${1:-session}"
SAFE=$(echo "$TOPIC" | tr '[:upper:]' '[:lower:]' | sed 's|[^a-z0-9-]|-|g')
DATE=$(date +%Y-%m-%d)
FILE="progress/${DATE}-${SAFE}.md"
[ -f "$FILE" ] && { echo "Already exists: $FILE"; exit 1; }
[ -f "progress/template.md" ] || { echo "Missing progress/template.md" >&2; exit 1; }
cp progress/template.md "$FILE"
sed -i.bak "s|YYYY-MM-DD|${DATE}|g" "$FILE" && rm -f "${FILE}.bak"
echo "Session note created: $FILE"
